-- Step 2 of the CCI size sample: the INSERT left delta stores and memory-trimmed rowgroups.
-- Rebuild each columnstore at MAXDOP 1 so the single thread gets the whole memory grant
-- (default workload group = 25% of max server memory), then measure.
SET NOCOUNT ON;
USE TestCCI;
GO
DECLARE @t datetime2 = SYSDATETIME();
ALTER INDEX cci_s_cci ON dbo.s_cci REBUILD WITH (MAXDOP = 1);
PRINT CONCAT('s_cci rebuild ', DATEDIFF(second, @t, SYSDATETIME()), ' s');
SET @t = SYSDATETIME();
ALTER INDEX cci_s_arch ON dbo.s_arch REBUILD WITH (MAXDOP = 1, DATA_COMPRESSION = COLUMNSTORE_ARCHIVE);
PRINT CONCAT('s_arch rebuild ', DATEDIFF(second, @t, SYSDATETIME()), ' s');
GO
SELECT t.name,
       (SELECT SUM(rows) FROM sys.partitions WHERE object_id = t.object_id AND index_id IN (0, 1)) AS rows,
       CAST(SUM(a.total_pages) * 8 / 1024.0 AS decimal(10,1)) AS MB,
       CAST(SUM(a.total_pages) * 8192.0 / (SELECT SUM(rows) FROM sys.partitions WHERE object_id = t.object_id AND index_id IN (0, 1)) AS decimal(10,1)) AS bytes_per_row
FROM sys.tables t
JOIN sys.partitions p ON p.object_id = t.object_id
JOIN sys.allocation_units a ON a.container_id = p.partition_id
WHERE t.name IN ('s_page', 's_cci', 's_arch')
GROUP BY t.name, t.object_id;
SELECT OBJECT_NAME(object_id) tbl, state_desc, trim_reason_desc, COUNT(*) rowgroups, SUM(total_rows) rows,
       MIN(total_rows) min_rg, MAX(total_rows) max_rg,
       CAST(SUM(size_in_bytes) / 1048576.0 AS decimal(10,1)) MB
FROM sys.dm_db_column_store_row_group_physical_stats
GROUP BY object_id, state_desc, trim_reason_desc;
GO
