-- Hybrid test: add to PhotoObjAll_cci (ARCHIVE columnstore, filegroup CCITEST) the few nonclustered
-- indexes that the spTestQueries regressions used on the rowstore (2026-12-17, from estimated plans):
--   mode_cy_cx_cz_htmID...      Q07, Q13, Q16, QSX11
--   run_camcol_rerun_type...    QSX01, QSX09, QSX15
--   field_run_rerun_camcol...   QSX04
--   objID INCLUDE (mode, type, flags): Q01, Q10, Q10A joined Galaxy on objID and then looked up into
--     the columnstore only for mode/type/flags (the rowstore used the 528 GB PhotoTag NCI instead).
-- Keys copy the rowstore indexes exactly; PAGE compression. Rerunnable: existing indexes are skipped.
-- KNOWN GAP (found 2026-12-17 after the build): an NCI on a clustered columnstore does not carry the
-- objID clustering key the rowstore NCIs carry implicitly, so the first three below do not cover queries
-- that return or join on objID (see STATUS.md). Add objID before relying on them.
-- Undo: drop the four i_PhotoObjAll_cci_* indexes created here (cci_drop.sql drops the whole table).
-- Must run while PhotoObjAll_cci is NOT the active PhotoObjAll (see cci_swap.sql).
SET NOCOUNT ON;
USE BestDR20;
GO
IF OBJECT_ID('dbo.PhotoObjAll_cci') IS NULL
BEGIN
    RAISERROR('dbo.PhotoObjAll_cci not found - is the columnstore swapped in? Run cci_swap.sql first.', 16, 1);
    SET NOEXEC ON;
END
GO
DECLARE @t varchar(30) = CONVERT(varchar(30), SYSDATETIME(), 120);
RAISERROR('%s start i_PhotoObjAll_cci_mode_cy_cx_cz_htmID', 0, 1, @t) WITH NOWAIT;
IF INDEXPROPERTY(OBJECT_ID('dbo.PhotoObjAll_cci'), 'i_PhotoObjAll_cci_mode_cy_cx_cz_htmID', 'IndexID') IS NULL
    CREATE NONCLUSTERED INDEX i_PhotoObjAll_cci_mode_cy_cx_cz_htmID ON dbo.PhotoObjAll_cci
        (mode, cy, cx, cz, htmID, type, flags, ra, dec, u, g, r, i, z)
        WITH (DATA_COMPRESSION = PAGE, MAXDOP = 8) ON [CCITEST];
GO
DECLARE @t varchar(30) = CONVERT(varchar(30), SYSDATETIME(), 120);
RAISERROR('%s start i_PhotoObjAll_cci_run_camcol_rerun_type', 0, 1, @t) WITH NOWAIT;
IF INDEXPROPERTY(OBJECT_ID('dbo.PhotoObjAll_cci'), 'i_PhotoObjAll_cci_run_camcol_rerun_type', 'IndexID') IS NULL
    CREATE NONCLUSTERED INDEX i_PhotoObjAll_cci_run_camcol_rerun_type ON dbo.PhotoObjAll_cci
        (run, camcol, rerun, type, mode, flags, ra, dec, fieldID, field, u, g, r, i, z)
        WITH (DATA_COMPRESSION = PAGE, MAXDOP = 8) ON [CCITEST];
GO
DECLARE @t varchar(30) = CONVERT(varchar(30), SYSDATETIME(), 120);
RAISERROR('%s start i_PhotoObjAll_cci_field_run_rerun_camcol', 0, 1, @t) WITH NOWAIT;
IF INDEXPROPERTY(OBJECT_ID('dbo.PhotoObjAll_cci'), 'i_PhotoObjAll_cci_field_run_rerun_camcol', 'IndexID') IS NULL
    CREATE NONCLUSTERED INDEX i_PhotoObjAll_cci_field_run_rerun_camcol ON dbo.PhotoObjAll_cci
        (field, run, rerun, camcol, type, mode, flags, rowc, colc, ra, dec, u, g, r, i, z)
        WITH (DATA_COMPRESSION = PAGE, MAXDOP = 8) ON [CCITEST];
GO
DECLARE @t varchar(30) = CONVERT(varchar(30), SYSDATETIME(), 120);
RAISERROR('%s start i_PhotoObjAll_cci_objID_mode_type_flags', 0, 1, @t) WITH NOWAIT;
IF INDEXPROPERTY(OBJECT_ID('dbo.PhotoObjAll_cci'), 'i_PhotoObjAll_cci_objID_mode_type_flags', 'IndexID') IS NULL
    CREATE UNIQUE NONCLUSTERED INDEX i_PhotoObjAll_cci_objID_mode_type_flags ON dbo.PhotoObjAll_cci
        (objID) INCLUDE (mode, type, flags)
        WITH (DATA_COMPRESSION = PAGE, MAXDOP = 8) ON [CCITEST];
GO
DECLARE @t varchar(30) = CONVERT(varchar(30), SYSDATETIME(), 120);
RAISERROR('%s done', 0, 1, @t) WITH NOWAIT;
SELECT i.name, CAST(SUM(ps.used_page_count) * 8 / 1048576.0 AS decimal(8,1)) gb
FROM sys.indexes i JOIN sys.dm_db_partition_stats ps ON ps.object_id = i.object_id AND ps.index_id = i.index_id
WHERE i.object_id = OBJECT_ID('dbo.PhotoObjAll_cci') GROUP BY i.name ORDER BY gb DESC;
GO
SET NOEXEC OFF;
GO
