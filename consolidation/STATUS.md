# Consolidation — status

Newest entries first. Plan: [PLAN.md](PLAN.md).

## 2026-12-14 — sdss4c space after cleanup

Dropped minidb_dr20, minidb_dr20_v2, minidb2 and E:\DR20 CSVs. Free: **D: 4.54 TB, E: 2.34 TB
(6.88 TB, was ~2.6)**. Enough for the thin DR17/18/19 (~1.1 TB own data) and, later, DR20's own
tables (~0.7 TB). Still removable if needed: TestXmatch (0.96 TB), weblog_old / dev_weblog /
Weblog_Rescue (8.8 TB), E:\sql_db\weblog_20240402.bak (0.38 TB).

## 2026-12-14 — content checksum of the 131 shared tables (DR17–20)

`checksum_shared.py` compares the 131 tables in `shared_tables_dr17_20.txt` across:

| Label | Server / database |
|---|---|
| DR20 | sdss4c / BestDR20 (reference for the plan) |
| DR17 | sdss4h / BestDR17 |
| DR18 | sdss4k / BestDR18_v18_7 |
| DR19 | xmatch01 / Skynode_SDSSDR19 |

Method, per key-range chunk: `COUNT_BIG(*)`, `SUM(BINARY_CHECKSUM(*))`, `CHECKSUM_AGG(BINARY_CHECKSUM(*))`,
plus a SHA2_256-based sum for each `(max)` column (BINARY_CHECKSUM missed a dropped trailing byte in a
test). Chunk bounds come from DR20's clustered-index histogram. 296 chunks, ~7.8 TB per server,
MAXDOP 4, one query at a time per server. Resumable: rerun the same command.

```
python checksum_shared.py run --tables shared_tables_dr17_20.txt \
  --target DR20=localhost/BestDR20 --target DR17=sdss4h/BestDR17 \
  --target DR18=sdss4k/BestDR18_v18_7 --target DR19=xmatch01/Skynode_SDSSDR19 --maxdop 4
python checksum_shared.py report --tables shared_tables_dr17_20.txt --labels DR20,DR17,DR18,DR19
```

Checks before the full run: chunks cover every row exactly once (Zone, SpecObjAll); a +1e-9 change to
one `ra` in a copy of Field changed both checksums.

Started 11:15. At 14:50: **119 match, 3 differ, 9 still running.**

| Table | Result |
|---|---|
| SiteConstants, SiteDBs | Differ — expected, per-release metadata, stays in each release. |
| nsatlas | DR17 differs, DR18/19/20 agree. Every DR17 row has 128 added to `in_dr7_lss` (129/128 instead of 1/0; counts 583,097 / 58,312 identical). DR17 load bug, fixed from DR18 on. DR17 users get correct values once it points at the base DB. |

Still running (~7.4 TB per server): PhotoObjAll, AtlasOutline, Frame, PhotoProfile, Neighbors,
WISE_allsky, SpecObjAll, PhotoObjDR7, PhotoPrimaryDR7. ~100 MB/s per server; expected 12-15/16.

Decided today: DR21 stays a full copy; scope DR17–20; pilot on sdss4c; base DB name
BestCore_vN or BestBase_vN.
