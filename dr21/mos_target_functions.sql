-- DR21: mos_target view, the htmid index it needs, and the 4 cone-search functions
-- (fGetNearby/NearestMosTarget Eq/XYZ), as in minidb_dr20_v2 (created there 2026-02-11).
-- The functions query mos_target; the view maps it to this release's dr21_target, so the
-- function text is unchanged from DR20 (copied from minidb_dr20_v2.sys.sql_modules).
--
-- Run AFTER fix_target_htm.sql (htmid/cx/cy/cz filled) and after the HTM library is
-- deployed (fHtmCoverCircleXyz). Re-runnable.

USE minidb_dr21;
GO

-- htmid is not indexed in the PostgreSQL schema; DR20 added this by hand
-- (dr20/archive/one_offs/create_indexes.sql). INCLUDE (cx, cy, cz) so the distance test
-- needs no lookup; the other returned columns are looked up only for matching rows.
-- PAGE: 1M-row rule (DR20's was uncompressed, 6.2 GB).
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'dr21_target_htmid_idx' AND object_id = OBJECT_ID('dbo.dr21_target'))
    CREATE NONCLUSTERED INDEX dr21_target_htmid_idx ON dbo.dr21_target (htmid)
        INCLUDE (cx, cy, cz)
        WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO

CREATE OR ALTER VIEW dbo.mos_target
AS SELECT * FROM dbo.dr21_target;
GO

CREATE OR ALTER FUNCTION [dbo].[fGetNearbyMosTargetXYZ] (@nx float, @ny float, @nz float, @r float)
-------------------------------------------------------------
--/H Returns table of mos_target objects within @r arcmins of an xyz point (@nx,@ny, @nz).
-------------------------------------------------------------
--/T There is no limit on the number of objects returned.
--/T <p>returned table:  
--/T <li> target_pk biginit NOT NULL, -- primary object identifier
--/T <li> catalogid bigint NULL,      -- id in mos_catalog   
--/T <li> ra NULL,                    -- position RA
--/T <li> dec NULL,                   -- position declination
--/T <li> epoch real NULL,            -- 
--/T <li> parallax NULL,              -- 
--/T <li> htmID bigint,               -- Hierarchical Trangular Mesh id of this object
--/T <li> distance float              -- distance in arc minutes to this object from the ra,dec.
--/T <br> Sample call to find mos_target objects within 5 arcminutes of xyz -0.904,-0.287,0.316
--/T <br><samp>
--/T <br>select *
--/T <br> from  dbo.fGetNearbyMosTargetXYZ(-0.904,-0.287,0.316,5)  
--/T </samp>  
--/T <br>see also fGetNearbyMosTargetEq, fGetNearestMosTargetEq, fGetNearestMosTargetXyz
-------------------------------------------------------------
  RETURNS @proxtab TABLE (
    target_pk bigint NOT NULL,
    catalogid bigint NULL,
    ra float NULL,
    [dec] float NULL,
    epoch real NULL,
    parallax real NULL,
    htmID bigint,
    distance float		-- distance in arc minutes
  ) AS 
BEGIN
	DECLARE @htmTemp TABLE (
		HtmIdStart bigint,
		HtmIdEnd bigint
	);
	INSERT @htmTemp SELECT * FROM dbo.fHtmCoverCircleXyz(@nx,@ny,@nz,@r)
	DECLARE @lim float;
	SET @lim = POWER(2*SIN(RADIANS(@r/120)),2);
	INSERT @proxtab	SELECT 
	    target_pk, 
	    catalogid,
	    ra,
	    [dec],
	    epoch,
		parallax,
	    htmID,
 	    2*DEGREES(ASIN(sqrt(power(@nx-cx,2)+power(@ny-cy,2)+power(@nz-cz,2))/2))*60 
	    FROM @htmTemp H  inner loop join mos_target P
	             ON  (P.HtmID BETWEEN H.HtmIDstart AND H.HtmIDend )
	   AND power(@nx-cx,2)+power(@ny-cy,2)+power(@nz-cz,2) < @lim
	ORDER BY power(@nx-cx,2)+power(@ny-cy,2)+power(@nz-cz,2)  ASC
  RETURN
  END
GO

--
CREATE OR ALTER FUNCTION [dbo].[fGetNearbyMosTargetEq] (@ra float, @dec float, @r float)
-------------------------------------------------------------
--/H Returns table of mos_target objects within @r arcmins of an equatorial point (@ra, @dec).
-------------------------------------------------------------
--/T There is no limit on the number of objects returned.
--/T <p>returned table:  
--/T <li> target_pk biginit NOT NULL, -- primary object identifier
--/T <li> catalogid bigint NULL,      -- id in mos_catalog   
--/T <li> ra NULL,                    -- position RA
--/T <li> dec NULL,                   -- position declination
--/T <li> epoch real NULL,            -- 
--/T <li> parallax NULL,              -- 
--/T <li> htmID bigint,               -- Hierarchical Trangular Mesh id of this object
--/T <li> distance float              -- distance in arc minutes to this object from the ra,dec.
--/T <br> Sample call to find mos_target objects within 0.5 arcminutes of ra,dec 180.0, -0.5
--/T <br><samp>
--/T <br>select *
--/T <br> from  dbo.fGetNearbyMosTargetEq(180.0, -0.5, 0,5)  
--/T </samp>  
--/T <br>see also fGetNearbyMosTargetXyz, fGetNearestMosTargetEq, fGetNearestMosTargetXYZ
-------------------------------------------------------------
  RETURNS @proxtab TABLE (
    target_pk bigint NOT NULL,
	catalogid bigint NULL,
    ra float NULL,
	[dec] float NULL,
    epoch real NULL,
    parallax real NULL,
    htmID bigint,
    distance float		-- distance in arc minutes
  ) AS BEGIN
	DECLARE @d2r float, @nx float,@ny float,@nz float 
	set @d2r = PI()/180.0
	if (@r<0) RETURN
	set @nx  = COS(@dec*@d2r)*COS(@ra*@d2r)
	set @ny  = COS(@dec*@d2r)*SIN(@ra*@d2r)
	set @nz  = SIN(@dec*@d2r)
	INSERT @proxtab	
	SELECT * FROM dbo.fGetNearbyMosTargetXYZ(@nx,@ny,@nz,@r) 
  RETURN
  END
GO

--
CREATE OR ALTER FUNCTION [dbo].[fGetNearestMosTargetEq] (@ra float, @dec float, @r float)
-------------------------------------------------------------
--/H Returns inormation for  the nearest mos_target object
--H/ within @r arcmins of an equatorial point (@ra, @dec).
-------------------------------------------------------------
--/T There is no limit on the number of objects returned.
--/T <p>returned table:  
--/T <li> target_pk biginit NOT NULL, -- primary object identifier
--/T <li> catalogid bigint NULL,      -- id in mos_catalog   
--/T <li> ra NULL,                    -- position RA
--/T <li> dec NULL,                   -- position declination
--/T <li> epoch real NULL,            -- 
--/T <li> parallax NULL,              -- 
--/T <li> htmID bigint,               -- Hierarchical Trangular Mesh id of this object
--/T <li> distance float              -- distance in arc minutes to this object from the ra,dec.
--/T <br> Sample call to find the nearest mos_target object within 0.5 arcminutes of ra,dec 180.0, -0.5
--/T <br><samp>
--/T <br>select *
--/T <br> from  dbo.fGetNearestMosTargetEq(180.0, -0.5, 0,5)  
--/T </samp>  
--/T <br>see also fGetNearbyMosTargetEq, fGetNearbyMosTargetXYZ, fGetNearestMosTargetXYZ
-------------------------------------------------------------
  RETURNS @proxtab TABLE (
    target_pk bigint NOT NULL,
	catalogid bigint NULL,
    ra float NULL,
	[dec] float NULL,
    epoch real NULL,
    parallax real NULL,
    htmID bigint,
    distance float		-- distance in arc minutes
  ) AS BEGIN
	INSERT @proxtab	
	    SELECT TOP 1 *
	    FROM dbo.fGetNearbyMosTargetEq(@ra, @dec, @r)
	    ORDER BY distance ASC
  RETURN
  END
GO

--
CREATE OR ALTER FUNCTION [dbo].[fGetNearestMosTargetXYZ] (@nx float, @ny float, @nz float, @r float)
-------------------------------------------------------------
--/H Returns inormation for  the nearest mos_target object
--H/ within @r arcmins of an xyz point (@nx,@ny,@nz).
-------------------------------------------------------------
--/T There is no limit on the number of objects returned.
--/T <p>returned table:  
--/T <li> target_pk biginit NOT NULL, -- primary object identifier
--/T <li> catalogid bigint NULL,      -- id in mos_catalog   
--/T <li> ra NULL,                    -- position RA
--/T <li> dec NULL,                   -- position declination
--/T <li> epoch real NULL,            -- 
--/T <li> parallax NULL,              -- 
--/T <li> htmID bigint,               -- Hierarchical Trangular Mesh id of this object
--/T <li> distance float              -- distance in arc minutes to this object from the ra,dec.
--/T <br> Sample call to find the nearest mos_target object within 5 arcminutes of xyz -0.904,-0.287,0.316
--/T <br><samp>
--/T <br>select *
--/T <br> from  dbo.fGetNearestMosTargetXYZ(-0.904,-0.287,0.316, 5)  
--/T </samp>  
--/T <br>see also fGetNearbyMosTargetEq, fGetNearbyMosTargetXYZ, fGetNearestMosTargetEq
-------------------------------------------------------------
  RETURNS @proxtab TABLE (
    target_pk bigint NOT NULL,
	catalogid bigint NULL,
    ra float NULL,
	[dec] float NULL,
    epoch real NULL,
    parallax real NULL,
    htmID bigint,
    distance float		-- distance in arc minutes
  ) AS BEGIN
	INSERT @proxtab	
	    SELECT TOP 1 *
	    FROM dbo.fGetNearbyMosTargetXyz(@nx, @ny, @nz, @r)
	    ORDER BY distance ASC
  RETURN
  END
GO
