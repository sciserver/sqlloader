-- Compare spTestQueries runs per query. Decision rule: no query may get WORSE than the rowstore.
--   sqlcmd -S localhost -E -i cci_compare.sql -v a="rowstore" b="cci_archive"
-- verdict: WORSE  = b's fastest pass is slower than a's slowest pass (outside the noise)
--          better = b's slowest pass is faster than a's fastest pass
--          ~same  = ranges overlap
SET NOCOUNT ON;
WITH r AS (
    SELECT query, comment, COUNT(*) passes, MIN(elapsed_time) mn, AVG(elapsed_time) av, MAX(elapsed_time) mx,
           MAX(row_count) row_count
    FROM weblog.dbo.QueryResults WHERE comment IN ('$(a)', '$(b)') GROUP BY query, comment)
SELECT a.query, a.row_count rows_a, b.row_count rows_b,
       CAST(a.av AS decimal(10,2)) avg_s_a, CAST(b.av AS decimal(10,2)) avg_s_b,
       CAST(b.av / NULLIF(a.av, 0) AS decimal(8,2)) ratio,
       CASE WHEN a.row_count <> b.row_count THEN 'ROWS DIFFER'
            WHEN b.mn > a.mx THEN 'WORSE'
            WHEN b.mx < a.mn THEN 'better'
            ELSE '~same' END verdict
FROM r a JOIN r b ON b.query = a.query AND a.comment = '$(a)' AND b.comment = '$(b)'
ORDER BY CASE WHEN b.mn > a.mx THEN 0 ELSE 1 END, b.av / NULLIF(a.av, 0) DESC;
-- Per-statement CPU and reads (from cci_test_run.sql)
SELECT a.stmt_offset, LEFT(a.stmt, 80) stmt,
       a.worker_ms / NULLIF(a.execs, 0) cpu_ms_a, b.worker_ms / NULLIF(b.execs, 0) cpu_ms_b,
       a.logical_reads / NULLIF(a.execs, 0) reads_a, b.logical_reads / NULLIF(b.execs, 0) reads_b
FROM TestCCI.dbo.cci_test_stmt a
JOIN TestCCI.dbo.cci_test_stmt b ON b.stmt_offset = a.stmt_offset AND b.label = '$(b)'
WHERE a.label = '$(a)'
ORDER BY 1.0 * b.worker_ms / NULLIF(a.worker_ms, 0) DESC;
