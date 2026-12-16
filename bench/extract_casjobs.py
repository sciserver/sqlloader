"""Copy CasJobs job history for chosen contexts into a scratch table (benchmark workload source).

Source: BatchAdmin.batch.Jobs on the CasJobs server (shared SciServer CasJobs; SDSS contexts are
Target = 'DR17' etc.). Estimate is the queue limit in minutes: 1 = quick queue (60 s), 500 = long
("submit") queue (30,000 s).

Reads gently: finds the starting JobID by binary search on the clustered key (TimeSubmit has no
index), then reads JobID ranges in chunks with a pause between them. User and IP columns are NOT
copied; the benchmark needs only the queries and their timings.

Resumable: rerun the same command and it continues after the highest JobID already copied.

  python extract_casjobs.py --since 2025-12-16 --contexts DR16,DR17,DR18,DR19,DR20,DR16Collab,DR18Collab
"""
import argparse
import sys
import time
from datetime import datetime

import pymssql

COLUMNS = ("JobID, Target, Estimate, Status, OutputType, TimeSubmit, TimeStart, TimeEnd, Rows, "
           "Created_Table, Message, Query, ModifiedQuery")
ROW = "(" + ",".join(["%s"] * 13) + ")"
BATCH = 200   # rows per INSERT (13 params each; SQL Server allows 2,100 params, but pymssql inlines them)
# same order; ntext/varchar(max) read as nvarchar(max)
SELECT_COLUMNS = ("JobID, Target, Estimate, Status, OutputType, TimeSubmit, TimeStart, TimeEnd, Rows, "
                  "Created_Table, CAST(Message AS nvarchar(max)), CAST(Query AS nvarchar(max)), "
                  "CAST(ModifiedQuery AS nvarchar(max))")

DDL = """
IF OBJECT_ID('dbo.casjobs_jobs') IS NULL
CREATE TABLE dbo.casjobs_jobs (
    JobID bigint NOT NULL PRIMARY KEY,
    Target varchar(200), Estimate int, Status int, OutputType varchar(50),
    TimeSubmit datetime, TimeStart datetime, TimeEnd datetime, Rows bigint,
    Created_Table varchar(200), Message nvarchar(max), Query nvarchar(max), ModifiedQuery nvarchar(max),
    copied_at datetime2 DEFAULT SYSDATETIME())
"""


def connect(server, database):
    return pymssql.connect(server=server, database=database, login_timeout=30, autocommit=True)


def scalar(cur, sql, *args):
    cur.execute(sql, args or None)
    row = cur.fetchone()
    return row[0] if row else None


def first_job_since(cur, since):
    """Smallest JobID submitted on or after `since`, by binary search on the clustered key."""
    lo = scalar(cur, "SELECT MIN(JobID) FROM batch.Jobs")
    hi = scalar(cur, "SELECT MAX(JobID) FROM batch.Jobs")
    while lo < hi:
        mid = (lo + hi) // 2
        # first existing job at or after mid (a seek), and its submit time
        cur.execute("SELECT TOP 1 JobID, TimeSubmit FROM batch.Jobs WHERE JobID >= %s ORDER BY JobID", (mid,))
        job, ts = cur.fetchone()
        if ts is not None and ts >= since:
            hi = mid        # answer is below mid, or is `job` (no jobs between mid and job)
        else:
            lo = job + 1
    return lo


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--source", default="mydbsql/BatchAdmin")
    ap.add_argument("--dest", default="localhost/TestCCI")
    ap.add_argument("--since", required=True, help="YYYY-MM-DD, by TimeSubmit")
    ap.add_argument("--contexts", required=True, help="comma-separated Target values")
    ap.add_argument("--chunk", type=int, default=100_000, help="JobIDs per read")
    ap.add_argument("--pause", type=float, default=1.0, help="seconds between reads")
    args = ap.parse_args()

    since = datetime.strptime(args.since, "%Y-%m-%d")
    contexts = [c.strip() for c in args.contexts.split(",") if c.strip()]
    s_srv, s_db = args.source.split("/")
    d_srv, d_db = args.dest.split("/")

    src = connect(s_srv, s_db).cursor()
    dst_conn = connect(d_srv, d_db)
    dst = dst_conn.cursor()
    dst.execute(DDL)

    done = scalar(dst, "SELECT MAX(JobID) FROM dbo.casjobs_jobs")
    start = first_job_since(src, since)
    if done is not None and done + 1 > start:
        start = done + 1
    end = scalar(src, "SELECT MAX(JobID) FROM batch.Jobs")
    print(f"{datetime.now():%H:%M:%S} JobID {start:,} .. {end:,} ({end - start + 1:,} ids), "
          f"contexts {contexts}", flush=True)

    in_list = ",".join(["%s"] * len(contexts))
    select = (f"SELECT {SELECT_COLUMNS} FROM batch.Jobs "
              f"WHERE JobID BETWEEN %s AND %s AND Target IN ({in_list}) ORDER BY JobID")

    total = 0
    a = start
    while a <= end:
        b = min(a + args.chunk - 1, end)
        t0 = time.time()
        src.execute(select, (a, b, *contexts))
        rows = src.fetchall()
        # multi-row INSERTs: pymssql's executemany is one round trip per row
        for i in range(0, len(rows), BATCH):
            part = rows[i:i + BATCH]
            dst.execute(f"INSERT dbo.casjobs_jobs ({COLUMNS}) VALUES " + ",".join([ROW] * len(part)),
                        tuple(v for r in part for v in r))
        total += len(rows)
        print(f"{datetime.now():%H:%M:%S} {a:,}-{b:,}: {len(rows):,} jobs ({time.time() - t0:.1f}s), "
              f"total {total:,}", flush=True)
        a = b + 1
        time.sleep(args.pause)
    print(f"done: {total:,} jobs copied", flush=True)


if __name__ == "__main__":
    sys.exit(main())
