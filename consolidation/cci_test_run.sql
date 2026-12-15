-- One timed spTestQueries run against whichever PhotoObjAll is active (see cci_swap.sql).
--   sqlcmd -S localhost -E -i cci_test_run.sql -v label="rowstore" n=3
-- 1. Warm-up pass (not counted): compiles plans and auto-creates statistics on the new table.
-- 2. n timed passes; spTestQueries drops clean buffers before each pass (cold cache) and records
--    per-query elapsed time in weblog.dbo.QueryResults with comment = label.
-- 3. Per-statement CPU / reads from sys.dm_exec_query_stats (before/after diff), saved in
--    TestCCI.dbo.cci_test_stmt. spTestQueries' own CPU number uses @@CPU_BUSY, which is
--    server-wide, so this is the trustworthy CPU figure.
-- Run only when sdss4c is otherwise idle.
SET NOCOUNT ON;
USE BestDR20;
GO
IF OBJECT_ID('TestCCI.dbo.cci_test_stmt') IS NULL
    CREATE TABLE TestCCI.dbo.cci_test_stmt (
        label varchar(100), stmt_offset int, stmt varchar(200),
        execs bigint, worker_ms bigint, elapsed_ms bigint, logical_reads bigint, physical_reads bigint,
        captured_at datetime2 DEFAULT SYSDATETIME());
GO
EXEC spTestQueries 1, 'warmup-$(label)';
GO
SELECT qs.statement_start_offset, qs.execution_count, qs.total_worker_time, qs.total_elapsed_time,
       qs.total_logical_reads, qs.total_physical_reads
INTO #before
FROM sys.dm_exec_query_stats qs
WHERE qs.sql_handle = (SELECT TOP 1 ps.sql_handle FROM sys.dm_exec_procedure_stats ps
                       WHERE ps.database_id = DB_ID() AND ps.object_id = OBJECT_ID('dbo.spTestQueries'));
EXEC spTestQueries $(n), '$(label)';
INSERT TestCCI.dbo.cci_test_stmt (label, stmt_offset, stmt, execs, worker_ms, elapsed_ms, logical_reads, physical_reads)
SELECT '$(label)', qs.statement_start_offset,
       LEFT(REPLACE(REPLACE(SUBSTRING(st.text, qs.statement_start_offset / 2 + 1, 400), CHAR(13), ' '), CHAR(10), ' '), 200),
       qs.execution_count - ISNULL(b.execution_count, 0),
       (qs.total_worker_time - ISNULL(b.total_worker_time, 0)) / 1000,
       (qs.total_elapsed_time - ISNULL(b.total_elapsed_time, 0)) / 1000,
       qs.total_logical_reads - ISNULL(b.total_logical_reads, 0),
       qs.total_physical_reads - ISNULL(b.total_physical_reads, 0)
FROM sys.dm_exec_query_stats qs
CROSS APPLY sys.dm_exec_sql_text(qs.sql_handle) st
LEFT JOIN #before b ON b.statement_start_offset = qs.statement_start_offset
WHERE qs.sql_handle = (SELECT TOP 1 ps.sql_handle FROM sys.dm_exec_procedure_stats ps
                       WHERE ps.database_id = DB_ID() AND ps.object_id = OBJECT_ID('dbo.spTestQueries'))
  AND qs.execution_count - ISNULL(b.execution_count, 0) > 0;
PRINT 'done: $(label)';
GO
