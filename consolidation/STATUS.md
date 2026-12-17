# Consolidation — status

Newest entries first. Plan: [PLAN.md](PLAN.md).

## 2026-12-17 (afternoon) — hybrid built; plans show NCIs on a CCI lack objID; NOT timed

`cci_hybrid_ncis.sql` ran 10:37–13:37, no errors. Sizes (PAGE): mode_cy_cx_cz_htmID 107.9 GB,
field_run_rerun_camcol 76.2, run_camcol_rerun_type 67.6, objID_mode_type_flags 21.0 = **273 GB**
(more than the 150–200 GB estimate). Whole CCI copy now 2,197 + 110 + 273 + 13 = **2.59 TB** (rowstore 4.85 TB).

Swapped in, compiled the 14 regressed queries (estimated plans only), swapped back (PhotoObjAll = rowstore).
Only 4 of the 14 now use a new index: Q01, Q10, Q10A (objID_mode_type_flags) and QSX04 (field_run…).
The other 10 still pick a full CCI scan. Two reasons:

1. **An NCI on a clustered columnstore does not carry objID.** On the rowstore every NCI silently
   contains the clustering key (objID); on a CCI the row locator is a rowgroup position. The copied
   key lists therefore do not cover any query that returns or joins on objID. QSX01 forced onto
   run_camcol_rerun_type: est. cost 28,796 (scan + a CCI lookup per row) vs 1,477 for the CCI scan.
   Fix: add `objID` to every hybrid NCI (+~10 GB each), as the existing htmID NCI already does.
2. **Costing.** Q07 does not need objID and the forced seek is covering, but it is estimated at
   5,175 vs 1,931 for the scan; measured the other way round (CCI 28.4 s vs 22.3 s with this NCI on the
   rowstore). Same pattern as Q12. The optimizer does not charge ARCHIVE decompression CPU enough.

No timing run: with these plans it would repeat the `cci_archive` numbers for 10 of the 14 queries.

## 2026-12-17 — hybrid: CCI + the NCIs the regressed queries used (building)

Estimated plans (rowstore, `SHOWPLAN_XML`) of the 14 regressed queries -> PhotoObjAll index used:

| Rowstore NCI (uncompressed) | Queries | In the hybrid? |
|---|---|---|
| mode_cy_cx_cz_htmID… (110.5 GB) | Q07, Q13, Q16, QSX11 | yes |
| run_camcol_rerun_type… (90.3 GB) | QSX01, QSX09, QSX15 | yes |
| field_run_rerun_camcol… (92.1 GB) | QSX04 | yes |
| PhotoTag (528.4 GB), objID seek | Q01, Q10, Q10A | replaced by `objID INCLUDE (mode, type, flags)`: on the CCI these join Galaxy on objID and look up into the columnstore only for mode/type/flags |
| ra_dec_type_mode + parentid_mode_type + clustered lookups | Q20 (1.47x) | no: not covering on the rowstore either (needs petroMag/petroR50), would still look up into the CCI |
| run_mode_type_flags… (79.6 GB) | Q14 (+9%) | no, for now (80 GB for 9%) |
| htmID_cx_cy_cz_type… | Q12 (3.1x) | no: the CCI's own htmID NCI already covers it; the optimizer prefers a full CCI scan (est. cost 4,632 vs 6,818 for the seek) that is 3x slower in practice. A costing problem, not a missing index; an htmID-ordered CCI would make the scan itself cheap. |

`cci_hybrid_ncis.sql` (rerunnable, PAGE, filegroup CCITEST) started 2026-12-17; expected ~150–200 GB
on top of the 2.31 TB. Then swap, rerun spTestQueries as `cci_hybrid`, compare with `rowstore`.

## 2026-12-16 (night) — spTestQueries timing result: CCI 3x faster overall, 14 queries worse

Columnstore run (`cci_archive`, n=2): warm-up 18:59–19:48, timed 19:48–21:24. Swapped back to the
rowstore at ~21:30 (BestDR20.PhotoObjAll = rowstore again). Full output: `cci_compare_out.txt`.

Two timed passes: **rowstore 295 min, ARCHIVE CCI 95 min.** Per query (31): 17 better, 3 ~same,
**14 WORSE**, 0 row-count differences. By the decision rule the CCI alone does not pass.

| Group | Queries | Rowstore -> CCI (avg s) |
|---|---|---|
| Full-table scans | Q05, Q15A, QSX03, QSX08, QSX12, QSX05, Q03, QSX10, QSX02, QSX06, QSX13, QSX07, Q02 | ~750 -> 24–75 (Q02 133 -> 23) |
| Point / cone lookups | QSX04 (obj, field), Q01 (fGetNearbyObjEq), Q10, Q10A | 0.34 -> 3.21; 0.03 -> 0.14; ~0.35 -> 0.4 |
| Narrow covering-NCI queries | Q13, QSX11, Q16, Q20, QSX15, QSX01, Q07, QSX09 | 11–26 -> 18–38 (1.2–2.4x) |
| HTM region + Galaxy | Q12 | 5.0 -> 15.8 (CPU 1.5 s -> 141 s) |
| ~same | Q14 (+9%), Q17, Q08; Q18, Q06 slightly better | |

Reading: the CCI removes the ~750 s base-table scans; it loses where a narrow NCI used to cover the
query, and on seek-then-lookup (htmID NCI -> columnstore lookups for the other Galaxy columns).
Next: hybrid = ARCHIVE CCI + the few (PAGE) NCIs the 14 regressed queries used; find them from the
rowstore's estimated plans, size them on PhotoObjAll_cci, rerun those queries.
Caveats: 2 passes per side, single user, cold cache, spTestQueries is not the real workload.

`cci_swap.sql` fix: its guard counted background tasks (GHOST CLEANUP in BestDR20 blocked the swap
back); now counts user sessions only.

## 2026-12-16 (evening) — spTestQueries timing: rowstore done, columnstore running

Rowstore (`cci_test_run.sql`, label `rowstore`, n=2): warm-up 11:25–13:57 (2 h 32 m), timed passes
13:57–18:57 (~2.5 h each); 31 queries per pass (spTestQueries says 36, six are commented out), all
recorded. spTestTimeStart/End raised 14 arithmetic overflows: `@@CPU_BUSY` has overflowed int on this
long-running server, so QueryResults.cpu_sec is wrong; elapsed is fine and real per-statement CPU is in
TestCCI.dbo.cci_test_stmt. 18:58: swapped (PhotoObjAll = ARCHIVE CCI, rowstore = PhotoObjAll_rowstore),
CCI run started with the same settings. Swap back with `cci_swap.sql` when done.

Side effort (benchmark to replace spTestQueries): `bench/extract_casjobs.py` copied a year of DR16–20
CasJobs jobs (80,155) from BatchAdmin.batch.Jobs to TestCCI.dbo.casjobs_jobs on sdss4c.

## 2026-12-16 (later) — checksum stopped before PhotoObjAll finished

Stopped at 11:15 by decision. Each release from DR15 on is created by renaming the previous
release's database, so the shared tables are physically the same table carried forward, not
reloaded. The checksum confirms that: 130 of 131 tables fully checked; the only differences are the
expected per-release SiteConstants/SiteDBs and the DR17 nsatlas bug (an in-place change, not a reload).
PhotoObjAll: DR18 = DR19 on all 27 chunks, DR20 matches on chunks 1–5, DR17 on chunks 1–2. Finishing
would have taken until ~12-18 and blocked the timing run on sdss4c. The state files are kept, so
`checksum_shared.py run` with the same arguments resumes it if ever needed.
Still worth doing once before BestDR20 becomes the base DB: `DBCC CHECKDB` (soundness of the one
copy everyone will point at, which cross-release checksums don't test).

## 2026-12-16 — checksum nearly done; REORGANIZE stopped

Checksum 11:07: 127 match, same 3 differ, only PhotoObjAll left. AtlasOutline, Frame, PhotoProfile
identical in all four. PhotoObjAll: DR18 = DR19 on all 27 chunks; DR20 (5 done) and DR17 (2 done)
match so far. DR20 ~45 min/chunk (done ~tonight), DR17 ~70–95 min/chunk on sdss4h (~tomorrow evening).
Timing on sdss4c only needs the DR20 side finished.

`REORGANIZE ... COMPRESS_ALL_ROW_GROUPS` on PhotoObjAll_cci ran 23 h and made it worse: it merged
rowgroups into 462 "REORG" groups averaging 126K rows -> 4,331 rowgroups (avg 284K, was 3,308 / 370K),
2,270 GB (was 2,183). Stopped. Delta stores are all compressed. Lesson: on this 509-column ARCHIVE
table, don't REORGANIZE; if the size matters for the decision, REBUILD with a bigger memory grant.

## 2026-12-15 — PhotoObjAll_cci built

Load 2026-12-14 20:55 -> 12-15 11:13 (27 chunks, ~32 min each at MAXDOP 8, alongside the checksum),
then both NCIs by ~12:10. Row count 1,231,051,050 = PhotoObjAll.

| | Rowstore (today) | ARCHIVE columnstore |
|---|---|---|
| Base table | 3,069.4 GB (PAGE clustered) | 2,182.8 GB |
| objID | (clustered key) | 13.4 GB NC PK |
| htmID | 86.2 + 110.5 GB (two NCIs) | 110.3 GB covering NCI |
| Other 14 NCIs | ~1,580 GB | none |
| **Total** | **~4,850 GB** | **~2,307 GB (−52%)** |

3,308 compressed rowgroups (avg ~370K rows; trims split DICTIONARY_SIZE / MEMORY_LIMITATION);
2.1M rows left in 7 open delta stores -> REORGANIZE WITH (COMPRESS_ALL_ROW_GROUPS = ON) running.
Timing with spTestQueries waits for the checksum to finish (DR20 side still reading PhotoProfile).

## 2026-12-14 — PhotoObjAll_cci build started (side-by-side test)

`cci_build.sql` (resumable; progress in TestCCI.dbo.cci_build_progress), undo with `cci_drop.sql`.
New filegroup **CCITEST** in BestDR20 (4 files on D:\sql_db, 500 GB each, autogrow). `PhotoObjAll_cci`
= COLUMNSTORE_ARCHIVE, loaded in objID order in the 27 checksum chunks at MAXDOP 8, then:
- `pk_PhotoObjAll_cci_objID` — nonclustered PK on objID, PAGE
- `i_PhotoObjAll_cci_htmID` — htmID INCLUDE (objID, run, camcol, field, rerun, type, mode, flags,
  cx, cy, cz, ra, dec, u, g, r, i, z), PAGE: covers fGetNearbyObjXYZ / fGetObjFromRect
Running alongside the checksum (both read PhotoObjAll from E:), so expect a day or more.
Next: swap names, run spTestQueries on each (after the checksum is done).

## 2026-12-14 — PhotoObjAll columnstore size sample

`cci_sample.sql` + `cci_sample_rebuild.sql` (scratch DB TestCCI on sdss4c D:; BestDR20 untouched).
12,582,912 rows = three contiguous objID ranges (start / middle / end), same rows in each copy;
columnstores rebuilt at MAXDOP 1 after the first load left delta stores and trimmed rowgroups.

| Copy | Bytes/row | vs PAGE | Full table (1.231B rows) |
|---|---|---|---|
| PAGE rowstore (current) | 2,682 | — | 3.07 TB (actual: 2,677 B/row) |
| Clustered columnstore | 3,634 | **+36%** | ~4.2 TB |
| Columnstore ARCHIVE | 1,940 | **−28%** | ~2.2 TB |

- Plain CCI is not an option on size: the 459 float/real columns barely compress (each real column
  ~7.6 B/row). Same direction as the TestXmatch result.
- Rowgroups are cut short by **DICTIONARY_SIZE** (42 of 49), not just memory: average ~257K rows instead
  of 1,048,576. Not fixable with a bigger memory grant; it is the table's width.
- Rebuild speed at MAXDOP 1: ~37–42 min per 12.6M rows -> ~60–70 h single-threaded for the full table;
  a parallel build is needed (memory per thread is shared, more trimming).
- Side-by-side test should use **ARCHIVE** (~2.2 TB, fits on D:), plus a nonclustered PK on objID.
  ARCHIVE costs CPU to decompress, so the spTestQueries timings decide.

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
