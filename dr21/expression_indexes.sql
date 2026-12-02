-- DR21: the 3 PostgreSQL expression indexes (mssql_indexes_manual_1201.sql).
-- SQL Server can't index an expression, so each gets a computed column, and the index
-- is on that column. Column names as in DR20 (dr20/archive/one_offs/add_computed_columns.sql)
-- so queries written against DR20 keep working.
--
--   allwise          w1mpro_w2mpro           numeric - numeric: precise, so the column
--                                            can be indexed WITHOUT being persisted: no
--                                            rewrite of the 50 GB table (DR20 persisted it)
--   guvcat           fuv_mag_nuv_mag         real - real: imprecise, must be PERSISTED
--   gaia_dr2_source  parallax_parallax_error float - float: imprecise, must be PERSISTED;
--                                            then rebuild the clustered index, as the
--                                            in-place update splits PAGE-compressed pages
--
-- NCIs PAGE-compressed (1M-row rule; DR20's were uncompressed). Re-runnable.

USE minidb_dr21;
GO
SET NOCOUNT ON;
SET ANSI_NULLS, ANSI_PADDING, ANSI_WARNINGS, ARITHABORT, CONCAT_NULL_YIELDS_NULL, QUOTED_IDENTIFIER ON;
SET NUMERIC_ROUNDABORT OFF;
GO

DECLARE @t0 datetime2 = SYSDATETIME();
IF COL_LENGTH('dbo.dr21_allwise', 'w1mpro_w2mpro') IS NULL
    ALTER TABLE dbo.dr21_allwise ADD w1mpro_w2mpro AS (w1mpro - w2mpro);
IF INDEXPROPERTY(OBJECT_ID('dbo.dr21_allwise'), 'dr21_allwise_w1mpro_w2mpro_idx', 'IndexID') IS NULL
    CREATE NONCLUSTERED INDEX dr21_allwise_w1mpro_w2mpro_idx ON dbo.dr21_allwise (w1mpro_w2mpro)
        WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
PRINT CONCAT('allwise: ', DATEDIFF(second, @t0, SYSDATETIME()), ' s');
GO

DECLARE @t0 datetime2 = SYSDATETIME();
IF COL_LENGTH('dbo.dr21_guvcat', 'fuv_mag_nuv_mag') IS NULL
    ALTER TABLE dbo.dr21_guvcat ADD fuv_mag_nuv_mag AS (fuv_mag - nuv_mag) PERSISTED;
IF INDEXPROPERTY(OBJECT_ID('dbo.dr21_guvcat'), 'dr21_guvcat_fuv_mag_nuv_mag_idx', 'IndexID') IS NULL
    CREATE NONCLUSTERED INDEX dr21_guvcat_fuv_mag_nuv_mag_idx ON dbo.dr21_guvcat (fuv_mag_nuv_mag)
        WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
PRINT CONCAT('guvcat: ', DATEDIFF(second, @t0, SYSDATETIME()), ' s');
GO

DECLARE @t0 datetime2 = SYSDATETIME();
IF COL_LENGTH('dbo.dr21_gaia_dr2_source', 'parallax_parallax_error') IS NULL
BEGIN
    ALTER TABLE dbo.dr21_gaia_dr2_source ADD parallax_parallax_error AS (parallax - parallax_error) PERSISTED;
    PRINT CONCAT('gaia_dr2_source column added: ', DATEDIFF(second, @t0, SYSDATETIME()), ' s');
    ALTER TABLE dbo.dr21_gaia_dr2_source REBUILD WITH (DATA_COMPRESSION = PAGE);
    PRINT CONCAT('gaia_dr2_source rebuilt: ', DATEDIFF(second, @t0, SYSDATETIME()), ' s');
END
IF INDEXPROPERTY(OBJECT_ID('dbo.dr21_gaia_dr2_source'), 'dr21_gaia_dr2_source_parallax_parallax_error_idx', 'IndexID') IS NULL
    CREATE NONCLUSTERED INDEX dr21_gaia_dr2_source_parallax_parallax_error_idx
        ON dbo.dr21_gaia_dr2_source (parallax_parallax_error)
        WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
PRINT CONCAT('gaia_dr2_source: ', DATEDIFF(second, @t0, SYSDATETIME()), ' s');
GO
