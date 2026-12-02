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

## Download status: COMPLETE (checked 2026-12-01)

- **174 CSVs, 969.9 GB.** No file grew over a 20 s check, and all 174 pass the tail
  check (last row ends in a newline and has the header's field count)
- `sdss_dr19p_speclite` was re-downloaded (1.40 GB, 34/34 fields on the last row).
  Issue 1 is resolved
- Tables = DR20's 171 + `too_target`, `too_metadata`, `catalog_to_too_target`.
  Nothing from DR20 was dropped. Every CSV has a DDL table, and
  `--skip-tables-without-csv` leaves exactly 174

## Known Issues

### 1. Truncated CSV: `sdss_dr19p_speclite` (RESOLVED 2026-12-01: re-downloaded)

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

### 3. The ToO CSVs use PostgreSQL text formats (fixed by preprocessing)

`too_metadata.last_modified_date` (`timestamp with time zone`) and `too_target.added_date`
(`timestamp(0) with time zone`) become `datetimeoffset` / `datetimeoffset(0)`. DR20 had none.

The 3 new ToO tables were exported differently from all the others:

| Problem | CSV value | SQL Server needs | Tables |
|---|---|---|---|
| boolean as `t`/`f` | `t` | `1` (`CAST('t' AS bit)` fails) | `too_metadata` (4 cols), `catalog_to_too_target.best` |
| offset hours only | `2024-12-14 16:13:48-07` | `...-07:00` (fails to cast without `:00`) | `too_target`, `too_metadata` |

Every other table's booleans are `1`/`0` (checked: the first 2,000 rows of every bit
and datetimeoffset column in all 174 CSVs). Fix: `dr21/fix_csv_types.py` writes
corrected copies to `E:\DR21\fixed\`; the originals are untouched. Column types come
from the generated tables file. 219,496 + 219,496 + 976,784 rows were rewritten, and
the script stops on any bit value that isn't t/f/0/1/empty. Load these 3 from `fixed\`.
(Worth asking upstream to export these like the other tables next release.)

### 4. `target.htmid / cx / cy / cz` are empty in the CSV (as in DR20)

`target` (187.5M rows) has the columns but the export leaves them empty, so they load
as NULL. The 5 other tables with these columns (`sdss_dr16_specobj`, `sdss_dr17_specobj`,
`supercosmos`: htmid + cx/cy/cz; `mangadapall`, `mangadrpall`: htmid) arrive fully
populated from the source.

Fix: `dr21/fix_target_htm.sql`, after the load and before the NCIs and FKs. It rebuilds the
table with `htmid = dbo.fHtmEq(ra, dec)` and `cx/cy/cz` from `dbo.fHtmEqToXyz(ra, dec)`.
It needs the Spherical/HTM CLR library in minidb_dr21 first:
`C:\sqlLoader\htm\deploy.bat localhost minidb_dr21`. The DLLs are embedded as hex in
`spSphericalDeploy.sql`. The repo and `C:\sqlLoader` copies differ only in line endings,
and both carry the same assembly build as minidb_dr20_v2. (BestDR20 has a different build.)
htmid matches `minidb_dr20_v2.dr20_target` exactly. The library is used for cx/cy/cz
instead of an inline cos/sin formula, which differed in the last bit for ~7% of 1M rows
tested. DR20 typed cx/cy/cz as `real` (minidb_dr20_v2 and BestDR20.mos_target); DR21
keeps the source's `float`.

**Done 2026-12-01.** HTM library deployed in minidb_dr21 (self-test passed). Rebuild: 187,504,928
rows in 49 min, at DOP 14 while the 8 big BULK INSERTs were running. Every row has ra/dec, and
every row got an htmid. Against `minidb_dr20_v2.dr20_target` on 2M rows with the same target_pk
and ra/dec: htmid 0 differences, cx/cy/cz within 3e-8 (DR20's real precision). Swapped in;
`dr21_target_pkey` is PAGE on MINIDB.

## Database: minidb_dr21 on D:\sql_db

Created 2026-11-30 by `dr21/create_minidb_dr21.sql`. It uses the minidb_dr20_v2 layout:
a 4-file MINIDB filegroup (default), 4 x 420 GB = 1,680 GB pre-sized, a 160 GB log,
SIMPLE recovery. The data goes on D: because E: is down to 1.4 TB free.

Sizing: DR20 used 1,360 GB for 790 GB of CSV (1.72x). DR21's CSVs are about 970 GB.

**Load once, not twice.** DR20 loaded the CSVs into heaps on E: (`minidb_dr20`, 808 GB,
still on disk), then copied them with INSERT..SELECT into `minidb_dr20_v2` on D:. DR21
loads straight from the CSVs into clustered, PAGE-compressed tables in minidb_dr21:
tables, then PKs, then BULK INSERT, then NCIs, then FKs.

### Create took 34 min and blocked master (log zero-fill)

The create used a 160 GB initial log. Instant file initialization covers data files
only, so SQL Server zero-filled the whole log at ~100 MB/s (2 MB writes, one at a
time, 21 ms each). CREATE DATABASE held a lock in `master` for all of it: about 30 min
of blocked-process reports (90-136/min in the monitor), all system tasks or the
collector, no user queries. The script now starts the log at 8 GB.

### sdss4c storage notes

- D: (`data1`) and E: (`data2`) are Storage Spaces simple volumes, each on 10 Samsung
  850 SATA SSDs. sdss4c is used for loading and dev only, and is backed up after each
  major step
- A write-through I/O at queue depth 1 (2 MB, ~21 ms) is slow on these drives. Bulk-load
  data writes keep many I/Os in flight and should be much faster. If load throughput
  is a problem, measure with DiskSpd

## Final schema: `dr21/mssql_*_1201.sql` (2026-12-01)

Generated with the full CSV profile (174 tables, **4,985,654,455 rows**, 0 bad rows):

```
python pg2mssql.py H:\GitHub\casload\sql\create_minidb_dr21.sql . --release 21 ^
    --csv-dir E:\DR21 --filegroup MINIDB --csv-profile csv_profile.json --skip-tables-without-csv
```

- 174 tables; all 493 `varchar(max)` columns sized from the data, none left as max
- 171 PKs (74 PAGE-compressed), 884 indexes, 104 FKs, 3 expression indexes set aside
- **3 tables have no PK in the source DDL** and load as heaps: `catalog_from_sdss_dr19p_speclite`,
  `catalog_to_too_target`, `opsdb_apo_exposure` (same as DR20 for the two older ones)

## Full load (2026-12-01): 174 tables, 4,985,654,455 rows, 0 failures

`bulk_loader.py --parallel 8`, smallest first, 11:16 → 20:41 (9 h 25 m); the three ToO
tables were loaded earlier from `fixed\`. Every table's row count matches `csv_profile.json`.

- Each BULK INSERT is **CPU-bound on one core** (CPU time ≈ elapsed, no waits): 4–9 MB/s
  per table, parsing CSV and PAGE-compressing. Disk was not the limit
- Smallest-first put the five largest tables at the end. allwise (95 GB) alone took 6 h,
  the longest single table (catwise 4.2 h, gaia_dr3_astrophysical_parameters 3.2 h).
  **Next release: largest first and `--parallel 16`** should roughly halve the wall time
- tempdb stayed small: the big CSVs appear to be in key order, so no large sorts
- Data after load (clustered + heaps): **501 GB** for 970 GB of CSV (0.52x)
- A table under BULK INSERT ... TABLOCK blocks even `sys.dm_db_partition_stats` for it.
  Use `SET LOCK_TIMEOUT` in status queries, or read the DMVs (`sys.dm_exec_requests`)

### Secondary indexes: PAGE compression on 1M+ row tables (new in DR21)

DR20 left every NCI uncompressed (983 in minidb_dr20_v2, 204 `mos_` NCIs in BestDR20).
Measured on DR21 by building each test index both ways:

| Index | Key | NONE | PAGE | Saved |
|---|---|---|---|---|
| twomass_psc.jdate | double | 999 MB | 535 MB | 47% |
| twomass_psc.ph_qual | char(3) | 721 MB | 464 MB | 36% |
| twomass_psc.designation | varchar | 1,671 MB | 1,375 MB | 18% |
| gaia_dr2_source.parallax | double | 1,349 MB | 1,260 MB | 7% |

`pg2mssql.py` now compresses NCIs with the same 1M-row rule as the PKs: 453 of 884.
`run_ddl.py` builds them per statement, largest table first, resumable, and
`--only-loaded` lets it start on finished tables while the last loads run.

**Result (2026-12-01/02): 884 / 884 NCIs OK.** 876 in 6.5 h overnight (`--parallel 4`,
largest first; the 21 `sdss_id_to_catalog` indexes ~12 min each), then allwise's 8 after
its load (7 min).

## Foreign keys (2026-12-02): 104 / 104, all trusted

First pass: 93 OK, 11 failed, all with Msg 1778 / 1753 (column types or lengths differ).
No orphan rows. PostgreSQL accepts an FK between int and smallint, char and varchar, or
varchar(20) and varchar(255); SQL Server needs the exact same type. DR20 had 9 of the
same 11 failures and left them (`dr20/FK_FAILURES_REPORT.md`).

Fix (`fix_fk_types.sql`): **widen the narrower side, never shrink**, and char -> varchar.

| FK (child -> parent) | Was | Widened to |
|---|---|---|
| 5 opsdb_* (`completion_status_pk`, `exposure_flavor_pk`, `camera_pk`) | child smallint, parent int | child int |
| carton.target_selection_plan -> targetdb_version.planname | child varchar(20) | varchar(50) |
| catalog_to_mangatarget / mastar_goodstars / marvels_dr11_star | parent varchar(20/25/50) | parent varchar(255) (drop + re-add PK) |
| sdss_dr16_qso (plate, fiberid, mjd) -> sdss_dr16_specobj | parent smallint | parent int (4 NCIs dropped + rebuilt) |
| catalog_to_catwise2020 -> catwise2020.source_id | parent char(25) | parent varchar(25), RTRIMmed (ids are 18 chars) |

catwise was rebuilt like target (empty copy, `INSERT ... WITH (TABLOCK)`, swap): 70.65M
rows in 85 min. The clustered insert into a PAGE table is single-threaded (~1M rows/min);
the scan and sort are parallel. `mssql_tables_1201.sql` has the new types.

Still `character(n)`: 89 other columns, passed through by pg2mssql. They don't block
anything; converting them to varchar is optional.

**For DR22:** pg2mssql.py should do this widening itself (read the FK file, compare the
two columns' types, widen the narrower one in the tables file).

## mos_target view + cone-search functions (2026-12-02)

`mos_target_functions.sql`: as in minidb_dr20_v2 (made there 2026-02-11, not in the repo
until now), a view `mos_target` = `SELECT * FROM dr21_target`, and
`fGetNearby/NearestMosTarget Eq/XYZ`, with the function text copied unchanged.
They need an index on `htmid`, which the PostgreSQL schema doesn't have: added
`dr21_target_htmid_idx (htmid) INCLUDE (cx, cy, cz)`, PAGE (2 min; DR20's had a
different name, `idx_target_htmid`, and was uncompressed, 6.2 GB).

Check against DR20 at (180, -0.5), 5': same nearest target (335986333, same htmid);
109 rows vs 107 (DR21 has new targets); distances agree to ~1e-8' (DR20 cx/cy/cz
were `real`). 135 ms.

## Expression indexes (2026-12-02): `expression_indexes.sql`

The 3 PostgreSQL expression indexes (`mssql_indexes_manual_1201.sql`) as a computed
column + index on it, with DR20's column names. NCIs PAGE (DR20's were uncompressed).

| Table | Column | How | Time |
|---|---|---|---|
| allwise (62M) | `w1mpro_w2mpro` (numeric) | **not persisted**: numeric is precise, so it can be indexed without rewriting the 50 GB table | 58 s |
| guvcat (13M) | `fuv_mag_nuv_mag` (real) | PERSISTED (real/float are imprecise: must persist to index) | 8 min |
| gaia_dr2_source (63M) | `parallax_parallax_error` (float) | PERSISTED (23 min) + `ALTER TABLE REBUILD` (4 min) to repack the split pages; 28.7 GB after | 28 min |

Check: `parallax_parallax_error = parallax - parallax_error` on all 63.3M rows.

## webuser (2026-12-02): `webuser.sql`

Existing server login `webuser`: db_datareader + EXECUTE, SHOWPLAN, VIEW DEFINITION
database-wide, as in BestDR20 (minidb_dr20_v2 had only db_datareader). Tested with
`EXECUTE AS USER`: tables, `mos_target`, the cone-search TVFs and scalar functions
(`fHtmEq`, `fDistanceEq`) all work; CREATE TABLE is denied. db_datareader alone covers
TVFs (SELECT) but not scalar functions (EXECUTE).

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

**Two converter bugs found and fixed. Both affected DR20 too:**
- **`CREATE UNIQUE INDEX` was silently dropped.** The parser only matched
  `CREATE INDEX`, so all 22 DR20 unique indexes were lost (`minidb_dr20_v2` has 0).
  A SQL Server FK must reference a PK *or a unique index*, which explains two DR20
  failures in `FK_FAILURES_REPORT.md` ("no primary or candidate keys" on
  `twomass_psc`, `sdss_dr16_specobj`). DR21 has 18 unique indexes, and 4 FKs depend on them.
  Caveat: PostgreSQL unique indexes allow many NULLs, SQL Server's allow one. If a
  unique index fails on duplicate NULLs, that is why
- **The `plan` → `planname` rename was missed inside parentheses.** The old rule
  matched `' plan '` and `' plan,'` with spaces, so `(plan)` in index and FK column
  lists stayed unrenamed. That broke 2 unique indexes and the
  `carton → targetdb_version(plan)` FK (cf. DR20's `mssql_fk_0112_skip_plan.sql`).
  It is now a regex that matches whole identifiers only

### varchar sizing (2026-11-30)

DR20's only column-level fixes (485 columns) were `varchar(max)` → `varchar(n)`. DR21
sizes them before loading: `profile_csv.py` reads the CSVs and saves the longest
value per column to `dr21/csv_profile.json`. `pg2mssql.py --csv-profile` then sizes
each column at the longest value + 25%, rounded up to a size step.

- 81 CSVs, 466 GB, 25 min with 12 workers (~40 MB/s per Python process)
- 358 columns sized. 151 stay `varchar(max)`: they belong to the **22 tables not yet
  downloaded**. Rerun when the download finishes; reruns are incremental
- **All 19 columns DR20 widened by hand come out at least that wide.** 18 match exactly;
  `sdss_dr16_qso.mjd_duplicate` comes out at 1000
- No DR21 value is longer than DR20's size for the same column. The 4 columns that
  come out wider than DR20 do so only because of the headroom
- Row-shape check: 0 bad rows apart from the truncated `sdss_dr19p_speclite`.
  `twomass_psc` was first measured mid-download and showed 1 bad row; re-measured
  complete: 57,252,467 rows, 0 bad

### Test load: dr21_cadence (2026-11-30)

The pipeline works end to end. Generated table, then clustered PK on MINIDB, then
`BULK INSERT ... FORMAT='CSV', CODEPAGE='65001', TABLOCK`, then the unique index:
7,167 rows in 154 ms. The row count and the longest label (42) match `csv_profile.json`.
The table is left in minidb_dr21; the full tables script drops and recreates it.

**Empty strings load as NULL.** PostgreSQL CSV writes an empty string as `""` and NULL as
an unquoted empty field. BULK INSERT loads both as NULL. `cadence.label_version` has 3,385
`""` (empty strings in the source) and they arrive as NULL. DR20 used the same BULK INSERT
settings. This only matters for queries like `WHERE col = ''`. Not worked around.

### Download notes

- Files do not arrive in alphabetical order. A finished file gets the **server's**
  timestamp (October), so LastWriteTime does not show when it arrived; CreationTime does.
  `sdss_dr19p_speclite` keeps an 11-18 LastWriteTime, which confirms its copy never finished
- `profile_csv.py` re-measures any table whose CSV size has changed since it was
  measured, so files read mid-download are redone automatically

## Tooling port notes (dr20 -> dr21)

- `bulk_loader.py`: `minidb_dr20.` prefix, the `[12:]` slice and the default DB
  name are hardcoded. Parameterise them on the release number. It also needs
  per-file delimiter detection (see issue 2)
