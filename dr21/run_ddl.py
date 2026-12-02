#!/usr/bin/env python3
"""
Run a generated GO-separated DDL file (mssql_indexes_*.sql or mssql_fk_*.sql) statement
by statement, with a result for each one. Replaces running the file through sqlcmd and
reading the output.

  * Statements are grouped by table. One table's statements run one after another, and
    --parallel N tables run at once, largest table first (row counts from the CSV
    profile). Each CREATE INDEX can also go parallel inside SQL Server (MAXDOP).
  * Resumable: an index or constraint that already exists is skipped, so after a
    failure, fix the cause and run the same command again.
  * --only-loaded: run only on tables bulk_loader.py marked OK, so indexes can be built
    on finished tables while the last big tables are still loading.
  * Results go to dr21/ddl_<file>_<stamp>.log and ddl_<file>.json.

FKs: use --parallel 1. Adding an FK locks both tables, and two FKs to the same parent
would wait on each other.

Usage:
    python run_ddl.py mssql_indexes_1201.sql --database minidb_dr21 --parallel 4 --only-loaded
    python run_ddl.py mssql_fk_1201.sql --database minidb_dr21 --parallel 1
"""

import argparse
import json
import os
import re
import sys
import threading
import time
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))

INDEX_RE = re.compile(r'CREATE\s+(?:UNIQUE\s+)?NONCLUSTERED\s+INDEX\s+(\w+)\s+ON\s+(?:\w+\.)?(\w+)', re.I)
CONSTRAINT_RE = re.compile(r'ALTER\s+TABLE\s+(?:\w+\.)?(\w+)\s+ADD\s+CONSTRAINT\s+(\w+)', re.I)


def parse(path):
    """[(table, object_name, kind, sql)] from a GO-separated file."""
    out = []
    for stmt in re.split(r'^\s*GO\s*$', open(path, encoding='utf-8-sig').read(), flags=re.M):
        sql = stmt.strip()
        if not sql or all(l.strip().startswith('--') for l in sql.splitlines()):
            continue
        m = INDEX_RE.search(sql)
        if m:
            out.append((m.group(2), m.group(1), 'index', sql))
            continue
        m = CONSTRAINT_RE.search(sql)
        if m:
            out.append((m.group(1), m.group(2), 'constraint', sql))
            continue
        raise ValueError(f'unrecognised statement:\n{sql[:300]}')
    return out


def clean_error(e):
    if len(e.args) == 2 and isinstance(e.args[1], bytes):
        msg = e.args[1].decode('utf-8', 'replace').split('DB-Lib error message')[0].strip()
        return f'Msg {e.args[0]}: {msg}'
    return str(e)


class Runner:
    def __init__(self, args):
        self.args = args
        base = os.path.splitext(os.path.basename(args.sql_file))[0]
        stamp = datetime.now().strftime('%Y%m%d_%H%M%S')
        self.log_path = os.path.join(SCRIPT_DIR, f'ddl_{base}_{stamp}.log')
        self.state_path = os.path.join(SCRIPT_DIR, f'ddl_{base}.json')
        self.state = json.load(open(self.state_path)) if os.path.exists(self.state_path) else {}
        self.lock = threading.Lock()

    def log(self, msg):
        line = f'{datetime.now():%H:%M:%S} {msg}'
        with self.lock:
            print(line, flush=True)
            if not self.args.dry_run:
                with open(self.log_path, 'a', encoding='utf-8') as f:
                    f.write(line + '\n')

    def record(self, name, result):
        with self.lock:
            self.state[name] = result
            with open(self.state_path, 'w') as f:
                json.dump(self.state, f, indent=1, sort_keys=True)

    def connect(self):
        import pymssql
        return pymssql.connect(server=self.args.server, database=self.args.database,
                               login_timeout=30, timeout=0, autocommit=True)

    def run_table(self, table, stmts):
        conn = self.connect()
        cur = conn.cursor()
        for _, name, kind, sql in stmts:
            if kind == 'index':
                cur.execute('SELECT 1 FROM sys.indexes WHERE name = %s AND object_id = OBJECT_ID(%s)',
                            (name, f'dbo.{table}'))
            else:
                cur.execute('SELECT 1 FROM sys.objects WHERE name = %s AND parent_object_id = OBJECT_ID(%s)',
                            (name, f'dbo.{table}'))
            if cur.fetchone():
                self.record(name, {'table': table, 'status': 'EXISTS'})
                continue
            t0 = time.time()
            try:
                cur.execute(sql)
                secs = time.time() - t0
                self.record(name, {'table': table, 'status': 'OK', 'seconds': round(secs, 1),
                                   'finished': f'{datetime.now():%Y-%m-%d %H:%M:%S}'})
                self.log(f'OK    {name} ({secs:.0f}s)')
            except Exception as e:
                msg = clean_error(e)
                self.record(name, {'table': table, 'status': 'FAILED', 'error': msg[:2000],
                                   'finished': f'{datetime.now():%Y-%m-%d %H:%M:%S}'})
                self.log(f'FAIL  {name}: {msg[:400]}')
        conn.close()

    def run(self):
        stmts = parse(self.args.sql_file)
        by_table = {}
        for s in stmts:
            by_table.setdefault(s[0], []).append(s)

        skipped = []
        if self.args.only_loaded:
            loaded = json.load(open(os.path.join(SCRIPT_DIR, f'bulk_load_{self.args.database}.json')))
            ok = {t for t, v in loaded.items() if v.get('status') == 'OK'}
            skipped = sorted(t for t in by_table if t not in ok)
            by_table = {t: v for t, v in by_table.items() if t in ok}
        if self.args.tables:
            wanted = set(self.args.tables.split(','))
            by_table = {t: v for t, v in by_table.items() if t in wanted}

        profile = json.load(open(self.args.csv_profile)) if os.path.exists(self.args.csv_profile) else {}
        order = sorted(by_table, key=lambda t: -profile.get(t, {}).get('rows', 0))
        n = sum(len(by_table[t]) for t in order)
        self.log(f'{self.args.database}: {n} statements on {len(order)} tables from '
                 f'{os.path.basename(self.args.sql_file)}, parallel {self.args.parallel}'
                 + (f'; not loaded yet, skipped: {", ".join(skipped)}' if skipped else ''))
        if self.args.dry_run:
            for t in order:
                print(f'{t}: {len(by_table[t])} ({profile.get(t, {}).get("rows", "?")} rows)')
            return 0

        t0 = time.time()
        with ThreadPoolExecutor(self.args.parallel) as pool:
            list(pool.map(lambda t: self.run_table(t, by_table[t]), order))
        names = [s[1] for t in order for s in by_table[t]]
        counts = {}
        for nm in names:
            st = self.state.get(nm, {}).get('status', '?')
            counts[st] = counts.get(st, 0) + 1
        failed = [nm for nm in names if self.state.get(nm, {}).get('status') == 'FAILED']
        self.log(f'FINISHED in {(time.time() - t0) / 60:.0f} min: {counts}'
                 + (f'; FAILED: {", ".join(failed)}' if failed else ''))
        return 1 if failed else 0


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('sql_file')
    ap.add_argument('--database', required=True)
    ap.add_argument('--server', default='localhost')
    ap.add_argument('--parallel', type=int, default=1, help='tables at once (default 1)')
    ap.add_argument('--only-loaded', action='store_true', help='only tables bulk_loader.py marked OK')
    ap.add_argument('--tables', help='comma-separated subset')
    ap.add_argument('--csv-profile', default=os.path.join(SCRIPT_DIR, 'csv_profile.json'))
    ap.add_argument('--dry-run', action='store_true')
    return Runner(ap.parse_args()).run()


if __name__ == '__main__':
    sys.exit(main())
