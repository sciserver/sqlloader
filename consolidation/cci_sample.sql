-- PhotoObjAll rowstore (PAGE) vs clustered columnstore: SIZE estimate on a ~1% sample.
-- Run on sdss4c (sqlcmd -S localhost -E -i cci_sample.sql). Reads BestDR20, writes only TestCCI.
-- Three contiguous objID ranges (start / middle / end of the table, from checksum_plan.json
-- chunk bounds 3, 13, 23), 4 x 1,048,576 rows each = 12,582,912 rows. Same rows in every copy.
SET NOCOUNT ON;
GO
IF DB_ID('TestCCI') IS NULL
    CREATE DATABASE TestCCI
    ON (NAME = TestCCI, FILENAME = 'D:\sql_db\TestCCI.mdf', SIZE = 150GB, FILEGROWTH = 10GB)
    LOG ON (NAME = TestCCI_log, FILENAME = 'D:\sql_db\TestCCI_log.ldf', SIZE = 20GB, FILEGROWTH = 5GB);
GO
ALTER DATABASE TestCCI SET RECOVERY SIMPLE;
GO
USE TestCCI;
GO
DROP TABLE IF EXISTS dbo.s_page, dbo.s_cci, dbo.s_arch;
SELECT TOP 0 * INTO dbo.s_page FROM BestDR20.dbo.PhotoObjAll;
ALTER TABLE dbo.s_page ADD CONSTRAINT pk_s_page PRIMARY KEY CLUSTERED (objID) WITH (DATA_COMPRESSION = PAGE);
SELECT TOP 0 * INTO dbo.s_cci FROM BestDR20.dbo.PhotoObjAll;
CREATE CLUSTERED COLUMNSTORE INDEX cci_s_cci ON dbo.s_cci;
SELECT TOP 0 * INTO dbo.s_arch FROM BestDR20.dbo.PhotoObjAll;
CREATE CLUSTERED COLUMNSTORE INDEX cci_s_arch ON dbo.s_arch WITH (DATA_COMPRESSION = COLUMNSTORE_ARCHIVE);
GO
DECLARE @lo TABLE (i int, lo bigint);
INSERT @lo VALUES (1, 1237654028710117610), (2, 1237664097724269383), (3, 1237676676076799287);
DECLARE @i int = 1, @b bigint, @t datetime2;
WHILE @i <= 3
BEGIN
    SELECT @b = lo FROM @lo WHERE i = @i;
    SET @t = SYSDATETIME();
    INSERT dbo.s_page WITH (TABLOCK)
    SELECT TOP (4194304) * FROM BestDR20.dbo.PhotoObjAll WHERE objID > @b ORDER BY objID;
    -- MAXDOP 1 so rowgroups are full (1,048,576) and in objID order, as a full build would be.
    INSERT dbo.s_cci WITH (TABLOCK)
    SELECT * FROM dbo.s_page WHERE objID > @b ORDER BY objID OPTION (MAXDOP 1);  -- ranges ascend, so this is just range @i
    INSERT dbo.s_arch WITH (TABLOCK)
    SELECT * FROM dbo.s_cci WHERE objID > @b ORDER BY objID OPTION (MAXDOP 1);
    PRINT CONCAT('range ', @i, ' done in ', DATEDIFF(second, @t, SYSDATETIME()), ' s');
    SET @i += 1;
END
GO
-- sizes
SELECT t.name,
       (SELECT SUM(rows) FROM sys.partitions WHERE object_id = t.object_id AND index_id IN (0, 1)) AS rows,
       CAST(SUM(a.total_pages) * 8 / 1024.0 AS decimal(10,1)) AS MB,
       CAST(SUM(a.total_pages) * 8192.0 / (SELECT SUM(rows) FROM sys.partitions WHERE object_id = t.object_id AND index_id IN (0, 1)) AS decimal(10,1)) AS bytes_per_row
FROM sys.tables t
JOIN sys.partitions p ON p.object_id = t.object_id
JOIN sys.allocation_units a ON a.container_id = p.partition_id
WHERE t.name IN ('s_page', 's_cci', 's_arch')
GROUP BY t.name, t.object_id;
SELECT OBJECT_NAME(object_id) tbl, state_desc, COUNT(*) rowgroups, SUM(total_rows) rows,
       MIN(total_rows) min_rg, MAX(trim_reason_desc) trim_reason
FROM sys.dm_db_column_store_row_group_physical_stats
GROUP BY object_id, state_desc;
GO
