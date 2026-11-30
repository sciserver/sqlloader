#!/usr/bin/env python3
"""
Measure the longest value in every varchar(max) column, straight from the CSVs.

DR20 loaded everything as varchar(max), measured MAX(LEN()) in SQL Server, shrank
the columns, then still had to widen 22 by hand. DR21 loads directly into the final
clustered tables, so the sizes have to be known BEFORE the load. One streaming pass
per CSV (files in parallel) also gives exact row counts for post-load checks and
counts rows whose field count does not match the header.

Usage:
    python measure_varchar.py mssql_tables_MMDD.sql E:\\DR21 varchar_sizes.json --release 21
    python measure_varchar.py ... --tables dr21_too_target,dr21_tycho2   # redo some

Re-running is incremental: only new CSVs, and CSVs whose size changed since they
were measured (e.g. still downloading at the time), are read again.

Output JSON (merged into an existing file, so it can be run again for late CSVs):
    {"dr21_catalog": {"csv_bytes": .., "rows": .., "bad_rows": .., "delimiter": ",",
                      "max_len": {"lead": 21, "version": 9}}, ...}
"""

import argparse
import csv
import json
import os
import re
import sys
import time
from concurrent.futures import ProcessPoolExecutor, as_completed

csv.field_size_limit(2**31 - 1)


def varchar_max_columns(tables_sql):
    """table -> (all column names in order, set of varchar(max) column names)."""
    text = open(tables_sql, encoding='utf-8-sig').read()
    out = {}
    for m in re.finditer(r'CREATE TABLE\s+\S*?\.?(\w+)\s*\((.*?)\n\);', text, re.S):
        cols, vmax = [], set()
        for line in m.group(2).split('\n'):
            line = line.strip().rstrip(',')
            if not line:
                continue
            name = line.split()[0].strip('[]"')
            cols.append(name)
            if 'varchar(max)' in line:
                vmax.add(name)
        if vmax:
            out[m.group(1)] = (cols, vmax)
    return out


def measure(table, path, cols, vmax):
    """Stream one CSV. Columns are matched by POSITION (the DDL renames some, e.g. plan)."""
    with open(path, encoding='utf-8', errors='replace', newline='') as f:
        header_line = f.readline()
        delim = '|' if header_line.count('|') > header_line.count(',') else ','
        header = next(csv.reader([header_line], delimiter=delim))
        if len(header) != len(cols):
            return table, {'error': f'header has {len(header)} fields, table has {len(cols)} columns'}
        idx = [(i, cols[i]) for i in range(len(cols)) if cols[i] in vmax]
        longest = {name: 0 for _, name in idx}
        rows = bad = 0
        ncol = len(cols)
        for rec in csv.reader(f, delimiter=delim):
            rows += 1
            if len(rec) != ncol:
                bad += 1
                continue
            for i, name in idx:
                n = len(rec[i])
                if n > longest[name]:
                    longest[name] = n
    return table, {'csv_bytes': os.path.getsize(path), 'rows': rows, 'bad_rows': bad,
                   'delimiter': delim, 'max_len': longest}


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('tables_sql', help='mssql_tables_MMDD.sql from pg2mssql.py')
    ap.add_argument('csv_dir')
    ap.add_argument('out_json')
    ap.add_argument('--release', type=int, required=True)
    ap.add_argument('--tables', help='comma-separated subset to (re)measure')
    ap.add_argument('--workers', type=int, default=12)
    ap.add_argument('--all', action='store_true', help='re-measure even unchanged files')
    args = ap.parse_args()

    pg_schema = f'minidb_dr{args.release}'
    targets = varchar_max_columns(args.tables_sql)
    if args.tables:
        wanted = set(args.tables.split(','))
        targets = {t: v for t, v in targets.items() if t in wanted}

    results = {}
    if os.path.exists(args.out_json):
        results = json.load(open(args.out_json))

    # Incremental: skip tables already measured on a file of the same size. A file
    # still being downloaded when it was measured will have grown, so it is redone.
    jobs, missing, current = [], [], 0
    for table, (cols, vmax) in sorted(targets.items()):
        path = os.path.join(args.csv_dir, f'{pg_schema}.{table}.csv')
        if not os.path.exists(path):
            missing.append((table,))
        elif (not args.all and not args.tables
              and results.get(table, {}).get('csv_bytes') == os.path.getsize(path)):
            current += 1
        else:
            jobs.append((table, path, cols, vmax))
    if current:
        print(f'{current} tables already measured and unchanged (use --all to redo)')
    jobs.sort(key=lambda j: -os.path.getsize(j[1]))       # biggest first: shortest wall time
    total = sum(os.path.getsize(j[1]) for j in jobs)
    print(f'{len(jobs)} CSVs to measure ({total / 2**30:.0f} GB), {len(missing)} not present, '
          f'{args.workers} workers', flush=True)

    if not jobs:
        print('Nothing to measure.')
    start, done_bytes = time.time(), 0
    with ProcessPoolExecutor(args.workers) as pool:
        futs = {pool.submit(measure, *j): j for j in jobs}
        for fut in as_completed(futs):
            table, res = fut.result()
            results[table] = res
            done_bytes += os.path.getsize(futs[fut][1])
            note = res.get('error') or f"{res['rows']:,} rows" + (
                f", {res['bad_rows']:,} BAD" if res['bad_rows'] else '')
            print(f'[{time.time() - start:6.0f}s {100 * done_bytes / max(total, 1):5.1f}%] {table}: {note}',
                  flush=True)
            with open(args.out_json, 'w') as f:            # save as we go
                json.dump(results, f, indent=1, sort_keys=True)

    if missing:
        print(f'\nNo CSV yet ({len(missing)}): ' + ', '.join(t for t, *_ in missing))
    return 0


if __name__ == '__main__':
    sys.exit(main())
