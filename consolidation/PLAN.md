# Sharing imaging data across SDSS releases — plan

Started 2026-12-11. Status and results: [STATUS.md](STATUS.md).

## Goal

Hold PhotoObjAll and the other tables that do not change between data releases **once** per server,
in a shared base database, and expose them in each `BestDRnn` through views so users still see every
table in "their" release as usual. Several releases then fit on one existing server instead of one
full copy each. Reason: no budget for new servers (hardware is ~5x the usual price).

Target layout: each big-storage server holds a **group** of releases plus its own copy of the base DB,
e.g. DR18/19/20 on one server, DR15/16/17 on another.

Scope for now: **DR17, DR18, DR19, DR20**. DR21 stays a full, standalone release.

## Naming

The base DB is named for what it holds, never after a release:
**`BestCore_vN` or `BestBase_vN`** (choice open). Not `SDSSImaging…` — `sdssimagedb` already exists.
The 2018 attempt pointed views at `BestDR15`, which made "drop DR15" impossible to reason about.

## What we found (metadata comparison, 2026-12-11)

- BestDR20 vs BestDR18: 141 tables / 9.73 TB identical (rows + column signature); ~96% of BestDR20.
- DR17–20 share 131 tables (~9.5 TB). DR17's own data is ~1 GB.
- PhotoObjAll has the same 1,231,051,050 rows in DR8–DR20. Its schema changes once, at DR14/15
  (`specObjID` bigint -> numeric(20)). DR13 is the hinge release (DR8–12 photo schema, DR15+ rest).
- Filegroups are laid out the same in DR17–20. Shared data = PHOTO, ATLAS, FRAME, WISE, DATAFG,
  ~360 GB of SPEC, and one misplaced PhotoObjAll NCI (`i_PhotoObjAll_SpecObjID_cx_cy_cz`, 117 GB)
  on PRIMARY. Each release's own data lives only in MINIDB, SPEC and PRIMARY.

| Group | Shared | Total consolidated | As full copies |
|---|---|---|---|
| DR18–20 | 141 tables, 9.5 TB | 11.3 TB | 30.3 TB |
| DR17–20 | 131 tables, 9.5 TB | 11.3 TB | ~41 TB |
| DR15–20 | 97 tables, 8.9 TB | 13.8 TB | 58.4 TB |
| DR8–12 | 9.1 TB | 13.4 TB | 50 TB |

These are metadata matches only; the content checksum (STATUS.md) is what confirms them.

## Design

- **Views, not synonyms.** Synonyms have no `sys.columns`, which breaks the schema browser, CasJobs
  and `fDocColumns`. A simple `SELECT *`-style view is expanded into the query, so no performance cost.
- Views cannot cross instances, so the base DB must be on the same server as its releases.
- Foreign keys cannot cross databases; FKs from per-release tables (zoo2*, SpecPhotoAll, ...) to shared
  tables are dropped or documented.
- `DB_CHAINING` is off: grant read on the base DB to the release users (webuser etc.).
- Per-release metadata tables that happen to match today stay **in each release**, not in the base DB:
  SiteConstants, SiteDBs, PubHistory, RecentQueries, PartitionMap, FileGroupMap, SDSSConstants,
  SkipFinishPhases, LoadHistory, Run, ...
- The table classification (shared / per-release) is a file in this repo
  (`shared_tables_dr17_20.txt` for now), not a table in someone's personal DB as in 2018.
- `fDocColumns` needs a generic fix (the 2018 version tested "is PhotoObjAll a view").

## Pilot on sdss4c

sdss4c is the load/dev server (RAID 0, not production), SQL 2022.

1. Free space (user): old CSVs, backups, minidb_dr20 / minidb_dr20_v2 / minidb2 / TestXmatch, etc.
   Keep `E:\DR21` and minidb_dr21.
2. Build thin **DR17, DR18, DR19** first, with views pointing at the existing BestDR20. DR17 first:
   it is nearly all code and metadata.
3. Copy each release's own tables over linked servers (sdss4h = DR17, sdss4k = DR18,
   xmatch01 = DR19 as `Skynode_SDSSDR19`; a linked server to xmatch01 still has to be added,
   MSOLEDBSQL rather than the deprecated SQLNCLI). Pre-create each table with its clustered index,
   PAGE compression and filegroup; load with TABLOCK in key-range chunks; verify row counts.
4. Script each release's code (functions, procedures, views, HTM assemblies, users) from its source DB.
5. **DR20 last:** no new backup needed — the 2026-07-28 full backup on the share is current
   (plus the changes recorded in `dr20/post_backup_fixes.md`). Rename BestDR20 to the base DB, build a thin BestDR20 with the loader
   scripts plus its own tables (~0.7 TB), strip the base DB of per-release data (drop MINIDB),
   then regenerate all views to point at the base DB.

Why not restore backups instead of copying: piecemeal restore needs read-only filegroups or FULL
recovery for the rest (DR17/19/20 are SIMPLE with no read-only filegroups), and SQL 2022 backups
(DR19, DR20) cannot be restored on SQL 2019.

## Partitioning and columnstore

- **No partitioning** for PhotoObjAll: queries filter on htmID, ra/dec, type, flags, magnitudes —
  no partition key to eliminate on; aligned NCI seeks would hit every partition; static data gets no
  maintenance benefit.
- **Not a clustered columnstore** for now: plain CCI measured *larger* than PAGE on the float-heavy
  PhotoTag columns; COLUMNSTORE_ARCHIVE was ~22% smaller; single-object lookups by objID get slower.
- **Side-by-side test (decided 12-14):** build PhotoObjAll as a CCI in its own filegroup in BestDR20
  (droppable), and compare it with the rowstore using the real `spTestQueries` (37 standard queries,
  cold cache, results in QueryResults). Size first from a ~1% sample (`cci_sample.sql`, scratch DB
  TestCCI). Timing runs only once the checksum is done and nothing else is running on sdss4c.
- Cheaper wins first: PAGE-compress PhotoObjAll's 16 uncompressed NCIs (1.78 TB); test a nonclustered
  columnstore in place of the 528 GB `i_PhotoObjAll_PhotoTag`.

## Lessons from the 2018 DRx branch (`origin/DRx`, `schema/sql/DRx/`)

- Views pointed at a full release DB (BestDR15) instead of a base DB named by content.
- The common/per-release list lived in a personal DB (`suedb.dbo.DRxTables`).
- Missed objects (PhotoObjAll in `drx-views.sql`, the Run view patch) — generate views from the
  classification list and check the result against the source release's object list.
- Never merged; no content verification of "same" tables.

## Open items

- BestCore vs BestBase.
- Permissions in the base DB; cross-DB FKs; `fDocColumns` fix.
- nsatlas: DR17's copy has a load bug (see STATUS.md); DR17 will get the corrected values.
