#!/usr/bin/env python3
"""
Check that tables believed to be identical across several releases really hold the
same data, before they are moved into one shared database.

Each target database computes, for every table (or key-range chunk of a big table):
    COUNT_BIG(*)
    SUM(CAST(BINARY_CHECKSUM(*) AS bigint))
    CHECKSUM_AGG(BINARY_CHECKSUM(*))
    SUM(CAST(BINARY_CHECKSUM(HASHBYTES('SHA2_256', col)) AS bigint))  -- per (max) column
The work runs on each target server; only the small result rows come back.

BINARY_CHECKSUM is not a cryptographic hash, but a sum and an XOR of per-row checksums
over millions of rows will not agree by accident when the data differ. (max) columns
(Frame.img, AtlasOutline.span, ...) get an extra SHA-256 term because BINARY_CHECKSUM
did not notice a dropped trailing zero byte in a test on Frame.img.

  * plan:   chunk boundaries come from the clustered index histogram of the FIRST target
            (no table scan), and every target uses the same boundaries. Tables at or below
            --chunk-gb, or whose clustered key is not numeric, are one chunk.
  * run:    one worker per target, so each server runs one query at a time, at
            --maxdop. Smallest tables first. Resumable: finished chunks are skipped; stop
            it at any time and run the same command again. Failed chunks are retried.
  * report: per table, MATCH / DIFFER (with the differing chunks) / INCOMPLETE.

Results: <label>_checksum.json (state) and checksum_<stamp>.log next to this script.

Usage:
    python checksum_shared.py run --tables shared_tables_dr17_20.txt \\
        --target DR20=<server>/<database> --target DR17=<server>/<database> ... \\
        [--maxdop 4] [--chunk-gb 25] [--only TABLE ...] [--dry-run]
    python checksum_shared.py report --tables shared_tables_dr17_20.txt --labels DR20,DR17,...

The first --target is the reference: its histograms define the chunks.
"""

import argparse
import json
import os
import sys
import threading
import time
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime
from decimal import Decimal

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
NUMERIC_KEYS = {'bigint', 'int', 'smallint', 'tinyint', 'numeric', 'decimal'}


def connect(server, database):
    import pymssql
    return pymssql.connect(server=server, database=database, login_timeout=30, autocommit=True)


def clean_error(e):
    if len(e.args) == 2 and isinstance(e.args[1], bytes):
        return f"Msg {e.args[0]}: {e.args[1].decode('utf-8', 'replace').split('DB-Lib error message')[0].strip()}"
    return str(e)


def qname(name):
    return '[' + name.replace(']', ']]') + ']'


def to_json(v):
    if isinstance(v, Decimal):
        return str(v)
    return v


# ---------------------------------------------------------------- plan

def build_plan(server, database, tables, chunk_gb):
    """{table: {key, keytype, maxcols, gb, rows, chunks: [[lo, hi], ...]}} from the reference."""
    conn = connect(server, database)
    cur = conn.cursor(as_dict=True)
    plan = {}
    for t in tables:
        cur.execute("""
            SELECT t.name, c.name keycol, TYPE_NAME(c.user_type_id) keytype,
                   (SELECT CAST(SUM(CAST(a.total_pages AS bigint)) * 8 / 1024.0 / 1024 AS float)
                    FROM sys.partitions p JOIN sys.allocation_units a ON a.container_id = p.partition_id
                    WHERE p.object_id = t.object_id AND p.index_id = i.index_id) gb,  -- incl. LOB pages
                   (SELECT SUM(p.rows) FROM sys.partitions p
                    WHERE p.object_id = t.object_id AND p.index_id = i.index_id) rows_
            FROM sys.tables t
            JOIN sys.indexes i ON i.object_id = t.object_id AND i.index_id <= 1
            LEFT JOIN sys.index_columns ic ON ic.object_id = i.object_id AND ic.index_id = i.index_id
                                          AND ic.key_ordinal = 1 AND i.index_id = 1
            LEFT JOIN sys.columns c ON c.object_id = ic.object_id AND c.column_id = ic.column_id
            WHERE t.name = %s""", (t,))
        row = cur.fetchone()
        if not row:
            raise SystemExit(f'{t}: not found in reference {database}')
        cur.execute("SELECT name FROM sys.columns WHERE object_id = OBJECT_ID(%s) AND max_length = -1 "
                    "ORDER BY column_id", ('dbo.' + qname(row['name']),))
        maxcols = [r['name'] for r in cur.fetchall()]
        entry = {'table': row['name'], 'key': row['keycol'], 'keytype': row['keytype'],
                 'gb': round(row['gb'] or 0, 2), 'rows': int(row['rows_'] or 0),
                 'maxcols': maxcols, 'chunks': [[None, None]]}
        if row['keycol'] and row['keytype'] in NUMERIC_KEYS and entry['gb'] > chunk_gb:
            # range_high_key is sql_variant: convert to text in SQL, back to int/Decimal in chunk_sql
            cur.execute("""SELECT CONVERT(varchar(60), range_high_key) hk, range_rows + equal_rows n
                           FROM sys.dm_db_stats_histogram(OBJECT_ID(%s), 1)
                           ORDER BY step_number""", ('dbo.' + qname(row['name']),))
            steps = cur.fetchall()
            target = entry['rows'] * chunk_gb / entry['gb']
            bounds, acc = [], 0
            for s in steps[:-1]:
                acc += s['n']
                if acc >= target:
                    bounds.append(to_json(s['hk']))
                    acc = 0
            edges = [None] + bounds + [None]
            entry['chunks'] = [[edges[i], edges[i + 1]] for i in range(len(edges) - 1)]
        plan[row['name']] = entry
    conn.close()
    return plan


def chunk_sql(entry, chunk, maxdop):
    lo, hi = chunk
    cols = ["COUNT_BIG(*) n",
            "SUM(CAST(BINARY_CHECKSUM(*) AS bigint)) s",
            "CHECKSUM_AGG(BINARY_CHECKSUM(*)) x"]
    for i, c in enumerate(entry['maxcols']):
        cols.append(f"SUM(CAST(BINARY_CHECKSUM(HASHBYTES('SHA2_256', {qname(c)})) AS bigint)) h{i}")
    conv = Decimal if entry['keytype'] in ('numeric', 'decimal') else int
    where, params = [], []
    if lo is not None:
        where.append(f"{qname(entry['key'])} > %s")
        params.append(conv(lo))
    if hi is not None:
        where.append(f"{qname(entry['key'])} <= %s")
        params.append(conv(hi))
    sql = f"SELECT {', '.join(cols)} FROM dbo.{qname(entry['table'])}"
    if where:
        sql += ' WHERE ' + ' AND '.join(where)
    sql += f' OPTION (MAXDOP {maxdop})'
    return sql, tuple(params)


# ---------------------------------------------------------------- run

class Runner:
    def __init__(self, args):
        self.args = args
        stamp = datetime.now().strftime('%Y%m%d_%H%M%S')
        self.log_path = os.path.join(SCRIPT_DIR, f'checksum_{stamp}.log')
        self.lock = threading.Lock()

    def log(self, msg):
        line = f'{datetime.now():%Y-%m-%d %H:%M:%S} {msg}'
        with self.lock:
            print(line, flush=True)
            if not self.args.dry_run:
                with open(self.log_path, 'a', encoding='utf-8') as f:
                    f.write(line + '\n')

    def state_path(self, label):
        return os.path.join(SCRIPT_DIR, f'{label}_checksum.json')

    def run_target(self, label, server, database, plan):
        path = self.state_path(label)
        state = json.load(open(path)) if os.path.exists(path) else {}
        todo = []
        for t in sorted(plan, key=lambda k: plan[k]['gb']):
            for i, ch in enumerate(plan[t]['chunks']):
                key = f'{t}#{i}'
                if state.get(key, {}).get('status') != 'OK':
                    todo.append((t, i, ch, key))
        self.log(f'{label}: {len(todo)} chunks to do')
        if self.args.dry_run or not todo:
            return
        conn = connect(server, database)
        cur = conn.cursor()
        for t, i, ch, key in todo:
            sql, params = chunk_sql(plan[t], ch, self.args.maxdop)
            t0 = time.time()
            try:
                cur.execute(sql, params)
                vals = [to_json(v) for v in cur.fetchone()]
                state[key] = {'status': 'OK', 'result': vals, 'secs': round(time.time() - t0, 1),
                              'at': datetime.now().isoformat(timespec='seconds')}
                self.log(f'{label} {t} chunk {i + 1}/{len(plan[t]["chunks"])} rows={vals[0]:,} '
                         f'{state[key]["secs"]}s')
            except Exception as e:
                state[key] = {'status': 'ERROR', 'error': clean_error(e)}
                self.log(f'{label} {t} chunk {i + 1} ERROR {clean_error(e)}')
                try:
                    conn.close()
                except Exception:
                    pass
                conn = connect(server, database)
                cur = conn.cursor()
            with self.lock:
                json.dump(state, open(path, 'w'), indent=1)
        conn.close()
        self.log(f'{label}: done')


def load_tables(path):
    return [l.strip() for l in open(path, encoding='utf-8-sig')
            if l.strip() and not l.lstrip().startswith('#')]


def cmd_run(args):
    targets = []
    for t in args.target:
        label, rest = t.split('=', 1)
        server, database = rest.split('/', 1)
        targets.append((label, server, database))
    tables = load_tables(args.tables)
    plan_path = os.path.join(SCRIPT_DIR, 'checksum_plan.json')
    if os.path.exists(plan_path) and not args.replan:
        plan = json.load(open(plan_path))
        missing = [t for t in tables if t.lower() not in {k.lower() for k in plan}]
        if missing:
            raise SystemExit(f'plan lacks {missing}; rerun with --replan')
    else:
        _, server, database = targets[0]
        plan = build_plan(server, database, tables, args.chunk_gb)
        if not args.dry_run:
            json.dump(plan, open(plan_path, 'w'), indent=1)
    if args.only:
        only = {o.lower() for o in args.only}
        plan = {k: v for k, v in plan.items() if k.lower() in only}
    n = sum(len(v['chunks']) for v in plan.values())
    gb = sum(v['gb'] for v in plan.values())
    runner = Runner(args)
    runner.log(f'{len(plan)} tables, {gb:,.0f} GB, {n} chunks, maxdop {args.maxdop}, '
               f'targets {", ".join(l for l, _, _ in targets)}')
    with ThreadPoolExecutor(max_workers=len(targets)) as pool:
        futures = [pool.submit(runner.run_target, l, s, d, plan) for l, s, d in targets]
        for f in futures:
            f.result()


def cmd_report(args):
    plan = json.load(open(os.path.join(SCRIPT_DIR, 'checksum_plan.json')))
    labels = args.labels.split(',')
    states = {}
    for l in labels:
        p = os.path.join(SCRIPT_DIR, f'{l}_checksum.json')
        states[l] = json.load(open(p)) if os.path.exists(p) else {}
    counts = {'MATCH': 0, 'DIFFER': 0, 'INCOMPLETE': 0}
    lines = []
    for t in sorted(plan, key=lambda k: -plan[k]['gb']):
        nchunks = len(plan[t]['chunks'])
        differ, incomplete = [], 0
        for i in range(nchunks):
            res = [states[l].get(f'{t}#{i}', {}) for l in labels]
            if any(r.get('status') != 'OK' for r in res):
                incomplete += 1
            elif any(r['result'] != res[0]['result'] for r in res[1:]):
                differ.append(i)
        if differ:
            verdict = 'DIFFER'
            detail = f'chunks {differ[:10]}{"..." if len(differ) > 10 else ""} of {nchunks}'
            if incomplete:
                detail += f', {incomplete} not done'
        elif incomplete:
            verdict, detail = 'INCOMPLETE', f'{nchunks - incomplete}/{nchunks} chunks done'
        else:
            verdict, detail = 'MATCH', f'{nchunks} chunks'
        counts[verdict] += 1
        lines.append(f'{verdict:<10} {t:<40} {plan[t]["gb"]:>9,.1f} GB  {detail}')
    print('\n'.join(lines))
    print(f'\n{counts["MATCH"]} match, {counts["DIFFER"]} differ, {counts["INCOMPLETE"]} incomplete '
          f'({", ".join(labels)})')


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest='cmd', required=True)
    r = sub.add_parser('run')
    r.add_argument('--tables', required=True, help='file with one table name per line')
    r.add_argument('--target', action='append', required=True, help='LABEL=server/database; first = reference')
    r.add_argument('--maxdop', type=int, default=4)
    r.add_argument('--chunk-gb', type=float, default=25)
    r.add_argument('--only', nargs='*')
    r.add_argument('--replan', action='store_true', help='rebuild checksum_plan.json from the reference')
    r.add_argument('--dry-run', action='store_true')
    p = sub.add_parser('report')
    p.add_argument('--tables', required=True)
    p.add_argument('--labels', required=True, help='comma-separated target labels')
    args = ap.parse_args()
    cmd_run(args) if args.cmd == 'run' else cmd_report(args)


if __name__ == '__main__':
    main()
