-- Side-by-side test: PhotoObjAll as COLUMNSTORE_ARCHIVE in its own filegroup (CCITEST) in BestDR20.
-- Builds dbo.PhotoObjAll_cci (same columns), loads it in the 27 objID chunks of checksum_plan.json,
-- then adds a nonclustered PK on objID and a covering index on htmID. Resumable: rerun the script;
-- finished chunks are recorded in TestCCI.dbo.cci_build_progress and skipped.
-- Nothing else in BestDR20 changes. To remove everything: see cci_drop.sql.
-- Run on sdss4c: sqlcmd -S localhost -E -i cci_build.sql -o cci_build_out.txt
SET NOCOUNT ON;
GO
USE BestDR20;
GO
-- 1. Filegroup + files on D: (instant file initialization is on; files grow as needed).
IF NOT EXISTS (SELECT 1 FROM sys.filegroups WHERE name = 'CCITEST')
BEGIN
    ALTER DATABASE BestDR20 ADD FILEGROUP CCITEST;
    ALTER DATABASE BestDR20 ADD FILE
        (NAME = CCITEST1, FILENAME = 'D:\sql_db\BestDR20_CCITEST1.ndf', SIZE = 500GB, FILEGROWTH = 25GB),
        (NAME = CCITEST2, FILENAME = 'D:\sql_db\BestDR20_CCITEST2.ndf', SIZE = 500GB, FILEGROWTH = 25GB),
        (NAME = CCITEST3, FILENAME = 'D:\sql_db\BestDR20_CCITEST3.ndf', SIZE = 500GB, FILEGROWTH = 25GB),
        (NAME = CCITEST4, FILENAME = 'D:\sql_db\BestDR20_CCITEST4.ndf', SIZE = 500GB, FILEGROWTH = 25GB)
    TO FILEGROUP CCITEST;
END
GO
-- 2. Empty table with PhotoObjAll's columns, on CCITEST, as an ARCHIVE columnstore.
IF OBJECT_ID('dbo.PhotoObjAll_cci') IS NULL
BEGIN
    SELECT TOP 0 * INTO dbo.PhotoObjAll_cci ON CCITEST FROM dbo.PhotoObjAll;
    CREATE CLUSTERED COLUMNSTORE INDEX cci_PhotoObjAll_cci ON dbo.PhotoObjAll_cci
        WITH (DATA_COMPRESSION = COLUMNSTORE_ARCHIVE) ON CCITEST;
END
GO
-- 3. Load chunk by chunk (objID order), recording progress outside BestDR20.
IF OBJECT_ID('TestCCI.dbo.cci_build_progress') IS NULL
    CREATE TABLE TestCCI.dbo.cci_build_progress (chunk int PRIMARY KEY, rows bigint, secs int, done_at datetime2);
GO
DECLARE @c TABLE (chunk int PRIMARY KEY, lo bigint NULL, hi bigint NULL);
INSERT @c VALUES
    (0, NULL, 1237649942052471658),
    (1, 1237649942052471658, 1237651752940273873),
    (2, 1237651752940273873, 1237654028710117610),
    (3, 1237654028710117610, 1237655124465811894),
    (4, 1237655124465811894, 1237656907423875605),
    (5, 1237656907423875605, 1237657874329698464),
    (6, 1237657874329698464, 1237659745848983738),
    (7, 1237659745848983738, 1237660563509870930),
    (8, 1237660563509870930, 1237661387082957107),
    (9, 1237661387082957107, 1237662236951118639),
    (10, 1237662236951118639, 1237662714754565401),
    (11, 1237662714754565401, 1237663278466203905),
    (12, 1237663278466203905, 1237664097724269383),
    (13, 1237664097724269383, 1237665356703400521),
    (14, 1237665356703400521, 1237666226436837896),
    (15, 1237666226436837896, 1237666465330234535),
    (16, 1237666465330234535, 1237667255615357130),
    (17, 1237667255615357130, 1237668314847839124),
    (18, 1237668314847839124, 1237668690120672560),
    (19, 1237668690120672560, 1237670966455435821),
    (20, 1237670966455435821, 1237672004761748822),
    (21, 1237672004761748822, 1237673756578153753),
    (22, 1237673756578153753, 1237676676076799287),
    (23, 1237676676076799287, 1237678879936546101),
    (24, 1237678879936546101, 1237680118490399011),
    (25, 1237680118490399011, 1237680530279498965),
    (26, 1237680530279498965, NULL);
DECLARE @i int, @lo bigint, @hi bigint, @t datetime2, @n bigint, @msg varchar(200);
DECLARE cur CURSOR LOCAL FAST_FORWARD FOR
    SELECT chunk, lo, hi FROM @c
    WHERE chunk NOT IN (SELECT chunk FROM TestCCI.dbo.cci_build_progress) ORDER BY chunk;
OPEN cur;
FETCH cur INTO @i, @lo, @hi;
WHILE @@FETCH_STATUS = 0
BEGIN
    SET @t = SYSDATETIME();
    BEGIN TRAN;
    INSERT dbo.PhotoObjAll_cci WITH (TABLOCK)
    SELECT * FROM dbo.PhotoObjAll
    WHERE (@lo IS NULL OR objID > @lo) AND (@hi IS NULL OR objID <= @hi)
    OPTION (MAXDOP 8);
    SET @n = @@ROWCOUNT;
    INSERT TestCCI.dbo.cci_build_progress VALUES (@i, @n, DATEDIFF(second, @t, SYSDATETIME()), SYSDATETIME());
    COMMIT;
    SET @msg = CONCAT(CONVERT(varchar(19), SYSDATETIME(), 120), ' chunk ', @i, '/26 rows=', @n, ' ', DATEDIFF(second, @t, SYSDATETIME()), ' s');
    RAISERROR(@msg, 0, 1) WITH NOWAIT;
    FETCH cur INTO @i, @lo, @hi;
END
CLOSE cur; DEALLOCATE cur;
GO
-- 4. Check the row count before indexing.
IF (SELECT COUNT_BIG(*) FROM dbo.PhotoObjAll_cci) <> (SELECT COUNT_BIG(*) FROM dbo.PhotoObjAll)
BEGIN
    RAISERROR('Row count mismatch - not building indexes', 16, 1);
    SET NOEXEC ON;
END
GO
-- 5. Nonclustered PK on objID (single-object lookups, joins from other tables).
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'pk_PhotoObjAll_cci_objID')
    ALTER TABLE dbo.PhotoObjAll_cci ADD CONSTRAINT pk_PhotoObjAll_cci_objID
        PRIMARY KEY NONCLUSTERED (objID) WITH (DATA_COMPRESSION = PAGE, MAXDOP = 8) ON CCITEST;
RAISERROR('objID PK done', 0, 1) WITH NOWAIT;
GO
-- 6. Covering index on htmID for the cone/rectangle functions (fGetNearbyObjXYZ reads
--    objID, run, camcol, field, rerun, type, mode, cx, cy, cz, htmID via PhotoPrimary).
--    Union of today's i_PhotoObjAll_htmID_run_camcol_f and i_PhotoObjAll_htmID_cx_cy_cz_typ.
--    objID is included explicitly: on a columnstore the row locator is not the key.
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'i_PhotoObjAll_cci_htmID')
    CREATE NONCLUSTERED INDEX i_PhotoObjAll_cci_htmID ON dbo.PhotoObjAll_cci (htmID)
        INCLUDE (objID, run, camcol, field, rerun, type, mode, flags, cx, cy, cz, ra, dec, u, g, r, i, z)
        WITH (DATA_COMPRESSION = PAGE, MAXDOP = 8) ON CCITEST;
RAISERROR('htmID index done', 0, 1) WITH NOWAIT;
GO
SET NOEXEC OFF;
GO
-- 7. Sizes.
SELECT i.name, i.type_desc, p.data_compression_desc,
       CAST(SUM(a.total_pages) * 8 / 1024.0 / 1024 AS decimal(9,1)) AS GB
FROM sys.indexes i
JOIN sys.partitions p ON p.object_id = i.object_id AND p.index_id = i.index_id
JOIN sys.allocation_units a ON a.container_id = p.partition_id
WHERE i.object_id = OBJECT_ID('dbo.PhotoObjAll_cci')
GROUP BY i.name, i.type_desc, p.data_compression_desc;
GO
