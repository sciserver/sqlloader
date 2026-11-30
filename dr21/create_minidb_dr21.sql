-- =====================================================================================
-- Create minidb_dr21 on D:\sql_db
-- =====================================================================================
-- Same layout as minidb_dr20_v2 (dr20/create_production_db.sql): tiny PRIMARY, all
-- user data in a 4-file MINIDB filegroup (default), SIMPLE recovery.
--
-- Sizing: minidb_dr20_v2 used 1,360 GB (data + PAGE + 992 NCIs) for 790 GB of CSV,
-- i.e. ~1.72x. DR21 CSVs are ~970 GB when complete -> ~1,670 GB. Pre-size to 1,680 GB
-- (DR20 pre-sized 1,120 GB and had to autogrow). This is a write-once database, so a
-- full filegroup at the end is the goal. Instant file initialization is ON, so the
-- data files are created without zero-filling. The log is always zero-filled.
--
-- Differs from DR20: DR20 loaded CSVs into heaps on E: (minidb_dr20), then
-- INSERT..SELECT into D: (minidb_dr20_v2). DR21 loads once, CSV -> clustered tables:
--   1. tables      sqlcmd -S localhost -d minidb_dr21 -E -i mssql_tables_MMDD.sql
--   2. PKs         (clustered + PAGE on >= 1M-row tables)   mssql_pk_MMDD.sql
--   3. BULK INSERT (CSV -> clustered tables)
--   4. NCIs        mssql_indexes_MMDD.sql
--   5. FKs         mssql_fk_MMDD.sql
-- No DROP here: fails if minidb_dr21 already exists.
-- =====================================================================================

USE master;
GO

CREATE DATABASE minidb_dr21
ON PRIMARY
(
    NAME = N'minidb_dr21_primary',
    FILENAME = N'D:\sql_db\minidb_dr21_primary.mdf',
    SIZE = 100MB, MAXSIZE = UNLIMITED, FILEGROWTH = 10MB
),
FILEGROUP [MINIDB]
(
    NAME = N'minidb_dr21_data_1',
    FILENAME = N'D:\sql_db\minidb_dr21_data_1.ndf',
    SIZE = 430080MB, MAXSIZE = UNLIMITED, FILEGROWTH = 10240MB   -- 420 GB, grow 10 GB
),
(
    NAME = N'minidb_dr21_data_2',
    FILENAME = N'D:\sql_db\minidb_dr21_data_2.ndf',
    SIZE = 430080MB, MAXSIZE = UNLIMITED, FILEGROWTH = 10240MB
),
(
    NAME = N'minidb_dr21_data_3',
    FILENAME = N'D:\sql_db\minidb_dr21_data_3.ndf',
    SIZE = 430080MB, MAXSIZE = UNLIMITED, FILEGROWTH = 10240MB
),
(
    NAME = N'minidb_dr21_data_4',
    FILENAME = N'D:\sql_db\minidb_dr21_data_4.ndf',
    SIZE = 430080MB, MAXSIZE = UNLIMITED, FILEGROWTH = 10240MB
)
LOG ON
(
    NAME = N'minidb_dr21_log',
    FILENAME = N'D:\sql_db\minidb_dr21_log.ldf',
    SIZE = 8192MB, MAXSIZE = UNLIMITED, FILEGROWTH = 8192MB      -- start small, see below
);
-- LOG SIZE: the 2026-11-30 run used SIZE = 160 GB and took 34 minutes. Instant file
-- initialization does not cover the log, so all 160 GB was zero-filled at ~100 MB/s
-- (2 MB writes, one at a time, 21 ms each, on D:). CREATE DATABASE held a lock in master
-- that whole time, blocking system tasks and the monitoring collector. Start at 8 GB
-- and let the load grow it 8 GB at a time.
GO

ALTER DATABASE minidb_dr21 MODIFY FILEGROUP [MINIDB] DEFAULT;
GO

ALTER DATABASE minidb_dr21 SET RECOVERY SIMPLE;
ALTER DATABASE minidb_dr21 SET AUTO_UPDATE_STATISTICS ON;
ALTER DATABASE minidb_dr21 SET AUTO_CREATE_STATISTICS ON;
ALTER DATABASE minidb_dr21 SET PAGE_VERIFY CHECKSUM;
ALTER DATABASE minidb_dr21 SET TARGET_RECOVERY_TIME = 60 SECONDS;
GO

-- Verify
USE minidb_dr21;
GO
SELECT fg = ISNULL(fg.name, '(log)'), fg.is_default, df.name, df.physical_name,
       size_gb = df.size / 131072.0, growth_mb = df.growth / 128
FROM sys.database_files df
LEFT JOIN sys.filegroups fg ON fg.data_space_id = df.data_space_id
ORDER BY df.file_id;
GO
