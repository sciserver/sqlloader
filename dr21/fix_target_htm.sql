-- DR21: fill dr21_target.htmid / cx / cy / cz (empty in the CSV, as in DR20).
--
-- Run AFTER dr21_target has loaded and BEFORE its NCIs and FKs are created.
--
-- htmid = fHtmEq(ra, dec): matches the values stored in minidb_dr20_v2.dr20_target exactly.
-- cx/cy/cz = unit vector (cos dec cos ra, cos dec sin ra, sin dec): matches DR20 to its
-- real precision. DR20 stored cx/cy/cz as real; DR21 keeps the source type (float).
--
-- The HTM CLR functions are not installed in minidb_dr21, so this calls the copy in
-- minidb_dr20_v2 (CLR scalar functions work across databases).
--
-- Rebuild, not UPDATE: on a PAGE-compressed table, every row growing from NULLs to
-- 32 bytes would split pages and log every row. INSERT ... WITH (TABLOCK) into an
-- empty clustered table is minimally logged under SIMPLE recovery.

USE minidb_dr21;
GO
SET NOCOUNT ON;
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
SELECT target_pk, ra, [dec], pmra, pmdec, epoch, parallax, catalogid,
       CASE WHEN ra IS NOT NULL AND [dec] IS NOT NULL
            THEN minidb_dr20_v2.dbo.fHtmEq(ra, [dec]) END,
       COS(RADIANS([dec])) * COS(RADIANS(ra)),
       COS(RADIANS([dec])) * SIN(RADIANS(ra)),
       SIN(RADIANS([dec]))
FROM dbo.dr21_target
ORDER BY target_pk;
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
