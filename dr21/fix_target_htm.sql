-- DR21: fill dr21_target.htmid / cx / cy / cz (empty in the CSV, as in DR20).
--
-- Run AFTER dr21_target has loaded and BEFORE its NCIs and FKs are created.
--
-- PREREQUISITE: the Spherical/HTM CLR library deployed in minidb_dr21:
--     C:\sqlLoader\htm\deploy.bat localhost minidb_dr21
--
-- htmid    = dbo.fHtmEq(ra, dec): matches minidb_dr20_v2.dr20_target exactly.
-- cx/cy/cz = dbo.fHtmEqToXyz(ra, dec). The library is used, not the inline
-- cos/sin formula: on 1M DR20 rows that formula differed from the library in the
-- last bit (<= 2.2e-16) for ~7% of rows. ~1.3 s per 1M rows.
-- DR20 stored cx/cy/cz as real; DR21 keeps the source type (float).
--
-- Rebuild, not UPDATE: on a PAGE-compressed table, every row growing from NULLs to
-- 32 bytes would split pages and log every row. INSERT ... WITH (TABLOCK) into an
-- empty clustered table is minimally logged under SIMPLE recovery.

USE minidb_dr21;
GO
SET NOCOUNT ON;
IF OBJECT_ID('dbo.fHtmEq') IS NULL OR OBJECT_ID('dbo.fHtmEqToXyz') IS NULL
    RAISERROR('HTM library not deployed in minidb_dr21 (run htm\deploy.bat first)', 20, 1) WITH LOG;
GO

DROP TABLE IF EXISTS dbo.dr21_target_htm;
CREATE TABLE dbo.dr21_target_htm (
    target_pk bigint NOT NULL,
    ra float,
    [dec] float,
    pmra real,
    pmdec real,
    epoch real,
    parallax real,
    catalogid bigint,
    htmid bigint,
    cx float,
    cy float,
    cz float
);
ALTER TABLE dbo.dr21_target_htm
    ADD CONSTRAINT dr21_target_htm_pkey PRIMARY KEY CLUSTERED (target_pk)
    WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO

DECLARE @t0 datetime2 = SYSDATETIME();
INSERT INTO dbo.dr21_target_htm WITH (TABLOCK)
       (target_pk, ra, [dec], pmra, pmdec, epoch, parallax, catalogid, htmid, cx, cy, cz)
SELECT t.target_pk, t.ra, t.[dec], t.pmra, t.pmdec, t.epoch, t.parallax, t.catalogid,
       CASE WHEN p.ok = 1 THEN dbo.fHtmEq(t.ra, t.[dec]) END,
       CASE WHEN p.ok = 1 THEN v.x END,
       CASE WHEN p.ok = 1 THEN v.y END,
       CASE WHEN p.ok = 1 THEN v.z END
FROM dbo.dr21_target t
CROSS APPLY (SELECT CASE WHEN t.ra IS NOT NULL AND t.[dec] IS NOT NULL THEN 1 ELSE 0 END) p(ok)
CROSS APPLY dbo.fHtmEqToXyz(ISNULL(t.ra, 0), ISNULL(t.[dec], 0)) v   -- never pass NULL to the CLR
ORDER BY t.target_pk;
PRINT CONCAT('inserted ', @@ROWCOUNT, ' rows in ', DATEDIFF(second, @t0, SYSDATETIME()), ' s');
GO

-- Check before swapping: same row count, and htmid filled wherever ra/dec are.
SELECT (SELECT COUNT_BIG(*) FROM dbo.dr21_target)                         AS old_rows,
       COUNT_BIG(*)                                                          AS new_rows,
       SUM(CASE WHEN ra IS NOT NULL AND [dec] IS NOT NULL THEN 1 ELSE 0 END) AS with_radec,
       COUNT_BIG(htmid)                                                      AS with_htmid
FROM dbo.dr21_target_htm;
GO

-- Swap: run by hand once the counts above agree (old_rows = new_rows, with_radec = with_htmid).
/*
BEGIN TRAN;
DROP TABLE dbo.dr21_target;
EXEC sp_rename 'dbo.dr21_target_htm', 'dr21_target';
EXEC sp_rename 'dbo.dr21_target.dr21_target_htm_pkey', 'dr21_target_pkey', 'INDEX';
COMMIT;
*/
