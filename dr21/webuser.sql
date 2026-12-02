-- DR21: webuser (existing server login): db_datareader, plus EXECUTE, SHOWPLAN and
-- VIEW DEFINITION database-wide, as webuser has in BestDR20 (minidb_dr20_v2 had only
-- db_datareader). EXECUTE lets it call scalar functions (fHtmEq, fDistanceEq, ...)
-- directly; table-valued functions only need SELECT, which db_datareader covers.
-- Re-runnable.
USE minidb_dr21;
GO
IF USER_ID('webuser') IS NULL
    CREATE USER webuser FOR LOGIN webuser;
ALTER ROLE db_datareader ADD MEMBER webuser;
GRANT EXECUTE, SHOWPLAN, VIEW DEFINITION TO webuser;
GO
