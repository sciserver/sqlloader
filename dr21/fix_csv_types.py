#!/usr/bin/env python3
"""
Rewrite CSV values that BULK INSERT can't convert, for the few tables that need it.

PostgreSQL's default text output differs from what SQL Server parses:
  * boolean -> bit:   PostgreSQL writes t / f. BULK INSERT wants 1 / 0.
  * timestamptz -> datetimeoffset: PostgreSQL writes the offset as +HH (e.g.
    2024-12-14 16:13:48-07). SQL Server needs +HH:MM. Same instant, just the format.

Most DR21 CSVs were exported with booleans as 1/0 already; in DR21 only the three new
ToO tables need this (see dr21/issues.md, issue 3). Column types come from the
generated tables file, so nothing is hardcoded per table.

The originals are not touched. Fixed copies go to <csv-dir>/fixed/ with the same
name; load them with bulk_loader.py --csv-dir <csv-dir>/fixed --tables ...

Usage:
    python fix_csv_types.py mssql_tables_MMDD.sql E:\\DR21 --release 21 \\
        --tables dr21_too_target,dr21_too_metadata,dr21_catalog_to_too_target
"""

import argparse
import csv
import os
import re
import sys

BOOL = {'t': '1', 'f': '0', 'true': '1', 'false': '0'}
TZ_HOURS_ONLY = re.compile(r'([+-]\d\d)$')        # ...-07  ->  ...-07:00


def column_types(tables_sql):
    """table -> list of (column, type) in order."""
    text = open(tables_sql, encoding='utf-8-sig').read()
    out = {}
    for m in re.finditer(r'CREATE TABLE\s+\S*?\.?(\w+)\s*\((.*?)\n\);', text, re.S):
        cols = []
        for line in m.group(2).split('\n'):
            parts = line.strip().rstrip(',').split()
            if len(parts) >= 2:
                cols.append((parts[0].strip('[]"'), parts[1].lower()))
        out[m.group(1)] = cols
    return out


def fix_table(table, cols, src, dst):
    bits = [i for i, (_, t) in enumerate(cols) if t == 'bit']
    tzs = [i for i, (_, t) in enumerate(cols) if t.startswith('datetimeoffset')]
    rows = changed = 0
    with open(src, encoding='utf-8', newline='') as fin, \
         open(dst, 'w', encoding='utf-8', newline='') as fout:
        header = fin.readline()
        delim = '|' if header.count('|') > header.count(',') else ','
        fout.write(header)
        w = csv.writer(fout, delimiter=delim, lineterminator='\n')
        for rec in csv.reader(fin, delimiter=delim):
            rows += 1
            before = list(rec)
            for i in bits:
                v = rec[i]
                if v in BOOL:
                    rec[i] = BOOL[v]
                elif v not in ('', '0', '1'):
                    raise ValueError(f'{table} row {rows}: {cols[i][0]} = {v!r} is not a boolean')
            for i in tzs:
                if rec[i]:
                    rec[i] = TZ_HOURS_ONLY.sub(r'\1:00', rec[i])
            if rec != before:
                changed += 1
            w.writerow(rec)
    return rows, changed, len(bits), len(tzs)


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('tables_sql')
    ap.add_argument('csv_dir')
    ap.add_argument('--release', type=int, required=True)
    ap.add_argument('--tables', required=True, help='comma-separated, e.g. dr21_too_target')
    ap.add_argument('--out-dir', help='default: <csv_dir>/fixed')
    args = ap.parse_args()

    types = column_types(args.tables_sql)
    out_dir = args.out_dir or os.path.join(args.csv_dir, 'fixed')
    os.makedirs(out_dir, exist_ok=True)
    for table in args.tables.split(','):
        if table not in types:
            print(f'{table}: not in {args.tables_sql}')
            return 1
        name = f'minidb_dr{args.release}.{table}.csv'
        rows, changed, nb, nt = fix_table(table, types[table], os.path.join(args.csv_dir, name),
                                          os.path.join(out_dir, name))
        print(f'{table}: {rows:,} rows, {changed:,} changed ({nb} bit, {nt} datetimeoffset columns)')
    return 0


if __name__ == '__main__':
    sys.exit(main())
