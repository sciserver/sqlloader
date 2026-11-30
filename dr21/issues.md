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

## Tooling port notes (dr20 -> dr21)

- `pg2mssql.py`: `COMPRESSION_TABLES` is a hardcoded `dr20_*` list, and the
  `minidb_dr20` default is hardcoded. Replace the list with the 1M-row threshold
  rule used for BestDR20
- `bulk_loader.py`: `minidb_dr20.` prefix, the `[12:]` slice and the default DB
  name are hardcoded. Parameterise them on the release number. It also needs
  per-file delimiter detection (see issue 2)
