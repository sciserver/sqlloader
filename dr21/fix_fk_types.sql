-- DR21: make FK column types match so the 11 FKs that failed with Msg 1778 / 1753 can be
-- created. PostgreSQL allows an FK between int and smallint, char and varchar, or
-- varchar(20) and varchar(255); SQL Server requires the exact same type and length.
--
-- Rule: always WIDEN the narrower side, never shrink (no risk of truncating data,
-- and a later release with longer values still fits). char -> varchar, not the
-- other way round.
--
--   child (narrower) widened                         parent (narrower) widened
--   opsdb_*  smallint -> int (5 columns)             sdss_dr16_specobj plate, fiberid smallint -> int
--   carton.target_selection_plan varchar(20) -> 50   mangatarget.mangaid, mastar_goodstars.mangaid,
--                                                    marvels_dr11_star.starname -> varchar(255)
--                                                    catwise2020.source_id char(25) -> varchar(25)
--
-- Run AFTER the indexes, BEFORE (re)running mssql_fk_1201.sql. Afterwards:
--   python run_ddl.py mssql_indexes_1201.sql --database minidb_dr21 --tables dr21_sdss_dr16_specobj,dr21_catwise2020
--   python run_ddl.py mssql_fk_1201.sql      --database minidb_dr21 --parallel 1
-- (run_ddl skips everything that already exists, so only the dropped indexes and the
-- missing FKs are created.)

USE minidb_dr21;
GO
SET NOCOUNT ON;
GO

-- 1. Child columns with no index on them: plain ALTER COLUMN (small tables).
ALTER TABLE dbo.dr21_opsdb_lco_design_to_status ALTER COLUMN completion_status_pk int NULL;
ALTER TABLE dbo.dr21_opsdb_apo_exposure         ALTER COLUMN exposure_flavor_pk   int NULL;
ALTER TABLE dbo.dr21_opsdb_lco_exposure         ALTER COLUMN exposure_flavor_pk   int NULL;
ALTER TABLE dbo.dr21_opsdb_lco_camera_frame     ALTER COLUMN camera_pk            int NULL;
ALTER TABLE dbo.dr21_opsdb_apo_camera_frame     ALTER COLUMN camera_pk            int NULL;
ALTER TABLE dbo.dr21_carton                     ALTER COLUMN target_selection_plan varchar(50) NULL;
GO

-- 2. Parent PK columns varchar(n) -> varchar(255). A PK column can't be altered, even to
--    widen a varchar, so drop and re-add the PK (tables < 50K rows; no FK references them yet).
ALTER TABLE dbo.dr21_mangatarget DROP CONSTRAINT dr21_mangatarget_pkey;
ALTER TABLE dbo.dr21_mangatarget ALTER COLUMN mangaid varchar(255) NOT NULL;
ALTER TABLE dbo.dr21_mangatarget ADD CONSTRAINT dr21_mangatarget_pkey PRIMARY KEY CLUSTERED (mangaid) ON [MINIDB];

ALTER TABLE dbo.dr21_mastar_goodstars DROP CONSTRAINT dr21_mastar_goodstars_pkey;
ALTER TABLE dbo.dr21_mastar_goodstars ALTER COLUMN mangaid varchar(255) NOT NULL;
ALTER TABLE dbo.dr21_mastar_goodstars ADD CONSTRAINT dr21_mastar_goodstars_pkey PRIMARY KEY CLUSTERED (mangaid) ON [MINIDB];

ALTER TABLE dbo.dr21_marvels_dr11_star DROP CONSTRAINT dr21_marvels_dr11_star_pkey;
ALTER TABLE dbo.dr21_marvels_dr11_star ALTER COLUMN starname varchar(255) NOT NULL;
ALTER TABLE dbo.dr21_marvels_dr11_star ADD CONSTRAINT dr21_marvels_dr11_star_pkey PRIMARY KEY CLUSTERED (starname) ON [MINIDB];
GO

-- 3. sdss_dr16_specobj.plate / fiberid smallint -> int (5.3M rows). The 4 NCIs on these
--    columns block ALTER COLUMN: drop them here, run_ddl.py recreates them afterwards.
DROP INDEX IF EXISTS dr21_sdss_dr16_specobj_plate_idx              ON dbo.dr21_sdss_dr16_specobj;
DROP INDEX IF EXISTS dr21_sdss_dr16_specobj_fiberid_idx            ON dbo.dr21_sdss_dr16_specobj;
DROP INDEX IF EXISTS dr21_sdss_dr16_specobj_mjd_plate_fiberid_idx  ON dbo.dr21_sdss_dr16_specobj;
DROP INDEX IF EXISTS dr21_sdss_dr16_specobj_plate_fiberid_mjd_idx  ON dbo.dr21_sdss_dr16_specobj;
ALTER TABLE dbo.dr21_sdss_dr16_specobj ALTER COLUMN plate   int NULL;
ALTER TABLE dbo.dr21_sdss_dr16_specobj ALTER COLUMN fiberid int NULL;
GO

-- 4. catwise2020.source_id char(25) -> varchar(25) (70.6M rows). Rebuild, as for
--    dr21_target: empty copy (ALTERs are instant on an empty table), then a minimally
--    logged INSERT ... WITH (TABLOCK). source_id is RTRIMmed: char(25) pads the
--    18-character ids with 7 spaces, and a plain type change would keep them.
DROP TABLE IF EXISTS dbo.dr21_catwise2020_new;
SELECT TOP 0 * INTO dbo.dr21_catwise2020_new ON [MINIDB] FROM dbo.dr21_catwise2020;
ALTER TABLE dbo.dr21_catwise2020_new ALTER COLUMN source_id varchar(25) NOT NULL;
ALTER TABLE dbo.dr21_catwise2020_new
    ADD CONSTRAINT dr21_catwise2020_new_pkey PRIMARY KEY CLUSTERED (source_id)
    WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO

DECLARE @cols nvarchar(max), @sel nvarchar(max), @sql nvarchar(max), @t0 datetime2 = SYSDATETIME();
SELECT @cols = STRING_AGG(CAST(QUOTENAME(name) AS nvarchar(max)), ', ') WITHIN GROUP (ORDER BY column_id),
       @sel  = STRING_AGG(CAST(CASE WHEN name = 'source_id' THEN 'RTRIM([source_id])' ELSE QUOTENAME(name) END
                               AS nvarchar(max)), ', ') WITHIN GROUP (ORDER BY column_id)
FROM sys.columns WHERE object_id = OBJECT_ID('dbo.dr21_catwise2020');
SET @sql = N'INSERT INTO dbo.dr21_catwise2020_new WITH (TABLOCK) (' + @cols + N') SELECT ' + @sel
         + N' FROM dbo.dr21_catwise2020 ORDER BY source_id;';
EXEC (@sql);
PRINT CONCAT('catwise2020: inserted ', @@ROWCOUNT, ' rows in ', DATEDIFF(second, @t0, SYSDATETIME()), ' s');
GO

-- Check: same rows, no padding left. Then swap (no FK references catwise2020 yet).
DECLARE @old bigint = (SELECT COUNT_BIG(*) FROM dbo.dr21_catwise2020),
        @new bigint = (SELECT COUNT_BIG(*) FROM dbo.dr21_catwise2020_new),
        @pad bigint = (SELECT COUNT_BIG(*) FROM dbo.dr21_catwise2020_new WHERE DATALENGTH(source_id) <> LEN(source_id));
PRINT CONCAT('catwise2020 old_rows=', @old, ' new_rows=', @new, ' padded=', @pad);
IF @old <> @new OR @pad <> 0
    RAISERROR('catwise2020 check failed: not swapping', 16, 1);
ELSE
BEGIN
    BEGIN TRAN;
    DROP TABLE dbo.dr21_catwise2020;
    EXEC sp_rename 'dbo.dr21_catwise2020_new', 'dr21_catwise2020';
    EXEC sp_rename 'dbo.dr21_catwise2020.dr21_catwise2020_new_pkey', 'dr21_catwise2020_pkey', 'INDEX';
    COMMIT;
    PRINT 'catwise2020 swapped';
END
GO
