-- Expression indexes from the PostgreSQL DDL. SQL Server cannot index an
-- expression: add a PERSISTED computed column and index that, e.g.
--   ALTER TABLE t ADD w1_w2 AS (w1mpro - w2mpro) PERSISTED;
--   CREATE NONCLUSTERED INDEX t_w1_w2_idx ON t (w1_w2);

-- CREATE INDEX dr21_allwise_expr_idx ON dbo.dr21_allwise (((w1mpro - w2mpro)));

-- CREATE INDEX dr21_gaia_dr2_source_expr_idx ON dbo.dr21_gaia_dr2_source (((parallax - parallax_error)));

-- CREATE INDEX dr21_guvcat_expr_idx ON dbo.dr21_guvcat (((fuv_mag - nuv_mag)));
