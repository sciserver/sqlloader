# DR21 minidb Loading

Started 2026-11-30. Tooling baseline: `dr20/pg2mssql.py` and `dr20/bulk_loader.py`;
read `dr20/issues.md` for the DR20 failure history before loading.

## Source files

- CSVs: `E:\DR21\` (flat, no `casload\` subfolder this time), named
  `minidb_dr21.dr21_<table>.csv`
- PostgreSQL schema DDL: `sql/create_minidb_dr21.sql` in the private repo sdss/casload
  (local clone `H:\GitHub\casload`, master @ 1fc137c). Added 2026-10-27 and updated
  2026-11-06. It is a pg_dump of PostgreSQL 15.19 (DR20's dump was 15.15)
- The DDL has 189 tables (DR20: 186). New: `too_target`, `too_metadata`,
  `catalog_to_too_target`, `catalog_to_too_target_initial`. Dropped: `target_2025dec9`.
  Every DR21 CSV present so far has a matching DDL table. As in DR20, the DDL also
  contains staging tables with no CSV (`*_part1/_part2`, `*_initial`, `carton_csv`,
  `sdss_id_to_catalog_full`, ...)

## Download status (checked 2026-11-30 12:55)

- **Download still in progress**: 145 files / 876 GB present. `sdss_id_flat.csv` was
  growing ~7.7 MB/s. The download runs alphabetically, so the 27 DR20 tables after
  `sdss_id_flat` (`sdss_id_stacked` .. `zari18pms`) are **not yet downloaded**.
  They are NOT dropped tables. Re-diff against DR20 when the download finishes.
- New in DR21 so far: `catalog_to_too_target`

## Known Issues

### 1. Truncated CSV: `sdss_dr19p_speclite` (needs re-download)

| File | Size | Header cols | Last line cols | Trailing newline | mtime |
|---|---|---|---|---|---|
| `minidb_dr21.dr21_sdss_dr19p_speclite.csv` | 1.21 GB | 34 | 12 | no | 2026-11-18 15:51 |

Same failure as the 5 Gaia files in DR20 (Msg 4832, unexpected EOF). The download
apparently stopped on 11-18 and resumed later at the next file, leaving this one
partial. A downloader that skips files that already exist will not fix it. Delete
the file first, then download it again.

All 143 other completed files passed the tail check: the last row ends in a newline
and has the same field count as the header. Check script: head and last 64 KB only.

### 2. Pipe-delimited files (6)

These files use `|` as the field separator, not `,`. The BULK INSERT
FIELDTERMINATOR has to match:

- `allstar_dr17_synspec_rev1`, `field`, `gaia_dr3_nss_two_body_orbit`,
  `sdss_apogeeallstarmerge_r13` (pipe in DR20 too)
- `lamost_dr6`: **now pipe**. This was DR20 issue 2a (comma quoting); the
  requested fix seems to have been made upstream
- `gaia_dr3_vari_rrlyrae`: **newly pipe** in DR21

### 3. `timestamp with time zone` columns (new in DR21), CSVs not yet checked

`too_metadata.last_modified_date` (`timestamp with time zone`) and `too_target.added_date`
(`timestamp(0) with time zone`) become `datetimeoffset` / `datetimeoffset(0)`. DR20 had none.
**TODO when the ToO CSVs arrive:** check the offset format. PostgreSQL writes `+00`;
if SQL Server's BULK INSERT rejects that (it may need `+00:00`), fall back to varchar
or preprocess the file.

## Tooling (dr21/pg2mssql.py)

`dr21/pg2mssql.py` is release-agnostic. It does every hand edit made in DR20:

```
python pg2mssql.py H:\GitHub\casload\sql\create_minidb_dr21.sql <out> --release 21 ^
    --csv-dir E:\DR21 --filegroup MINIDB --skip-tables-without-csv
```

- `--release N` replaces the hardcoded `minidb_dr20`
- PAGE compression uses the 1M-row rule, with rows estimated from each CSV
  (size / mean line length of the first MB). This replaces the hardcoded 16-table list
- `--filegroup MINIDB` adds `ON [MINIDB]` to PKs and indexes (added by hand in DR20)
- `GO` after every PK, index and FK, so one failure doesn't abort the file
- Expression indexes (`allwise`, `gaia_dr2_source`, `guvcat`) go to
  `mssql_indexes_manual_MMDD.sql`, commented out, because each needs a PERSISTED
  computed column
- `--skip-tables-without-csv` drops staging tables and their PK, indexes and FKs.
  **Use it only when the download is complete**, or it will drop real tables
- Type conversions use word boundaries. `timestamp ... with time zone` maps to `datetimeoffset`

**Regression test against DR20** (DR20 DDL + DR20 CSVs, all options on):
- PAGE compression on 73 tables. BestDR20 also has 73 tables at or above 1M rows
- The same 171 table names as the canonical `dr20/mssql_tables_0603.sql`
- PKs and indexes match DR20's hand-finished files (`mssql_pk_0112.sql`,
  `mssql_indexes_0112_portable.sql`), except for statements on staging tables
  that DR20 never created

Not yet automated: the column-level fixes in `mssql_tables_0603.sql` (varchar widths
etc.). Next step: diff the generated DR21 tables against it.

## Tooling port notes (dr20 -> dr21)

- `bulk_loader.py`: `minidb_dr20.` prefix, the `[12:]` slice and the default DB
  name are hardcoded. Parameterise them on the release number. It also needs
  per-file delimiter detection (see issue 2)
