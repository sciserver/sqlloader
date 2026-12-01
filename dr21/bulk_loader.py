#!/usr/bin/env python3
"""
Load minidb CSVs into pre-created tables with BULK INSERT, and check every table.

Replaces dr20/bulk_loader.py, which only test-loaded 10 rows per file and wrote a
SQL file to run by hand. This runs the load itself:

  * BULK INSERT ... FORMAT='CSV', UTF-8, delimiter per file (from the CSV profile,
    or the header), TABLOCK, into tables that already have their clustered PK
    (load order: tables -> PKs -> this -> NCIs -> FKs).
  * MAXERRORS=0 + ERRORFILE: the first bad row fails the table, and SQL Server
    writes the row to <error-dir>/<table>.err for diagnosis. Nothing is skipped
    silently.
  * After each table: rows loaded vs the exact count from profile_csv.py.
  * Resumable: results are kept in a JSON log. A table already loaded OK from a
    CSV of the same size is skipped. A non-empty target is refused unless --truncate.

Usage:
    python bulk_loader.py --release 21 --csv-dir E:\\DR21 --database minidb_dr21 --dry-run
    python bulk_loader.py --release 21 --csv-dir E:\\DR21 --database minidb_dr21 --tables dr21_cadence
    python bulk_loader.py --release 21 --csv-dir E:\\DR21 --database minidb_dr21 --parallel 3
"""

import argparse
import json
import os
import sys
import threading
import time
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))


def bulk_insert_sql(table, csv_path, delimiter, error_file):
    return (f"BULK INSERT dbo.{table}\n"
            f"FROM '{csv_path}'\n"
            f"WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDTERMINATOR = '{delimiter}',\n"
            f"      ROWTERMINATOR = '0x0a', FIELDQUOTE = '\"', CODEPAGE = '65001',\n"
            f"      TABLOCK, MAXERRORS = 0, ERRORFILE = '{error_file}');")


class Refused(Exception):
    """Not attempted on purpose (e.g. target already has rows); not a load failure."""


def clean_error(e):
    """pymssql gives (code, b'message' + repeated DB-Lib boilerplate); keep the useful part."""
    if len(e.args) == 2 and isinstance(e.args[1], bytes):
        msg = e.args[1].decode('utf-8', 'replace').split('DB-Lib error message')[0].strip()
        return f'Msg {e.args[0]}: {msg}'
    return str(e)


def error_details(error_file):
    """Contents of SQL Server's ERRORFILE pair: where the bad row is, and the row itself."""
    out = []
    for path, label in ((error_file + '.Error.Txt', 'where'), (error_file, 'row')):
        if os.path.exists(path):
            with open(path, encoding='utf-8', errors='replace') as f:
                text = f.read(300).strip().replace('\n', ' | ')
            out.append(f'{label}: {text}')
    return out


def header_delimiter(path):
    with open(path, encoding='utf-8', errors='replace') as f:
        h = f.readline()
    return '|' if h.count('|') > h.count(',') else ','


class Loader:
    def __init__(self, args):
        self.args = args
        self.prefix = f'minidb_dr{args.release}.'
        self.profile = {}
        if os.path.exists(args.csv_profile):
            with open(args.csv_profile) as f:
                self.profile = json.load(f)
        self.state = {}
        if os.path.exists(args.state):
            with open(args.state) as f:
                self.state = json.load(f)
        self.lock = threading.Lock()
        stamp = datetime.now().strftime('%Y%m%d_%H%M%S')
        self.log_path = os.path.join(SCRIPT_DIR, f'bulk_load_{stamp}.log')

    def log(self, msg):
        line = f'{datetime.now():%H:%M:%S} {msg}'
        with self.lock:
            print(line, flush=True)
            if not self.args.dry_run:
                with open(self.log_path, 'a', encoding='utf-8') as f:
                    f.write(line + '\n')

    def save_state(self, table, result):
        with self.lock:
            self.state[table] = result
            with open(self.args.state, 'w') as f:
                json.dump(self.state, f, indent=1, sort_keys=True)

    def connect(self):
        import pymssql
        return pymssql.connect(server=self.args.server, database=self.args.database,
                               login_timeout=30, timeout=0, autocommit=True)

    def plan(self):
        """(table, csv_path, bytes) to load, smallest first, plus the reasons for skips."""
        todo, skipped = [], []
        wanted = set(self.args.tables.split(',')) if self.args.tables else None
        for name in os.listdir(self.args.csv_dir):
            if not (name.startswith(self.prefix) and name.endswith('.csv')):
                continue
            table = name[len(self.prefix):-len('.csv')]
            if wanted and table not in wanted:
                continue
            path = os.path.join(self.args.csv_dir, name)
            size = os.path.getsize(path)     # of the ORIGINAL: that is what the profile measured
            fixed = os.path.join(self.args.csv_dir, 'fixed', name)
            if os.path.exists(fixed):        # corrected copy from fix_csv_types.py (same rows)
                path = fixed
            prev = self.state.get(table, {})
            if prev.get('status') == 'OK' and prev.get('csv_bytes') == size and not self.args.truncate:
                skipped.append(f"{table}: already loaded {prev['rows']:,} rows on {prev['finished']}")
                continue
            todo.append((table, path, size))
        if wanted:
            for t in sorted(wanted - {t for t, *_ in todo} - {s.split(':')[0] for s in skipped}):
                skipped.append(f'{t}: no CSV')
        todo.sort(key=lambda x: x[2])
        return todo, skipped

    def load_one(self, table, path, size):
        prof = self.profile.get(table, {})
        expected = prof.get('rows') if prof.get('csv_bytes') == size else None
        delim = prof.get('delimiter') or header_delimiter(path)
        error_file = os.path.join(self.args.error_dir, f'{table}.err')
        sql = bulk_insert_sql(table, path, delim, error_file)
        result = {'csv_bytes': size, 'expected_rows': expected, 'delimiter': delim,
                  'started': f'{datetime.now():%Y-%m-%d %H:%M:%S}'}

        if self.args.dry_run:
            print(f'-- {table} ({size / 2**30:.2f} GB, expect {expected})\n{sql}\nGO\n')
            return

        if prof.get('bad_rows'):
            self.log(f"WARN  {table}: profile found {prof['bad_rows']} rows with the wrong field count; "
                     f"the load will stop at the first one")
        for leftover in (error_file, error_file + '.Error.Txt'):
            if os.path.exists(leftover):            # BULK INSERT refuses an existing ERRORFILE
                os.remove(leftover)

        t0 = time.time()
        try:
            conn = self.connect()
            cur = conn.cursor()
            cur.execute(f"SELECT OBJECT_ID('dbo.{table}')")
            if cur.fetchone()[0] is None:
                raise Refused('table does not exist (run the tables + PK scripts first)')
            cur.execute(f"SELECT SUM(rows) FROM sys.partitions WHERE object_id = OBJECT_ID('dbo.{table}') "
                        f"AND index_id IN (0, 1)")
            existing = cur.fetchone()[0] or 0
            if existing:
                if not self.args.truncate:
                    raise Refused(f'target already has {existing:,} rows (use --truncate to reload)')
                cur.execute(f'TRUNCATE TABLE dbo.{table}')
            self.log(f'START {table} ({size / 2**30:.2f} GB, delim {delim!r})'
                     + (' from fixed\\' if os.sep + 'fixed' + os.sep in path else ''))
            cur.execute(sql)
            cur.execute(f'SELECT COUNT_BIG(*) FROM dbo.{table} WITH (NOLOCK)')
            rows = cur.fetchone()[0]
            conn.close()
        except Refused as e:
            result.update(status='REFUSED', error=str(e), finished=f'{datetime.now():%Y-%m-%d %H:%M:%S}')
            self.log(f'REFUSED {table}: {e}')
            self.save_state(table, result)
            return
        except Exception as e:
            msg = clean_error(e)
            details = error_details(error_file)
            result.update(status='FAILED', error=msg[:2000], error_details=details,
                          seconds=round(time.time() - t0), finished=f'{datetime.now():%Y-%m-%d %H:%M:%S}')
            self.log(f'FAIL  {table} after {time.time() - t0:.0f}s: {msg[:400]}')
            for d in details:
                self.log(f'        {d}')
            self.save_state(table, result)
            return

        secs = time.time() - t0
        status = 'OK' if expected is None or rows == expected else 'ROWCOUNT_MISMATCH'
        result.update(status=status, rows=rows, seconds=round(secs),
                      finished=f'{datetime.now():%Y-%m-%d %H:%M:%S}')
        check = 'no profile count' if expected is None else (
            'matches profile' if rows == expected else f'PROFILE SAYS {expected:,}')
        self.log(f'{"DONE " if status == "OK" else "MISMATCH"} {table}: {rows:,} rows in {secs:.0f}s '
                 f'({size / 2**20 / max(secs, 0.001):.0f} MB/s), {check}')
        self.save_state(table, result)

    def run(self):
        todo, skipped = self.plan()
        total = sum(s for *_, s in todo)
        self.log(f'{self.args.database}: {len(todo)} tables to load ({total / 2**30:.1f} GB), '
                 f'{len(skipped)} skipped, parallel {self.args.parallel}')
        for s in skipped:
            self.log(f'SKIP  {s}')
        if not self.args.dry_run:
            os.makedirs(self.args.error_dir, exist_ok=True)
        with ThreadPoolExecutor(self.args.parallel) as pool:
            list(pool.map(lambda j: self.load_one(*j), todo))
        if not self.args.dry_run:
            done = [t for t, *_ in todo]
            bad = {t: self.state[t]['status'] for t in done if self.state.get(t, {}).get('status') != 'OK'}
            self.log(f'FINISHED: {len(done) - len(bad)} OK, {len(bad)} not OK'
                     + (': ' + ', '.join(f'{t} ({s})' for t, s in sorted(bad.items())) if bad else ''))
            return 1 if bad else 0
        return 0


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--release', type=int, required=True)
    ap.add_argument('--csv-dir', required=True)
    ap.add_argument('--database', required=True)
    ap.add_argument('--server', default='localhost')
    ap.add_argument('--tables', help='comma-separated subset, e.g. dr21_cadence,dr21_carton')
    ap.add_argument('--parallel', type=int, default=1, help='tables loaded at once (default 1)')
    ap.add_argument('--truncate', action='store_true', help='empty and reload tables that have rows')
    ap.add_argument('--dry-run', action='store_true', help='print the BULK INSERT statements only')
    ap.add_argument('--csv-profile', default=os.path.join(SCRIPT_DIR, 'csv_profile.json'))
    ap.add_argument('--state', default=None, help='load results JSON (default: bulk_load_<database>.json)')
    ap.add_argument('--error-dir', default=None, help='ERRORFILE folder (default: <csv-dir>\\load_errors)')
    args = ap.parse_args()
    args.state = args.state or os.path.join(SCRIPT_DIR, f'bulk_load_{args.database}.json')
    args.error_dir = args.error_dir or os.path.join(args.csv_dir, 'load_errors')
    return Loader(args).run()


if __name__ == '__main__':
    sys.exit(main())
