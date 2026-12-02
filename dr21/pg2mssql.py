#!/usr/bin/env python3
"""
PostgreSQL to MS SQL Server Schema Converter for SDSS Data Releases

Converts PostgreSQL DDL (from pg_dump) to T-SQL compatible with SQL Server 2022.
Generates separate files for tables, primary keys, indexes, and foreign keys.

Usage:
    python pg2mssql.py create_minidb_dr21.sql out_dir --release 21 --csv-dir E:\\DR21

Release-agnostic: --release N sets the PostgreSQL schema (minidb_drN). PAGE
compression is decided per table from its CSV (estimated rows >= 1M), not from a
hardcoded list, so the same script works for DR21, DR22, ...
"""

import argparse
import os
import re
import sys
from datetime import datetime


# PAGE-compress any table with at least this many rows (BestDR20 rule).
COMPRESSION_ROW_THRESHOLD = 1_000_000

# varchar(max) -> varchar(n): measured max length + 25%, rounded up to one of these.
VARCHAR_STEPS = (20, 50, 100, 200, 500, 1000, 2000, 4000, 8000)


def varchar_size(max_len):
    """Size for a column whose longest measured value is max_len, or None to keep max."""
    need = int(max_len * 1.25) + 1
    return next((s for s in VARCHAR_STEPS if s >= need), None)


def estimate_csv_rows(path, sample_bytes=1 << 20):
    """Estimate data rows in a CSV as file size / mean line length of the first MB.

    Cheap enough for multi-GB files. It only decides whether a table crosses
    the compression threshold, so an approximate count is fine.
    """
    size = os.path.getsize(path)
    with open(path, 'rb') as f:
        sample = f.read(sample_bytes)
    lines = sample.count(b'\n')
    if lines == 0:
        return 0
    if len(sample) == size:          # whole file read: count exactly
        return max(lines - 1, 0)     # minus header
    return int(size / (len(sample) / lines)) - 1


def estimate_table_rows(csv_dir, pg_schema):
    """Map table name -> estimated rows for every <pg_schema>.<table>.csv in csv_dir."""
    rows = {}
    prefix = f'{pg_schema}.'
    for name in os.listdir(csv_dir):
        if name.startswith(prefix) and name.endswith('.csv'):
            table = name[len(prefix):-len('.csv')]
            rows[table] = estimate_csv_rows(os.path.join(csv_dir, name))
    return rows


class PgToMsSqlConverter:
    """Converts PostgreSQL schema to SQL Server T-SQL."""

    def finish_statement(self, lines, compress=False):
        """Close a PK/index statement: add WITH (DATA_COMPRESSION) and ON [filegroup]
        before its ';', then a GO so one failure does not abort the rest of the file."""
        for i in range(len(lines) - 1, -1, -1):
            if ';' in lines[i]:
                stmt = lines[i].rstrip(';\n\r\t ')
                if compress:
                    stmt += '\nWITH (DATA_COMPRESSION = PAGE)'
                if self.filegroup:
                    stmt += f' ON [{self.filegroup}]'
                lines[i] = stmt + ';\n'
                break
        lines.append('GO\n')
        return lines

    def size_varchar_max(self, line, table):
        """Replace varchar(max) in one column line with the measured size, if known."""
        if 'varchar(max)' not in line or not self.csv_profile:
            return line
        col = line.split()[0].strip('[]"')
        measured = self.csv_profile.get(table, {}).get('max_len', {})
        if col not in measured:
            self.unsized.append(f'{table}.{col}')
            return line
        size = varchar_size(measured[col])
        if size is None:
            self.unsized.append(f'{table}.{col} (longest value {measured[col]:,} > 8000)')
            return line
        self.sized += 1
        return line.replace('varchar(max)', f'varchar({size})', 1)

    def __init__(self, pg_schema_prefix, output_schema='dbo.', table_rows=None, filegroup=None,
                 csv_profile=None):
        """
        Initialize converter with schema prefixes.

        Args:
            pg_schema_prefix: PostgreSQL schema prefix to replace (e.g., 'minidb_dr21.')
            output_schema: SQL Server schema to use (e.g., 'dbo.')
            table_rows: table name -> estimated rows; tables at or above
                COMPRESSION_ROW_THRESHOLD get PAGE compression. None disables it.
        """
        self.pg_schema_prefix = pg_schema_prefix
        self.output_schema = output_schema
        self.table_rows = table_rows
        self.enable_compression = table_rows is not None
        self.filegroup = filegroup
        self.csv_profile = csv_profile      # from profile_csv.py
        self.sized = 0
        self.unsized = []
        self.tables = []
        self.pks = []
        self.indexes = []
        self.fks = []
        self.compressed_tables = set()

    def convert_data_types(self, line):
        """Convert PostgreSQL data types to SQL Server equivalents."""
        # Handle 'character varying' with and without size specification
        # character varying(N) -> varchar(N) (preserve size)
        # character varying    -> varchar(max) (generous default for data loading)
        result = line

        # First, handle sized character varying - must come before unsized
        result = re.sub(r'character varying\((\d+)\)', r'varchar(\1)', result)

        # Then handle unsized character varying (not followed by opening paren)
        result = re.sub(r'character varying(?!\()', r'varchar(max)', result)

        # Handle unsized 'character' type (rare, but for completeness)
        result = re.sub(r'\bcharacter(?!\s+varying)(?!\()', r'varchar(1)', result)

        # Timestamps. "with time zone" is new in DR21 (too_target, too_metadata).
        # Order matters: the sized form must be handled before the unsized one.
        result = re.sub(r'\btimestamp\((\d+)\) with time zone\b', r'datetimeoffset(\1)', result)
        result = re.sub(r'\btimestamp with time zone\b', 'datetimeoffset', result)
        result = re.sub(r'\btimestamp without time zone\b', 'datetime', result)

        # Whole-word replacements, so a column named e.g. "context" is not rewritten
        conversions = {
            r'\bboolean\b': 'bit',
            r'\btext\b': 'varchar(max)',
            r'\buuid\b': 'uniqueidentifier',
            r'\bbit\(1\)': 'bit',
        }
        for pg_type, mssql_type in conversions.items():
            result = re.sub(pg_type, mssql_type, result)

        return result

    def handle_reserved_words(self, line):
        """Handle SQL Server reserved words by adding brackets."""
        # Whole identifiers only: not part of a longer name (target_selection_plan),
        # not already bracketed. DR20 matched ' plan ' / ' plan,' with spaces, so
        # '(plan)' in index and FK column lists was never renamed and those failed.
        reserved_words = {
            'plan': 'planname',
            'public': '[public]',
            'file': '[file]',
            'offsets': '[offsets]',
        }

        result = line.replace('"dec"', '[dec]')  # Fix dec column for SQL Server batch mode
        for word, replacement in reserved_words.items():
            result = re.sub(rf'(?<![\w.\["]){word}(?![\w\]"])', replacement, result)

        return result

    def replace_schema_prefix(self, line):
        """Replace PostgreSQL schema prefix with SQL Server schema."""
        return line.replace(self.pg_schema_prefix, self.output_schema)

    def process_line(self, line):
        """Apply all transformations to a line."""
        line = self.replace_schema_prefix(line)
        line = self.convert_data_types(line)
        line = self.handle_reserved_words(line)
        return line

    def parse_file(self, filename):
        """Parse PostgreSQL DDL file and extract database objects."""
        print(f"Reading {filename}...")

        with open(filename, 'r', encoding='utf-8') as f:
            lines = iter(f)
            for line in lines:
                # Create tables
                if line.startswith('CREATE TABLE'):
                    table = [line]
                    for line in lines:
                        table.append(line)
                        if line.startswith(');'):
                            self.tables.append(table)
                            break

                # Primary keys and foreign keys
                elif line.startswith('ALTER TABLE'):
                    alter = [line]
                    for line in lines:
                        alter.append(line)
                        if 'PRIMARY KEY' in line:
                            self.pks.append(alter)
                            break
                        elif 'FOREIGN KEY' in line:
                            self.fks.append(alter)
                            break
                        elif line.strip().endswith(';'):
                            # Some other ALTER statement, skip it
                            break

                # Indexes (but skip q3c spatial indexes). UNIQUE too: DR20 matched only
                # 'CREATE INDEX', silently lost all 22 unique indexes, and so 2 FKs that
                # reference a unique (not PK) column failed with "no primary or candidate keys".
                elif line.startswith(('CREATE INDEX', 'CREATE UNIQUE INDEX')):
                    if 'q3c_ang2ipix' not in line:
                        self.indexes.append([line])

        print(f"  Found {len(self.tables)} tables")
        print(f"  Found {len(self.pks)} primary keys")
        print(f"  Found {len(self.indexes)} indexes")
        print(f"  Found {len(self.fks)} foreign keys")

        # Expression indexes, e.g. ON t ((w1mpro - w2mpro)): SQL Server can't index an
        # expression. They need a PERSISTED computed column first, so set them aside.
        self.manual_indexes = [i for i in self.indexes if '((' in ''.join(i)]
        self.indexes = [i for i in self.indexes if '((' not in ''.join(i)]
        if self.manual_indexes:
            print(f"  Set aside {len(self.manual_indexes)} expression indexes (need computed columns)")

    def tables_in(self, stmt):
        """Table names (schema prefix removed) mentioned in a statement."""
        pat = re.escape(self.pg_schema_prefix) + r'"?(\w+)'
        return re.findall(pat, ''.join(stmt))

    def keep_only(self, wanted):
        """Drop every table, PK, index and FK that touches a table not in `wanted`
        (DR20: staging tables such as *_part1, *_initial, carton_csv have no CSV)."""
        skipped = sorted({t for s in self.tables for t in self.tables_in(s)} - set(wanted))
        ok = lambda stmt: all(t in wanted for t in self.tables_in(stmt))
        before = sum(map(len, (self.tables, self.pks, self.indexes, self.fks)))
        self.tables = [s for s in self.tables if ok(s)]
        self.pks = [s for s in self.pks if ok(s)]
        self.indexes = [s for s in self.indexes if ok(s)]
        self.manual_indexes = [s for s in self.manual_indexes if ok(s)]
        self.fks = [s for s in self.fks if ok(s)]
        after = sum(map(len, (self.tables, self.pks, self.indexes, self.fks)))
        print(f"\nSkipping {len(skipped)} tables with no CSV ({before - after} objects dropped):")
        for t in skipped:
            print(f"  - {t}")
        return skipped

    def write_tables(self, output_dir, date_suffix):
        """Write CREATE TABLE statements to file."""
        filename = os.path.join(output_dir, f'mssql_tables_{date_suffix}.sql')
        print(f"\nWriting {filename}...")

        with open(filename, 'w', encoding='utf-8') as f:
            for table in self.tables:
                f.write('\n\n')
                bare = self.tables_in(table[:1])[0]
                for idx, line in enumerate(table):
                    if idx == 0:
                        # Extract table name and add DROP IF EXISTS
                        parts = line.split()
                        tablename = self.replace_schema_prefix(parts[2])
                        f.write(f'DROP TABLE IF EXISTS {tablename}\n')

                    # Process and write line
                    processed = self.process_line(line)
                    if idx > 0:
                        processed = self.size_varchar_max(processed, bare)
                    f.write(processed)
                f.write('GO\n')        # one batch per table: one failure doesn't stop the rest

        print(f"  Wrote {len(self.tables)} tables")
        if self.csv_profile is not None:
            print(f"  Sized {self.sized} varchar(max) columns from measurements; "
                  f"{len(self.unsized)} left as varchar(max):")
            for c in self.unsized:
                print(f"    - {c}")
        return filename

    def write_pks(self, output_dir, date_suffix):
        """Write PRIMARY KEY constraints to file."""
        filename = os.path.join(output_dir, f'mssql_pk_{date_suffix}.sql')
        print(f"\nWriting {filename}...")

        with open(filename, 'w', encoding='utf-8') as f:
            for pk_idx, pk in enumerate(self.pks):
                f.write('\n\n')

                # Extract table name from ALTER TABLE statement
                table_name = None
                for line in pk:
                    if 'ALTER TABLE' in line:
                        # Process the line and remove ONLY keyword
                        processed = self.process_line(line)
                        processed = processed.replace('ONLY ', '')
                        parts = processed.split()
                        for i, part in enumerate(parts):
                            if part == 'TABLE':
                                # Get tablename with schema (e.g., "dbo.dr20_allwise")
                                # The table name is right after TABLE keyword
                                full_name = parts[i + 1].strip()
                                # Remove schema prefix to get just table name
                                if '.' in full_name:
                                    table_name = full_name.split('.', 1)[1]
                                else:
                                    table_name = full_name
                                break
                        break

                # Write the PK constraint - collect all lines first
                pk_lines = []
                for line in pk:
                    processed = self.process_line(line)
                    processed = processed.replace('ONLY ', '')
                    processed = processed.replace('PRIMARY KEY', 'PRIMARY KEY CLUSTERED')
                    pk_lines.append(processed)

                # Compression if table qualifies, filegroup, GO
                compress = (self.enable_compression and
                            self.table_rows.get(table_name, 0) >= COMPRESSION_ROW_THRESHOLD)
                if compress:
                    self.compressed_tables.add(table_name)
                self.finish_statement(pk_lines, compress)

                # Write all lines
                for line in pk_lines:
                    f.write(line)

        if self.compressed_tables:
            print(f"  Wrote {len(self.pks)} primary keys ({len(self.compressed_tables)} with PAGE compression)")
        else:
            print(f"  Wrote {len(self.pks)} primary keys")

        return filename

    def write_indexes(self, output_dir, date_suffix):
        """Write CREATE INDEX statements to file."""
        filename = os.path.join(output_dir, f'mssql_indexes_{date_suffix}.sql')
        print(f"\nWriting {filename}...")

        # NCIs use the same 1M-row PAGE rule as the clustered PKs. DR20 left every NCI
        # uncompressed. Measured on DR21 (2026-12-01): 7-47% smaller, 23% over 4 test
        # indexes; low-cardinality and repetitive keys gain most, noisy floats least.
        n_compressed = 0
        with open(filename, 'w', encoding='utf-8') as f:
            for idx in self.indexes:
                f.write('\n\n')
                idx_lines = []
                for line in idx:
                    processed = self.process_line(line)
                    processed = processed.replace('CREATE INDEX', 'CREATE NONCLUSTERED INDEX')
                    processed = processed.replace('CREATE UNIQUE INDEX', 'CREATE UNIQUE NONCLUSTERED INDEX')
                    processed = processed.replace('USING btree', '')
                    idx_lines.append(processed)
                m = re.search(r'\bON\s+(?:\w+\.)?(\w+)', ''.join(idx_lines))
                compress = (self.enable_compression and m is not None and
                            self.table_rows.get(m.group(1), 0) >= COMPRESSION_ROW_THRESHOLD)
                n_compressed += compress
                f.writelines(self.finish_statement(idx_lines, compress))

        print(f"  Wrote {len(self.indexes)} indexes ({n_compressed} with PAGE compression)")
        return filename

    def write_manual_indexes(self, output_dir, date_suffix):
        """Write expression indexes, commented out, for hand conversion."""
        filename = os.path.join(output_dir, f'mssql_indexes_manual_{date_suffix}.sql')
        with open(filename, 'w', encoding='utf-8') as f:
            f.write('-- Expression indexes from the PostgreSQL DDL. SQL Server cannot index an\n'
                    '-- expression: add a PERSISTED computed column and index that, e.g.\n'
                    '--   ALTER TABLE t ADD w1_w2 AS (w1mpro - w2mpro) PERSISTED;\n'
                    '--   CREATE NONCLUSTERED INDEX t_w1_w2_idx ON t (w1_w2);\n')
            for idx in self.manual_indexes:
                stmt = self.process_line(''.join(idx)).replace('USING btree ', '').strip()
                f.write('\n-- ' + stmt.replace('\n', '\n-- ') + '\n')
        print(f"\nWrote {len(self.manual_indexes)} expression indexes to {filename}")
        return filename

    def write_fks(self, output_dir, date_suffix):
        """Write FOREIGN KEY constraints to file."""
        filename = os.path.join(output_dir, f'mssql_fk_{date_suffix}.sql')
        print(f"\nWriting {filename}...")

        with open(filename, 'w', encoding='utf-8') as f:
            for fk in self.fks:
                f.write('\n\n')
                for line in fk:
                    processed = self.process_line(line)
                    processed = processed.replace('ONLY ', '')
                    f.write(processed)
                f.write('GO\n')

        print(f"  Wrote {len(self.fks)} foreign keys")
        return filename

    def validate_output(self, *filenames):
        """Basic validation - check files exist and aren't empty."""
        print("\nValidating output files...")
        all_valid = True

        for filename in filenames:
            if not os.path.exists(filename):
                print(f"  ERROR: {filename} was not created!")
                all_valid = False
            else:
                size = os.path.getsize(filename)
                if size == 0:
                    print(f"  WARNING: {filename} is empty!")
                    all_valid = False
                else:
                    print(f"  OK: {filename} ({size:,} bytes)")

        return all_valid


def main():
    parser = argparse.ArgumentParser(
        description='Convert PostgreSQL schema to SQL Server T-SQL',
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="""
Examples:
  python pg2mssql.py create_minidb_dr21.sql out --release 21 --csv-dir E:\\DR21
  python pg2mssql.py create_minidb_dr21.sql out --release 21 --no-compression
  python pg2mssql.py create_minidb_dr21.sql out --release 21 --dry-run --csv-dir E:\\DR21
        """
    )

    parser.add_argument('input_file', help='Input PostgreSQL DDL file')
    parser.add_argument('output_dir', help='Output directory for generated SQL files')
    parser.add_argument('--release', type=int, required=True,
                       help='Data release number, e.g. 21 (sets --pg-schema default minidb_drN)')
    parser.add_argument('--date', default=datetime.now().strftime('%m%d'),
                       help='Date suffix for output files (default: today MMDD)')
    parser.add_argument('--schema', default='dbo',
                       help='SQL Server schema name (default: dbo)')
    parser.add_argument('--pg-schema',
                       help='PostgreSQL schema prefix to replace (default: minidb_dr<release>)')
    parser.add_argument('--csv-dir',
                       help='CSV directory; used to estimate row counts for PAGE compression')
    parser.add_argument('--filegroup',
                       help='Put PKs and indexes ON [this filegroup], e.g. MINIDB (default: none)')
    parser.add_argument('--csv-profile',
                       help='JSON from profile_csv.py: size varchar(max) columns from the data')
    parser.add_argument('--skip-tables-without-csv', action='store_true',
                       help='Leave out tables (and their PK/indexes/FKs) with no CSV in --csv-dir. '
                            'Only use once the CSV download is complete.')
    parser.add_argument('--dry-run', action='store_true',
                       help='Parse input but do not write output files')
    parser.add_argument('--no-compression', action='store_true',
                       help='Disable automatic PAGE compression on large tables')

    args = parser.parse_args()
    pg_schema = args.pg_schema or f'minidb_dr{args.release}'

    # Validate input
    if not os.path.exists(args.input_file):
        print(f"ERROR: Input file '{args.input_file}' not found!")
        return 1
    if not args.csv_dir and (not args.no_compression or args.skip_tables_without_csv):
        print("ERROR: --csv-dir is needed for PAGE compression and --skip-tables-without-csv")
        return 1

    # Create output directory if needed
    if not args.dry_run:
        os.makedirs(args.output_dir, exist_ok=True)

    csv_rows = None
    if args.csv_dir:
        csv_rows = estimate_table_rows(args.csv_dir, pg_schema)
        if not csv_rows:
            print(f"ERROR: no {pg_schema}.*.csv files in {args.csv_dir}")
            return 1
    table_rows = None if args.no_compression else csv_rows
    n_big = sum(1 for r in (table_rows or {}).values() if r >= COMPRESSION_ROW_THRESHOLD)

    # Initialize converter
    pg_schema_prefix = f"{pg_schema}."
    output_schema = f"{args.schema}."

    print(f"\nPostgreSQL to SQL Server Schema Converter")
    print(f"=" * 60)
    print(f"Input file:    {args.input_file}")
    print(f"Output dir:    {args.output_dir}")
    print(f"Release:       DR{args.release}")
    print(f"Date suffix:   {args.date}")
    print(f"Schema:        {pg_schema_prefix} -> {output_schema}")
    if table_rows is None:
        print("Compression:   Disabled")
    else:
        print(f"Compression:   PAGE for {n_big} of {len(table_rows)} CSV tables "
              f"(>= {COMPRESSION_ROW_THRESHOLD:,} est. rows)")
    print(f"Filegroup:     {args.filegroup or '(default)'}")
    print(f"Dry run:       {args.dry_run}")
    print(f"=" * 60)

    # Parse and convert
    csv_profile = None
    if args.csv_profile:
        import json
        with open(args.csv_profile) as f:
            csv_profile = json.load(f)
        for t, v in sorted(csv_profile.items()):
            if 'error' in v or v.get('bad_rows'):
                print(f"WARNING: {t}: {v.get('error') or str(v['bad_rows']) + ' rows with wrong field count'}")
    converter = PgToMsSqlConverter(pg_schema_prefix, output_schema, table_rows, args.filegroup,
                                   csv_profile)
    converter.parse_file(args.input_file)
    if args.skip_tables_without_csv:
        converter.keep_only(csv_rows)

    if args.dry_run:
        print("\nDry run - no files written")
        return 0

    # Write output files
    table_file = converter.write_tables(args.output_dir, args.date)
    pk_file = converter.write_pks(args.output_dir, args.date)
    idx_file = converter.write_indexes(args.output_dir, args.date)
    fk_file = converter.write_fks(args.output_dir, args.date)
    if converter.manual_indexes:
        converter.write_manual_indexes(args.output_dir, args.date)

    # Validate
    if converter.validate_output(table_file, pk_file, idx_file, fk_file):
        print("\n[SUCCESS] Conversion completed successfully!")
        return 0
    else:
        print("\n[WARNING] Conversion completed with warnings")
        return 1


if __name__ == '__main__':
    sys.exit(main())
