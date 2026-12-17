-- Swap PhotoObjAll between the rowstore and the ARCHIVE columnstore copy (BestDR20, sdss4c).
-- Run it again to swap back. Afterwards:
--   rowstore active:     PhotoObjAll (rowstore) + PhotoObjAll_cci
--   columnstore active:  PhotoObjAll (columnstore) + PhotoObjAll_rowstore
-- Nothing references PhotoObjAll WITH SCHEMABINDING, so a rename is safe; FKs follow the object,
-- not the name (they stay on the rowstore). Needs a schema lock, so nothing else may be using
-- PhotoObjAll (checksum finished, no queries running).
SET NOCOUNT ON;
USE BestDR20;
GO
-- user requests only: background tasks such as GHOST CLEANUP also show up with database_id = BestDR20
IF EXISTS (SELECT 1 FROM sys.dm_exec_requests r JOIN sys.dm_exec_sessions s ON s.session_id = r.session_id
           WHERE r.database_id = DB_ID() AND r.session_id <> @@SPID AND s.is_user_process = 1)
BEGIN
    RAISERROR('Other requests are running in BestDR20 - not swapping.', 16, 1);
    SET NOEXEC ON;
END
GO
SET XACT_ABORT ON;
BEGIN TRAN;
IF OBJECT_ID('dbo.PhotoObjAll_cci') IS NOT NULL
BEGIN
    EXEC sp_rename 'dbo.PhotoObjAll', 'PhotoObjAll_rowstore';
    EXEC sp_rename 'dbo.PhotoObjAll_cci', 'PhotoObjAll';
    PRINT 'Active PhotoObjAll = COLUMNSTORE';
END
ELSE IF OBJECT_ID('dbo.PhotoObjAll_rowstore') IS NOT NULL
BEGIN
    EXEC sp_rename 'dbo.PhotoObjAll', 'PhotoObjAll_cci';
    EXEC sp_rename 'dbo.PhotoObjAll_rowstore', 'PhotoObjAll';
    PRINT 'Active PhotoObjAll = ROWSTORE';
END
COMMIT;
GO
-- Refresh the views over PhotoObjAll (same columns, but keep metadata exact) and drop cached plans.
DECLARE @v sysname;
DECLARE v CURSOR LOCAL FAST_FORWARD FOR
    SELECT DISTINCT OBJECT_SCHEMA_NAME(d.referencing_id) + '.' + OBJECT_NAME(d.referencing_id)
    FROM sys.sql_expression_dependencies d JOIN sys.views w ON w.object_id = d.referencing_id
    WHERE d.referenced_id = OBJECT_ID('dbo.PhotoObjAll');
OPEN v; FETCH v INTO @v;
WHILE @@FETCH_STATUS = 0 BEGIN EXEC sp_refreshview @v; FETCH v INTO @v; END
CLOSE v; DEALLOCATE v;
ALTER DATABASE SCOPED CONFIGURATION CLEAR PROCEDURE_CACHE;
SELECT i.name active_clustered_index, i.type_desc FROM sys.indexes i
WHERE i.object_id = OBJECT_ID('dbo.PhotoObjAll') AND i.index_id = 1;
GO
SET NOEXEC OFF;
GO
