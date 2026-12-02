

CREATE NONCLUSTERED INDEX dr21_allstar_dr17_synspec_rev1_apogee_id_idx ON dbo.dr21_allstar_dr17_synspec_rev1  (apogee_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_allstar_dr17_synspec_rev1_aspcap_id_idx ON dbo.dr21_allstar_dr17_synspec_rev1  (aspcap_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_allwise_designation_idx ON dbo.dr21_allwise  (designation)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_allwise_ph_qual_idx ON dbo.dr21_allwise  (ph_qual)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_allwise_w1mpro_idx ON dbo.dr21_allwise  (w1mpro)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_allwise_w1sigmpro_idx ON dbo.dr21_allwise  (w1sigmpro)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_allwise_w2mpro_idx ON dbo.dr21_allwise  (w2mpro)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_allwise_w2sigmpro_idx ON dbo.dr21_allwise  (w2sigmpro)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_allwise_w3mpro_idx ON dbo.dr21_allwise  (w3mpro)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_allwise_w3sigmpro_idx ON dbo.dr21_allwise  (w3sigmpro)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_assignment_carton_to_target_pk_idx ON dbo.dr21_assignment  (carton_to_target_pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_assignment_design_id_idx ON dbo.dr21_assignment  (design_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_assignment_hole_pk_idx ON dbo.dr21_assignment  (hole_pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_assignment_instrument_pk_idx ON dbo.dr21_assignment  (instrument_pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bailer_jones_edr3_flag_idx ON dbo.dr21_bailer_jones_edr3  (flag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bailer_jones_edr3_r_hi_geo_idx ON dbo.dr21_bailer_jones_edr3  (r_hi_geo)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bailer_jones_edr3_r_hi_photogeo_idx ON dbo.dr21_bailer_jones_edr3  (r_hi_photogeo)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bailer_jones_edr3_r_lo_geo_idx ON dbo.dr21_bailer_jones_edr3  (r_lo_geo)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bailer_jones_edr3_r_lo_photogeo_idx ON dbo.dr21_bailer_jones_edr3  (r_lo_photogeo)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bailer_jones_edr3_r_med_geo_idx ON dbo.dr21_bailer_jones_edr3  (r_med_geo)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bailer_jones_edr3_r_med_photogeo_idx ON dbo.dr21_bailer_jones_edr3  (r_med_photogeo)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_best_brightest_gmag_idx ON dbo.dr21_best_brightest  (gmag) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_best_brightest_version_idx ON dbo.dr21_best_brightest  (version) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_csc_mag_g_idx ON dbo.dr21_bhm_csc  (mag_g) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_csc_mag_h_idx ON dbo.dr21_bhm_csc  (mag_h) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_csc_mag_i_idx ON dbo.dr21_bhm_csc  (mag_i) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_csc_mag_r_idx ON dbo.dr21_bhm_csc  (mag_r) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_csc_mag_z_idx ON dbo.dr21_bhm_csc  (mag_z) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_csc_v2_cxoid_idx ON dbo.dr21_bhm_csc_v2  (cxoid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_csc_v2_designation2m_idx ON dbo.dr21_bhm_csc_v2  (designation2m) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_csc_v2_hmag_idx ON dbo.dr21_bhm_csc_v2  (hmag) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_csc_v2_idg2_idx ON dbo.dr21_bhm_csc_v2  (idg2) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_csc_v2_idps_idx ON dbo.dr21_bhm_csc_v2  (idps) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_csc_v2_ocat_idx ON dbo.dr21_bhm_csc_v2  (ocat) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_csc_v2_oid_idx ON dbo.dr21_bhm_csc_v2  (oid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_csc_v2_omag_idx ON dbo.dr21_bhm_csc_v2  (omag) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_csc_v3_best_mag_idx ON dbo.dr21_bhm_csc_v3  (best_mag) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_csc_v3_best_oir_cat_idx ON dbo.dr21_bhm_csc_v3  (best_oir_cat) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_csc_v3_csc21p_id_idx ON dbo.dr21_bhm_csc_v3  (csc21p_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_csc_v3_gaia_dr3_srcid_idx ON dbo.dr21_bhm_csc_v3  (gaia_dr3_srcid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_csc_v3_ls_dr10_lsid_idx ON dbo.dr21_bhm_csc_v3  (ls_dr10_lsid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_csc_v3_ps21p_ippobjid_idx ON dbo.dr21_bhm_csc_v3  (ps21p_ippobjid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_csc_v3_ps21p_objid_idx ON dbo.dr21_bhm_csc_v3  (ps21p_objid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_csc_v3_tmass_designation_idx ON dbo.dr21_bhm_csc_v3  (tmass_designation) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_tweaks_catalogid_idx ON dbo.dr21_bhm_rm_tweaks  (catalogid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_tweaks_date_set_idx ON dbo.dr21_bhm_rm_tweaks  (date_set) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_tweaks_fiberid_idx ON dbo.dr21_bhm_rm_tweaks  (fiberid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_tweaks_firstcarton_idx ON dbo.dr21_bhm_rm_tweaks  (firstcarton) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_tweaks_gaia_g_idx ON dbo.dr21_bhm_rm_tweaks  (gaia_g) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_tweaks_in_plate_idx ON dbo.dr21_bhm_rm_tweaks  (in_plate) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_tweaks_mjd_idx ON dbo.dr21_bhm_rm_tweaks  (mjd) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_tweaks_plate_idx ON dbo.dr21_bhm_rm_tweaks  (plate) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_tweaks_rm_field_name_idx ON dbo.dr21_bhm_rm_tweaks  (rm_field_name) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_tweaks_rm_suitability_idx ON dbo.dr21_bhm_rm_tweaks  (rm_suitability) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v0_2_coadd_object_id_idx ON dbo.dr21_bhm_rm_v0_2  (coadd_object_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v0_2_id_nsc_idx ON dbo.dr21_bhm_rm_v0_2  (id_nsc) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v0_2_objid_ps1_idx ON dbo.dr21_bhm_rm_v0_2  (objid_ps1) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v0_2_objid_sdss_idx ON dbo.dr21_bhm_rm_v0_2  (objid_sdss) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v0_2_objid_unwise_idx ON dbo.dr21_bhm_rm_v0_2  (objid_unwise) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v0_2_source_id_gaia_idx ON dbo.dr21_bhm_rm_v0_2  (source_id_gaia) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v0_2_sourceid_ir_idx ON dbo.dr21_bhm_rm_v0_2  (sourceid_ir) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v0_mi_idx ON dbo.dr21_bhm_rm_v0  (mi) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v0_objid_sdss_idx ON dbo.dr21_bhm_rm_v0  (objid_sdss) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v0_objid_unwise_idx ON dbo.dr21_bhm_rm_v0  (objid_unwise) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v0_photo_bitmask_idx ON dbo.dr21_bhm_rm_v0  (photo_bitmask) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v0_plxsig_idx ON dbo.dr21_bhm_rm_v0  (plxsig) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v0_pmsig_idx ON dbo.dr21_bhm_rm_v0  (pmsig) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v0_skewt_qso_idx ON dbo.dr21_bhm_rm_v0  (skewt_qso) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v0_source_id_gaia_idx ON dbo.dr21_bhm_rm_v0  (source_id_gaia) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v0_spec_q_idx ON dbo.dr21_bhm_rm_v0  (spec_q) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_1_catalogidv05_idx ON dbo.dr21_bhm_rm_v1_1  (catalogidv05) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_1_gaia_dr2_source_id_idx ON dbo.dr21_bhm_rm_v1_1  (gaia_dr2_source_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_1_gaia_dr3_source_id_idx ON dbo.dr21_bhm_rm_v1_1  (gaia_dr3_source_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_1_gaia_g_idx ON dbo.dr21_bhm_rm_v1_1  (gaia_g) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_1_ls_id_dr10_idx ON dbo.dr21_bhm_rm_v1_1  (ls_id_dr10) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_1_ls_id_dr8_idx ON dbo.dr21_bhm_rm_v1_1  (ls_id_dr8) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_1_mag_g_idx ON dbo.dr21_bhm_rm_v1_1  (mag_g) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_1_mag_i_idx ON dbo.dr21_bhm_rm_v1_1  (mag_i) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_1_mag_r_idx ON dbo.dr21_bhm_rm_v1_1  (mag_r) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_1_panstarrs1_catid_objid_idx ON dbo.dr21_bhm_rm_v1_1  (panstarrs1_catid_objid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_1_rm_ancillary_idx ON dbo.dr21_bhm_rm_v1_1  (rm_ancillary) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_1_rm_core_idx ON dbo.dr21_bhm_rm_v1_1  (rm_core) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_1_rm_field_name_idx ON dbo.dr21_bhm_rm_v1_1  (rm_field_name) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_1_rm_known_spec_idx ON dbo.dr21_bhm_rm_v1_1  (rm_known_spec) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_1_rm_unsuitable_idx ON dbo.dr21_bhm_rm_v1_1  (rm_unsuitable) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_1_rm_var_idx ON dbo.dr21_bhm_rm_v1_1  (rm_var) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_1_rm_xrayqso_idx ON dbo.dr21_bhm_rm_v1_1  (rm_xrayqso) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_3_catalogidv05_idx ON dbo.dr21_bhm_rm_v1_3  (catalogidv05) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_3_gaia_dr2_source_id_idx ON dbo.dr21_bhm_rm_v1_3  (gaia_dr2_source_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_3_gaia_dr3_source_id_idx ON dbo.dr21_bhm_rm_v1_3  (gaia_dr3_source_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_3_gaia_g_idx ON dbo.dr21_bhm_rm_v1_3  (gaia_g) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_3_ls_id_dr10_idx ON dbo.dr21_bhm_rm_v1_3  (ls_id_dr10) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_3_ls_id_dr8_idx ON dbo.dr21_bhm_rm_v1_3  (ls_id_dr8) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_3_mag_g_idx ON dbo.dr21_bhm_rm_v1_3  (mag_g) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_3_mag_i_idx ON dbo.dr21_bhm_rm_v1_3  (mag_i) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_3_mag_r_idx ON dbo.dr21_bhm_rm_v1_3  (mag_r) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_3_panstarrs1_catid_objid_idx ON dbo.dr21_bhm_rm_v1_3  (panstarrs1_catid_objid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_3_rm_ancillary_idx ON dbo.dr21_bhm_rm_v1_3  (rm_ancillary) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_3_rm_core_idx ON dbo.dr21_bhm_rm_v1_3  (rm_core) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_3_rm_field_name_idx ON dbo.dr21_bhm_rm_v1_3  (rm_field_name) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_3_rm_known_spec_idx ON dbo.dr21_bhm_rm_v1_3  (rm_known_spec) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_3_rm_unsuitable_idx ON dbo.dr21_bhm_rm_v1_3  (rm_unsuitable) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_3_rm_var_idx ON dbo.dr21_bhm_rm_v1_3  (rm_var) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_3_rm_xrayqso_idx ON dbo.dr21_bhm_rm_v1_3  (rm_xrayqso) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_catalogidv05_idx ON dbo.dr21_bhm_rm_v1  (catalogidv05) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_gaia_dr2_source_id_idx ON dbo.dr21_bhm_rm_v1  (gaia_dr2_source_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_gaia_dr3_source_id_idx ON dbo.dr21_bhm_rm_v1  (gaia_dr3_source_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_gaia_g_idx ON dbo.dr21_bhm_rm_v1  (gaia_g) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_ls_id_dr10_idx ON dbo.dr21_bhm_rm_v1  (ls_id_dr10) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_ls_id_dr8_idx ON dbo.dr21_bhm_rm_v1  (ls_id_dr8) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_mag_g_idx ON dbo.dr21_bhm_rm_v1  (mag_g) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_mag_i_idx ON dbo.dr21_bhm_rm_v1  (mag_i) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_mag_r_idx ON dbo.dr21_bhm_rm_v1  (mag_r) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_panstarrs1_catid_objid_idx ON dbo.dr21_bhm_rm_v1  (panstarrs1_catid_objid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_rm_ancillary_idx ON dbo.dr21_bhm_rm_v1  (rm_ancillary) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_rm_core_idx ON dbo.dr21_bhm_rm_v1  (rm_core) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_rm_field_name_idx ON dbo.dr21_bhm_rm_v1  (rm_field_name) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_rm_known_spec_idx ON dbo.dr21_bhm_rm_v1  (rm_known_spec) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_rm_unsuitable_idx ON dbo.dr21_bhm_rm_v1  (rm_unsuitable) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_rm_var_idx ON dbo.dr21_bhm_rm_v1  (rm_var) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_rm_v1_rm_xrayqso_idx ON dbo.dr21_bhm_rm_v1  (rm_xrayqso) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_spiders_agn_superset_ero_flux_idx ON dbo.dr21_bhm_spiders_agn_superset  (ero_flux) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_spiders_agn_superset_gaia_dr2_source_id_idx ON dbo.dr21_bhm_spiders_agn_superset  (gaia_dr2_source_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_spiders_agn_superset_ls_id_idx ON dbo.dr21_bhm_spiders_agn_superset  (ls_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_spiders_clusters_superset_ero_flux_idx ON dbo.dr21_bhm_spiders_clusters_superset  (ero_flux) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_spiders_clusters_superset_gaia_dr2_source_id_idx ON dbo.dr21_bhm_spiders_clusters_superset  (gaia_dr2_source_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_bhm_spiders_clusters_superset_ls_id_idx ON dbo.dr21_bhm_spiders_clusters_superset  (ls_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_cadence_epoch_cadence_pk_idx ON dbo.dr21_cadence_epoch  (cadence_pk) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_cadence_epoch_label_idx ON dbo.dr21_cadence_epoch  (label) ON [MINIDB];
GO


CREATE UNIQUE NONCLUSTERED INDEX dr21_cadence_label_idx ON dbo.dr21_cadence  (label) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_carton_to_target_cadence_pk_idx ON dbo.dr21_carton_to_target  (cadence_pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_carton_to_target_carton_pk_idx ON dbo.dr21_carton_to_target  (carton_pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_carton_to_target_instrument_pk_idx ON dbo.dr21_carton_to_target  (instrument_pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_carton_to_target_target_pk_idx ON dbo.dr21_carton_to_target  (target_pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_cataclysmic_variables_source_id_idx ON dbo.dr21_cataclysmic_variables  (source_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_from_sdss_dr19p_speclite_best_idx ON dbo.dr21_catalog_from_sdss_dr19p_speclite  (best)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_from_sdss_dr19p_speclite_catalogid_idx ON dbo.dr21_catalog_from_sdss_dr19p_speclite  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_from_sdss_dr19p_speclite_target_id_idx ON dbo.dr21_catalog_from_sdss_dr19p_speclite  (target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_from_sdss_dr19p_speclite_version_id_idx ON dbo.dr21_catalog_from_sdss_dr19p_speclite  (version_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_allstar_dr17_synspec_rev1_catalogid_idx ON dbo.dr21_catalog_to_allstar_dr17_synspec_rev1  (catalogid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_allstar_dr17_synspec_rev1_target_id_idx ON dbo.dr21_catalog_to_allstar_dr17_synspec_rev1  (target_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_allstar_dr17_synspec_rev1_version_id_idx ON dbo.dr21_catalog_to_allstar_dr17_synspec_rev1  (version_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_allwise_best_idx ON dbo.dr21_catalog_to_allwise  (best)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_allwise_catalogid_idx ON dbo.dr21_catalog_to_allwise  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_allwise_target_id_idx ON dbo.dr21_catalog_to_allwise  (target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_allwise_version_id_idx ON dbo.dr21_catalog_to_allwise  (version_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_bhm_csc_best_idx ON dbo.dr21_catalog_to_bhm_csc  (best) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_bhm_csc_catalogid_idx ON dbo.dr21_catalog_to_bhm_csc  (catalogid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_bhm_csc_target_id_idx ON dbo.dr21_catalog_to_bhm_csc  (target_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_bhm_csc_version_id_idx ON dbo.dr21_catalog_to_bhm_csc  (version_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_bhm_efeds_veto_best_idx ON dbo.dr21_catalog_to_bhm_efeds_veto  (best) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_bhm_efeds_veto_catalogid_idx ON dbo.dr21_catalog_to_bhm_efeds_veto  (catalogid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_bhm_efeds_veto_target_id_idx ON dbo.dr21_catalog_to_bhm_efeds_veto  (target_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_bhm_efeds_veto_version_id_idx ON dbo.dr21_catalog_to_bhm_efeds_veto  (version_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_bhm_efeds_veto_version_id_target_id_best_idx ON dbo.dr21_catalog_to_bhm_efeds_veto  (version_id, target_id, best) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_bhm_rm_v0_2_best_idx ON dbo.dr21_catalog_to_bhm_rm_v0_2  (best) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_bhm_rm_v0_2_catalogid_idx ON dbo.dr21_catalog_to_bhm_rm_v0_2  (catalogid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_bhm_rm_v0_2_target_id_idx ON dbo.dr21_catalog_to_bhm_rm_v0_2  (target_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_bhm_rm_v0_2_version_id_idx ON dbo.dr21_catalog_to_bhm_rm_v0_2  (version_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_bhm_rm_v0_best_idx ON dbo.dr21_catalog_to_bhm_rm_v0  (best) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_bhm_rm_v0_catalogid_idx ON dbo.dr21_catalog_to_bhm_rm_v0  (catalogid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_bhm_rm_v0_target_id_idx ON dbo.dr21_catalog_to_bhm_rm_v0  (target_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_bhm_rm_v0_version_id_idx ON dbo.dr21_catalog_to_bhm_rm_v0  (version_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_catwise2020_best_idx ON dbo.dr21_catalog_to_catwise2020  (best)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_catwise2020_catalogid_idx ON dbo.dr21_catalog_to_catwise2020  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_catwise2020_target_id_idx ON dbo.dr21_catalog_to_catwise2020  (target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_catwise2020_version_id_idx ON dbo.dr21_catalog_to_catwise2020  (version_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_gaia_dr2_source_best_idx ON dbo.dr21_catalog_to_gaia_dr2_source  (best)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_gaia_dr2_source_catalogid_idx ON dbo.dr21_catalog_to_gaia_dr2_source  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_gaia_dr2_source_target_id_idx ON dbo.dr21_catalog_to_gaia_dr2_source  (target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_gaia_dr2_source_version_id_idx ON dbo.dr21_catalog_to_gaia_dr2_source  (version_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_gaia_dr3_source_best_idx ON dbo.dr21_catalog_to_gaia_dr3_source  (best)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_gaia_dr3_source_catalogid_idx ON dbo.dr21_catalog_to_gaia_dr3_source  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_gaia_dr3_source_target_id_idx ON dbo.dr21_catalog_to_gaia_dr3_source  (target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_gaia_dr3_source_version_id_idx ON dbo.dr21_catalog_to_gaia_dr3_source  (version_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_glimpse_best_idx ON dbo.dr21_catalog_to_glimpse  (best)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_glimpse_catalogid_idx ON dbo.dr21_catalog_to_glimpse  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_glimpse_target_id_idx ON dbo.dr21_catalog_to_glimpse  (target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_glimpse_version_id_idx ON dbo.dr21_catalog_to_glimpse  (version_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_guvcat_best_idx ON dbo.dr21_catalog_to_guvcat  (best)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_guvcat_catalogid_idx ON dbo.dr21_catalog_to_guvcat  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_guvcat_target_id_idx ON dbo.dr21_catalog_to_guvcat  (target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_guvcat_version_id_idx ON dbo.dr21_catalog_to_guvcat  (version_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_legacy_survey_dr10_best_idx ON dbo.dr21_catalog_to_legacy_survey_dr10  (best)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_legacy_survey_dr10_catalogid_idx ON dbo.dr21_catalog_to_legacy_survey_dr10  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_legacy_survey_dr10_target_id_idx ON dbo.dr21_catalog_to_legacy_survey_dr10  (target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_legacy_survey_dr10_version_id_idx ON dbo.dr21_catalog_to_legacy_survey_dr10  (version_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_legacy_survey_dr8_best_idx ON dbo.dr21_catalog_to_legacy_survey_dr8  (best)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_legacy_survey_dr8_catalogid_idx ON dbo.dr21_catalog_to_legacy_survey_dr8  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_legacy_survey_dr8_target_id_idx ON dbo.dr21_catalog_to_legacy_survey_dr8  (target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_legacy_survey_dr8_version_id_idx ON dbo.dr21_catalog_to_legacy_survey_dr8  (version_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_mangatarget_catalogid_idx ON dbo.dr21_catalog_to_mangatarget  (catalogid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_mangatarget_target_id_idx ON dbo.dr21_catalog_to_mangatarget  (target_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_mangatarget_version_id_idx ON dbo.dr21_catalog_to_mangatarget  (version_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_marvels_dr11_star_catalogid_idx ON dbo.dr21_catalog_to_marvels_dr11_star  (catalogid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_marvels_dr11_star_target_id_idx ON dbo.dr21_catalog_to_marvels_dr11_star  (target_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_marvels_dr11_star_version_id_idx ON dbo.dr21_catalog_to_marvels_dr11_star  (version_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_marvels_dr12_star_catalogid_idx ON dbo.dr21_catalog_to_marvels_dr12_star  (catalogid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_marvels_dr12_star_target_id_idx ON dbo.dr21_catalog_to_marvels_dr12_star  (target_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_marvels_dr12_star_version_id_idx ON dbo.dr21_catalog_to_marvels_dr12_star  (version_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_mastar_goodstars_catalogid_idx ON dbo.dr21_catalog_to_mastar_goodstars  (catalogid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_mastar_goodstars_target_id_idx ON dbo.dr21_catalog_to_mastar_goodstars  (target_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_mastar_goodstars_version_id_idx ON dbo.dr21_catalog_to_mastar_goodstars  (version_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_milliquas_7_7_best_idx ON dbo.dr21_catalog_to_milliquas_7_7  (best)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_milliquas_7_7_catalogid_idx ON dbo.dr21_catalog_to_milliquas_7_7  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_milliquas_7_7_target_id_idx ON dbo.dr21_catalog_to_milliquas_7_7  (target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_milliquas_7_7_version_id_idx ON dbo.dr21_catalog_to_milliquas_7_7  (version_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_panstarrs1_best_idx ON dbo.dr21_catalog_to_panstarrs1  (best)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_panstarrs1_catalogid_idx ON dbo.dr21_catalog_to_panstarrs1  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_panstarrs1_target_id_idx ON dbo.dr21_catalog_to_panstarrs1  (target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_panstarrs1_version_id_idx ON dbo.dr21_catalog_to_panstarrs1  (version_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_sdss_dr13_photoobj_primary_best_idx ON dbo.dr21_catalog_to_sdss_dr13_photoobj_primary  (best)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_sdss_dr13_photoobj_primary_catalogid_idx ON dbo.dr21_catalog_to_sdss_dr13_photoobj_primary  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_sdss_dr13_photoobj_primary_target_id_idx ON dbo.dr21_catalog_to_sdss_dr13_photoobj_primary  (target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_sdss_dr13_photoobj_primary_version_id_idx ON dbo.dr21_catalog_to_sdss_dr13_photoobj_primary  (version_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_sdss_dr16_specobj_best_idx ON dbo.dr21_catalog_to_sdss_dr16_specobj  (best)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_sdss_dr16_specobj_catalogid_idx ON dbo.dr21_catalog_to_sdss_dr16_specobj  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_sdss_dr16_specobj_target_id_idx ON dbo.dr21_catalog_to_sdss_dr16_specobj  (target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_sdss_dr16_specobj_version_id_idx ON dbo.dr21_catalog_to_sdss_dr16_specobj  (version_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_sdss_dr17_specobj_catalogid_idx ON dbo.dr21_catalog_to_sdss_dr17_specobj  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_sdss_dr17_specobj_target_id_idx ON dbo.dr21_catalog_to_sdss_dr17_specobj  (target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_sdss_dr17_specobj_version_id_idx ON dbo.dr21_catalog_to_sdss_dr17_specobj  (version_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_skies_v1_best_idx ON dbo.dr21_catalog_to_skies_v1  (best)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_skies_v1_catalogid_idx ON dbo.dr21_catalog_to_skies_v1  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_skies_v1_target_id_idx ON dbo.dr21_catalog_to_skies_v1  (target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_skies_v1_version_id_idx ON dbo.dr21_catalog_to_skies_v1  (version_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_skies_v2_best_idx ON dbo.dr21_catalog_to_skies_v2  (best)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_skies_v2_catalogid_idx ON dbo.dr21_catalog_to_skies_v2  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_skies_v2_target_id_idx ON dbo.dr21_catalog_to_skies_v2  (target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_skies_v2_version_id_idx ON dbo.dr21_catalog_to_skies_v2  (version_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_skymapper_dr2_best_idx ON dbo.dr21_catalog_to_skymapper_dr2  (best)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_skymapper_dr2_catalogid_idx ON dbo.dr21_catalog_to_skymapper_dr2  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_skymapper_dr2_target_id_idx ON dbo.dr21_catalog_to_skymapper_dr2  (target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_skymapper_dr2_version_id_idx ON dbo.dr21_catalog_to_skymapper_dr2  (version_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_supercosmos_best_idx ON dbo.dr21_catalog_to_supercosmos  (best)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_supercosmos_catalogid_idx ON dbo.dr21_catalog_to_supercosmos  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_supercosmos_target_id_idx ON dbo.dr21_catalog_to_supercosmos  (target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_supercosmos_version_id_idx ON dbo.dr21_catalog_to_supercosmos  (version_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_tic_v8_best_idx ON dbo.dr21_catalog_to_tic_v8  (best)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_tic_v8_catalogid_idx ON dbo.dr21_catalog_to_tic_v8  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_tic_v8_target_id_idx ON dbo.dr21_catalog_to_tic_v8  (target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_tic_v8_version_id_idx ON dbo.dr21_catalog_to_tic_v8  (version_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_too_target_best_idx ON dbo.dr21_catalog_to_too_target  (best) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_too_target_catalogid_idx ON dbo.dr21_catalog_to_too_target  (catalogid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_too_target_target_id_idx ON dbo.dr21_catalog_to_too_target  (target_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_too_target_version_id_idx ON dbo.dr21_catalog_to_too_target  (version_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_twomass_psc_best_idx ON dbo.dr21_catalog_to_twomass_psc  (best)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_twomass_psc_catalogid_idx ON dbo.dr21_catalog_to_twomass_psc  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_twomass_psc_target_id_idx ON dbo.dr21_catalog_to_twomass_psc  (target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_twomass_psc_version_id_idx ON dbo.dr21_catalog_to_twomass_psc  (version_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_tycho2_best_idx ON dbo.dr21_catalog_to_tycho2  (best)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_tycho2_catalogid_idx ON dbo.dr21_catalog_to_tycho2  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_tycho2_target_id_idx ON dbo.dr21_catalog_to_tycho2  (target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_tycho2_version_id_idx ON dbo.dr21_catalog_to_tycho2  (version_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_unwise_best_idx ON dbo.dr21_catalog_to_unwise  (best)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_unwise_catalogid_idx ON dbo.dr21_catalog_to_unwise  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_unwise_target_id_idx ON dbo.dr21_catalog_to_unwise  (target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_unwise_version_id_idx ON dbo.dr21_catalog_to_unwise  (version_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_uvotssc1_best_idx ON dbo.dr21_catalog_to_uvotssc1  (best)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_uvotssc1_catalogid_idx ON dbo.dr21_catalog_to_uvotssc1  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_uvotssc1_target_id_idx ON dbo.dr21_catalog_to_uvotssc1  (target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_uvotssc1_version_id_idx ON dbo.dr21_catalog_to_uvotssc1  (version_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_xmm_om_suss_4_1_best_idx ON dbo.dr21_catalog_to_xmm_om_suss_4_1  (best)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_xmm_om_suss_4_1_catalogid_idx ON dbo.dr21_catalog_to_xmm_om_suss_4_1  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_xmm_om_suss_4_1_target_id_idx ON dbo.dr21_catalog_to_xmm_om_suss_4_1  (target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_xmm_om_suss_4_1_version_id_idx ON dbo.dr21_catalog_to_xmm_om_suss_4_1  (version_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_xmm_om_suss_5_0_best_idx ON dbo.dr21_catalog_to_xmm_om_suss_5_0  (best)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_xmm_om_suss_5_0_catalogid_idx ON dbo.dr21_catalog_to_xmm_om_suss_5_0  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_xmm_om_suss_5_0_target_id_idx ON dbo.dr21_catalog_to_xmm_om_suss_5_0  (target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_to_xmm_om_suss_5_0_version_id_idx ON dbo.dr21_catalog_to_xmm_om_suss_5_0  (version_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catalog_version_id_idx ON dbo.dr21_catalog  (version_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE UNIQUE NONCLUSTERED INDEX dr21_catalogdb_version_plan_idx ON dbo.dr21_catalogdb_version  (planname) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catwise2020_source_name_idx ON dbo.dr21_catwise2020  (source_name)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catwise2020_w1mpro_idx ON dbo.dr21_catwise2020  (w1mpro)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catwise2020_w1sigmpro_idx ON dbo.dr21_catwise2020  (w1sigmpro)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catwise2020_w2mpro_idx ON dbo.dr21_catwise2020  (w2mpro)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_catwise2020_w2sigmpro_idx ON dbo.dr21_catwise2020  (w2sigmpro)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_design_assignment_hash_idx ON dbo.dr21_design  (assignment_hash) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_design_to_field_design_id_idx ON dbo.dr21_design_to_field  (design_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_design_to_field_field_pk_idx ON dbo.dr21_design_to_field  (field_pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_ebosstarget_v5_eboss_target1_idx ON dbo.dr21_ebosstarget_v5  (eboss_target1)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_ebosstarget_v5_objc_type_idx ON dbo.dr21_ebosstarget_v5  (objc_type)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_ebosstarget_v5_objid_targeting_idx ON dbo.dr21_ebosstarget_v5  (objid_targeting)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_ebosstarget_v5_resolve_status_idx ON dbo.dr21_ebosstarget_v5  (resolve_status)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_agn_catwise2020_id_idx ON dbo.dr21_erosita_superset_agn  (catwise2020_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_agn_ero_det_like_idx ON dbo.dr21_erosita_superset_agn  (ero_det_like)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_agn_ero_detuid_idx ON dbo.dr21_erosita_superset_agn  (ero_detuid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_agn_ero_flux_idx ON dbo.dr21_erosita_superset_agn  (ero_flux)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_agn_ero_version_idx ON dbo.dr21_erosita_superset_agn  (ero_version)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_agn_gaia_dr2_id_idx ON dbo.dr21_erosita_superset_agn  (gaia_dr2_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_agn_ls_id_idx ON dbo.dr21_erosita_superset_agn  (ls_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_clusters_catwise2020_id_idx ON dbo.dr21_erosita_superset_clusters  (catwise2020_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_clusters_ero_det_like_idx ON dbo.dr21_erosita_superset_clusters  (ero_det_like) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_clusters_ero_detuid_idx ON dbo.dr21_erosita_superset_clusters  (ero_detuid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_clusters_ero_flux_idx ON dbo.dr21_erosita_superset_clusters  (ero_flux) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_clusters_ero_version_idx ON dbo.dr21_erosita_superset_clusters  (ero_version) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_clusters_gaia_dr2_id_idx ON dbo.dr21_erosita_superset_clusters  (gaia_dr2_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_clusters_ls_id_idx ON dbo.dr21_erosita_superset_clusters  (ls_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_compactobjects_catwise2020_id_idx ON dbo.dr21_erosita_superset_compactobjects  (catwise2020_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_compactobjects_ero_det_like_idx ON dbo.dr21_erosita_superset_compactobjects  (ero_det_like) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_compactobjects_ero_detuid_idx ON dbo.dr21_erosita_superset_compactobjects  (ero_detuid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_compactobjects_ero_flux_idx ON dbo.dr21_erosita_superset_compactobjects  (ero_flux) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_compactobjects_ero_version_idx ON dbo.dr21_erosita_superset_compactobjects  (ero_version) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_compactobjects_gaia_dr2_id_idx ON dbo.dr21_erosita_superset_compactobjects  (gaia_dr2_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_compactobjects_ls_id_idx ON dbo.dr21_erosita_superset_compactobjects  (ls_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_stars_catwise2020_id_idx ON dbo.dr21_erosita_superset_stars  (catwise2020_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_stars_ero_det_like_idx ON dbo.dr21_erosita_superset_stars  (ero_det_like) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_stars_ero_detuid_idx ON dbo.dr21_erosita_superset_stars  (ero_detuid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_stars_ero_flux_idx ON dbo.dr21_erosita_superset_stars  (ero_flux) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_stars_ero_version_idx ON dbo.dr21_erosita_superset_stars  (ero_version) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_stars_gaia_dr2_id_idx ON dbo.dr21_erosita_superset_stars  (gaia_dr2_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_stars_ls_id_idx ON dbo.dr21_erosita_superset_stars  (ls_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_agn_ero_det_like_idx ON dbo.dr21_erosita_superset_v1_agn  (ero_det_like)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_agn_ero_detuid_idx ON dbo.dr21_erosita_superset_v1_agn  (ero_detuid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_agn_ero_flags_idx ON dbo.dr21_erosita_superset_v1_agn  (ero_flags)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_agn_ero_flux_idx ON dbo.dr21_erosita_superset_v1_agn  (ero_flux)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_agn_ero_morph_idx ON dbo.dr21_erosita_superset_v1_agn  (ero_morph)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_agn_ero_version_idx ON dbo.dr21_erosita_superset_v1_agn  (ero_version)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_agn_gaia_dr3_source_id_idx ON dbo.dr21_erosita_superset_v1_agn  (gaia_dr3_source_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_agn_ls_id_idx ON dbo.dr21_erosita_superset_v1_agn  (ls_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_agn_opt_cat_idx ON dbo.dr21_erosita_superset_v1_agn  (opt_cat)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_agn_xmatch_flags_idx ON dbo.dr21_erosita_superset_v1_agn  (xmatch_flags)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_agn_xmatch_metric_idx ON dbo.dr21_erosita_superset_v1_agn  (xmatch_metric)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_agn_xmatch_version_idx ON dbo.dr21_erosita_superset_v1_agn  (xmatch_version)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_clusters_ero_det_like_idx ON dbo.dr21_erosita_superset_v1_clusters  (ero_det_like) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_clusters_ero_detuid_idx ON dbo.dr21_erosita_superset_v1_clusters  (ero_detuid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_clusters_ero_flags_idx ON dbo.dr21_erosita_superset_v1_clusters  (ero_flags) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_clusters_ero_flux_idx ON dbo.dr21_erosita_superset_v1_clusters  (ero_flux) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_clusters_ero_version_idx ON dbo.dr21_erosita_superset_v1_clusters  (ero_version) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_clusters_eromapper_lambda_idx ON dbo.dr21_erosita_superset_v1_clusters  (eromapper_lambda) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_clusters_eromapper_z_lambda_idx ON dbo.dr21_erosita_superset_v1_clusters  (eromapper_z_lambda) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_clusters_gaia_dr3_source_id_idx ON dbo.dr21_erosita_superset_v1_clusters  (gaia_dr3_source_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_clusters_ls_id_idx ON dbo.dr21_erosita_superset_v1_clusters  (ls_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_clusters_opt_cat_idx ON dbo.dr21_erosita_superset_v1_clusters  (opt_cat) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_clusters_target_priority_idx ON dbo.dr21_erosita_superset_v1_clusters  (target_priority) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_clusters_xmatch_metric_idx ON dbo.dr21_erosita_superset_v1_clusters  (xmatch_metric) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_clusters_xmatch_version_idx ON dbo.dr21_erosita_superset_v1_clusters  (xmatch_version) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_compactobjects_ero_det_like_idx ON dbo.dr21_erosita_superset_v1_compactobjects  (ero_det_like) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_compactobjects_ero_detuid_idx ON dbo.dr21_erosita_superset_v1_compactobjects  (ero_detuid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_compactobjects_ero_flags_idx ON dbo.dr21_erosita_superset_v1_compactobjects  (ero_flags) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_compactobjects_ero_flux_idx ON dbo.dr21_erosita_superset_v1_compactobjects  (ero_flux) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_compactobjects_ero_version_idx ON dbo.dr21_erosita_superset_v1_compactobjects  (ero_version) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_compactobjects_gaia_dr3_source_id_idx ON dbo.dr21_erosita_superset_v1_compactobjects  (gaia_dr3_source_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_compactobjects_ls_id_idx ON dbo.dr21_erosita_superset_v1_compactobjects  (ls_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_compactobjects_opt_cat_idx ON dbo.dr21_erosita_superset_v1_compactobjects  (opt_cat) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_compactobjects_xmatch_metric_idx ON dbo.dr21_erosita_superset_v1_compactobjects  (xmatch_metric) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_stars_ero_det_like_idx ON dbo.dr21_erosita_superset_v1_stars  (ero_det_like) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_stars_ero_detuid_idx ON dbo.dr21_erosita_superset_v1_stars  (ero_detuid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_stars_ero_flags_idx ON dbo.dr21_erosita_superset_v1_stars  (ero_flags) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_stars_ero_flux_idx ON dbo.dr21_erosita_superset_v1_stars  (ero_flux) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_stars_ero_version_idx ON dbo.dr21_erosita_superset_v1_stars  (ero_version) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_stars_gaia_dr3_source_id_idx ON dbo.dr21_erosita_superset_v1_stars  (gaia_dr3_source_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_stars_ls_id_idx ON dbo.dr21_erosita_superset_v1_stars  (ls_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_stars_opt_cat_idx ON dbo.dr21_erosita_superset_v1_stars  (opt_cat) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_stars_xmatch_metric_idx ON dbo.dr21_erosita_superset_v1_stars  (xmatch_metric) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_erosita_superset_v1_stars_xmatch_version_idx ON dbo.dr21_erosita_superset_v1_stars  (xmatch_version) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_field_cadence_pk_idx ON dbo.dr21_field  (cadence_pk) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_field_field_id_idx ON dbo.dr21_field  (field_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_field_observatory_pk_idx ON dbo.dr21_field  (observatory_pk) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_assas_sn_cepheids_source_idx ON dbo.dr21_gaia_assas_sn_cepheids  (source) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr2_ruwe_ruwe_idx ON dbo.dr21_gaia_dr2_ruwe  (ruwe)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr2_source_astrometric_chi2_al_idx ON dbo.dr21_gaia_dr2_source  (astrometric_chi2_al)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr2_source_astrometric_excess_noise_idx ON dbo.dr21_gaia_dr2_source  (astrometric_excess_noise)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr2_source_bp_rp_idx ON dbo.dr21_gaia_dr2_source  (bp_rp)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr2_source_parallax_idx ON dbo.dr21_gaia_dr2_source  (parallax)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr2_source_phot_bp_mean_flux_over_error_idx ON dbo.dr21_gaia_dr2_source  (phot_bp_mean_flux_over_error)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr2_source_phot_bp_mean_mag_idx ON dbo.dr21_gaia_dr2_source  (phot_bp_mean_mag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr2_source_phot_rp_mean_mag_idx ON dbo.dr21_gaia_dr2_source  (phot_rp_mean_mag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr2_wd_gmag_idx ON dbo.dr21_gaia_dr2_wd  (gmag) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr2_wd_pwd_idx ON dbo.dr21_gaia_dr2_wd  (pwd) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_astrophysical_paramet_vsini_esphs_uncertainty_idx ON dbo.dr21_gaia_dr3_astrophysical_parameters  (vsini_esphs_uncertainty)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_astrophysical_paramete_logg_esphs_uncertainty_idx ON dbo.dr21_gaia_dr3_astrophysical_parameters  (logg_esphs_uncertainty)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_astrophysical_paramete_teff_esphs_uncertainty_idx ON dbo.dr21_gaia_dr3_astrophysical_parameters  (teff_esphs_uncertainty)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_astrophysical_parameters_logg_esphs_idx ON dbo.dr21_gaia_dr3_astrophysical_parameters  (logg_esphs)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_astrophysical_parameters_logg_gspphot_idx ON dbo.dr21_gaia_dr3_astrophysical_parameters  (logg_gspphot)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_astrophysical_parameters_mh_gspphot_idx ON dbo.dr21_gaia_dr3_astrophysical_parameters  (mh_gspphot)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_astrophysical_parameters_teff_esphs_idx ON dbo.dr21_gaia_dr3_astrophysical_parameters  (teff_esphs)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_astrophysical_parameters_teff_gspphot_idx ON dbo.dr21_gaia_dr3_astrophysical_parameters  (teff_gspphot)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_astrophysical_parameters_vsini_esphs_idx ON dbo.dr21_gaia_dr3_astrophysical_parameters  (vsini_esphs)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_nss_two_body_orbit_period_idx ON dbo.dr21_gaia_dr3_nss_two_body_orbit  (period) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_nss_two_body_orbit_source_id_idx ON dbo.dr21_gaia_dr3_nss_two_body_orbit  (source_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_source_astrometric_chi2_al_idx ON dbo.dr21_gaia_dr3_source  (astrometric_chi2_al)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_source_astrometric_excess_noise_idx ON dbo.dr21_gaia_dr3_source  (astrometric_excess_noise)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_source_bp_g_idx ON dbo.dr21_gaia_dr3_source  (bp_g)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_source_bp_rp_idx ON dbo.dr21_gaia_dr3_source  (bp_rp)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_source_g_rp_idx ON dbo.dr21_gaia_dr3_source  (g_rp)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_source_parallax_idx ON dbo.dr21_gaia_dr3_source  (parallax)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_source_parallax_over_error_idx ON dbo.dr21_gaia_dr3_source  (parallax_over_error)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_source_phot_bp_mean_flux_idx ON dbo.dr21_gaia_dr3_source  (phot_bp_mean_flux)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_source_phot_bp_mean_flux_over_error_idx ON dbo.dr21_gaia_dr3_source  (phot_bp_mean_flux_over_error)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_source_phot_bp_mean_mag_idx ON dbo.dr21_gaia_dr3_source  (phot_bp_mean_mag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_source_phot_g_mean_flux_idx ON dbo.dr21_gaia_dr3_source  (phot_g_mean_flux)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_source_phot_g_mean_flux_over_error_idx ON dbo.dr21_gaia_dr3_source  (phot_g_mean_flux_over_error)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_source_phot_g_mean_mag_idx ON dbo.dr21_gaia_dr3_source  (phot_g_mean_mag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_source_phot_rp_mean_flux_idx ON dbo.dr21_gaia_dr3_source  (phot_rp_mean_flux)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_source_phot_rp_mean_flux_over_error_idx ON dbo.dr21_gaia_dr3_source  (phot_rp_mean_flux_over_error)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_source_phot_rp_mean_mag_idx ON dbo.dr21_gaia_dr3_source  (phot_rp_mean_mag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_source_ruwe_idx ON dbo.dr21_gaia_dr3_source  (ruwe)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_source_solution_id_idx ON dbo.dr21_gaia_dr3_source  (solution_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_synthetic_photometry_gspc_g_sdss_flag_idx ON dbo.dr21_gaia_dr3_synthetic_photometry_gspc  (g_sdss_flag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_synthetic_photometry_gspc_g_sdss_mag_idx ON dbo.dr21_gaia_dr3_synthetic_photometry_gspc  (g_sdss_mag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_synthetic_photometry_gspc_i_sdss_flag_idx ON dbo.dr21_gaia_dr3_synthetic_photometry_gspc  (i_sdss_flag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_synthetic_photometry_gspc_i_sdss_mag_idx ON dbo.dr21_gaia_dr3_synthetic_photometry_gspc  (i_sdss_mag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_synthetic_photometry_gspc_r_sdss_flag_idx ON dbo.dr21_gaia_dr3_synthetic_photometry_gspc  (r_sdss_flag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_synthetic_photometry_gspc_r_sdss_mag_idx ON dbo.dr21_gaia_dr3_synthetic_photometry_gspc  (r_sdss_mag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_dr3_vari_rrlyrae_solution_id_idx ON dbo.dr21_gaia_dr3_vari_rrlyrae  (solution_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_unwise_agn_g_idx ON dbo.dr21_gaia_unwise_agn  (g)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_unwise_agn_prob_rf_idx ON dbo.dr21_gaia_unwise_agn  (prob_rf)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaia_unwise_agn_unwise_objid_idx ON dbo.dr21_gaia_unwise_agn  (unwise_objid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaiadr2_tmass_best_neighbour_angular_distance_idx ON dbo.dr21_gaiadr2_tmass_best_neighbour  (angular_distance)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaiadr2_tmass_best_neighbour_source_id_idx ON dbo.dr21_gaiadr2_tmass_best_neighbour  (source_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gaiadr2_tmass_best_neighbour_tmass_pts_key_idx ON dbo.dr21_gaiadr2_tmass_best_neighbour  (tmass_pts_key)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_galah_dr3_star_id_idx ON dbo.dr21_galah_dr3  (star_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_galex_gr7_gaia_dr3_fuv_mag_idx ON dbo.dr21_galex_gr7_gaia_dr3  (fuv_mag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_galex_gr7_gaia_dr3_gaia_edr3_source_id_idx ON dbo.dr21_galex_gr7_gaia_dr3  (gaia_edr3_source_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_galex_gr7_gaia_dr3_galex_objid_idx ON dbo.dr21_galex_gr7_gaia_dr3  (galex_objid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_galex_gr7_gaia_dr3_galex_separation_idx ON dbo.dr21_galex_gr7_gaia_dr3  (galex_separation)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_galex_gr7_gaia_dr3_nuv_mag_idx ON dbo.dr21_galex_gr7_gaia_dr3  (nuv_mag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_galex_gr7_gaia_dr3_nuv_magerr_idx ON dbo.dr21_galex_gr7_gaia_dr3  (nuv_magerr)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gedr3spur_main_fidelity_v1_idx ON dbo.dr21_gedr3spur_main  (fidelity_v1)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_gedr3spur_main_fidelity_v2_idx ON dbo.dr21_gedr3spur_main  (fidelity_v2)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_geometric_distances_gaia_dr2_r_est_idx ON dbo.dr21_geometric_distances_gaia_dr2  (r_est)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_geometric_distances_gaia_dr2_r_hi_idx ON dbo.dr21_geometric_distances_gaia_dr2  (r_hi)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_geometric_distances_gaia_dr2_r_len_idx ON dbo.dr21_geometric_distances_gaia_dr2  (r_len)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_geometric_distances_gaia_dr2_r_lo_idx ON dbo.dr21_geometric_distances_gaia_dr2  (r_lo)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_glimpse_designation_idx ON dbo.dr21_glimpse  (designation)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_glimpse_tmass_cntr_idx ON dbo.dr21_glimpse  (tmass_cntr)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_glimpse_tmass_designation_idx ON dbo.dr21_glimpse  (tmass_designation)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_guvcat_fuv_mag_idx ON dbo.dr21_guvcat  (fuv_mag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_guvcat_nuv_mag_idx ON dbo.dr21_guvcat  (nuv_mag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_hecate_1_1_f_astrom_idx ON dbo.dr21_hecate_1_1  (f_astrom) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_hecate_1_1_id_2mass_idx ON dbo.dr21_hecate_1_1  (id_2mass) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_hecate_1_1_id_iras_idx ON dbo.dr21_hecate_1_1  (id_iras) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_hecate_1_1_id_ned_idx ON dbo.dr21_hecate_1_1  (id_ned) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_hecate_1_1_id_nedd_idx ON dbo.dr21_hecate_1_1  (id_nedd) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_hecate_1_1_objname_idx ON dbo.dr21_hecate_1_1  (objname) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_hecate_1_1_pa_idx ON dbo.dr21_hecate_1_1  (pa) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_hecate_1_1_pgc_idx ON dbo.dr21_hecate_1_1  (pgc) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_hecate_1_1_r1_idx ON dbo.dr21_hecate_1_1  (r1) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_hecate_1_1_r2_idx ON dbo.dr21_hecate_1_1  (r2) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_hecate_1_1_rflag_idx ON dbo.dr21_hecate_1_1  (rflag) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_hecate_1_1_rsource_idx ON dbo.dr21_hecate_1_1  (rsource) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_hecate_1_1_sdss_photid_idx ON dbo.dr21_hecate_1_1  (sdss_photid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_hecate_1_1_sdss_specid_idx ON dbo.dr21_hecate_1_1  (sdss_specid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_hole_holeid_idx ON dbo.dr21_hole  (holeid) ON [MINIDB];
GO


CREATE UNIQUE NONCLUSTERED INDEX dr21_hole_holeid_observatory_pk_idx ON dbo.dr21_hole  (holeid, observatory_pk) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_hole_observatory_pk_idx ON dbo.dr21_hole  (observatory_pk) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_lamost_dr6_obsid_idx ON dbo.dr21_lamost_dr6  (obsid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_lamost_dr6_source_id_idx ON dbo.dr21_lamost_dr6  (source_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr10_ebv_idx ON dbo.dr21_legacy_survey_dr10  (ebv)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr10_fiberflux_g_idx ON dbo.dr21_legacy_survey_dr10  (fiberflux_g)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr10_fiberflux_i_idx ON dbo.dr21_legacy_survey_dr10  (fiberflux_i)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr10_fiberflux_r_idx ON dbo.dr21_legacy_survey_dr10  (fiberflux_r)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr10_fiberflux_z_idx ON dbo.dr21_legacy_survey_dr10  (fiberflux_z)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr10_flux_g_idx ON dbo.dr21_legacy_survey_dr10  (flux_g)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr10_flux_i_idx ON dbo.dr21_legacy_survey_dr10  (flux_i)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr10_flux_r_idx ON dbo.dr21_legacy_survey_dr10  (flux_r)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr10_flux_w1_idx ON dbo.dr21_legacy_survey_dr10  (flux_w1)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr10_flux_z_idx ON dbo.dr21_legacy_survey_dr10  (flux_z)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr10_gaia_dr2_source_id_idx ON dbo.dr21_legacy_survey_dr10  (gaia_dr2_source_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr10_gaia_dr3_source_id_idx ON dbo.dr21_legacy_survey_dr10  (gaia_dr3_source_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr10_gaia_phot_bp_mean_mag_idx ON dbo.dr21_legacy_survey_dr10  (gaia_phot_bp_mean_mag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr10_gaia_phot_g_mean_mag_idx ON dbo.dr21_legacy_survey_dr10  (gaia_phot_g_mean_mag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr10_gaia_phot_rp_mean_mag_idx ON dbo.dr21_legacy_survey_dr10  (gaia_phot_rp_mean_mag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr10_maskbits_idx ON dbo.dr21_legacy_survey_dr10  (maskbits)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr10_nobs_g_idx ON dbo.dr21_legacy_survey_dr10  (nobs_g)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr10_nobs_i_idx ON dbo.dr21_legacy_survey_dr10  (nobs_i)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr10_nobs_r_idx ON dbo.dr21_legacy_survey_dr10  (nobs_r)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr10_nobs_z_idx ON dbo.dr21_legacy_survey_dr10  (nobs_z)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr10_parallax_idx ON dbo.dr21_legacy_survey_dr10  (parallax)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr10_ref_cat_idx ON dbo.dr21_legacy_survey_dr10  (ref_cat)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr10_ref_id_idx ON dbo.dr21_legacy_survey_dr10  (ref_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr10_shape_r_idx ON dbo.dr21_legacy_survey_dr10  (shape_r)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr10_shape_r_ivar_idx ON dbo.dr21_legacy_survey_dr10  (shape_r_ivar)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr10_survey_primary_idx ON dbo.dr21_legacy_survey_dr10  (survey_primary)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr10_type_idx ON dbo.dr21_legacy_survey_dr10  (type)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr8_fibertotflux_g_idx ON dbo.dr21_legacy_survey_dr8  (fibertotflux_g)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr8_fibertotflux_r_idx ON dbo.dr21_legacy_survey_dr8  (fibertotflux_r)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr8_fibertotflux_z_idx ON dbo.dr21_legacy_survey_dr8  (fibertotflux_z)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr8_flux_g_idx ON dbo.dr21_legacy_survey_dr8  (flux_g)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr8_flux_r_idx ON dbo.dr21_legacy_survey_dr8  (flux_r)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr8_flux_w1_idx ON dbo.dr21_legacy_survey_dr8  (flux_w1)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr8_flux_z_idx ON dbo.dr21_legacy_survey_dr8  (flux_z)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr8_gaia_phot_g_mean_mag_idx ON dbo.dr21_legacy_survey_dr8  (gaia_phot_g_mean_mag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr8_gaia_phot_g_mean_mag_idx1 ON dbo.dr21_legacy_survey_dr8  (gaia_phot_g_mean_mag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr8_gaia_phot_rp_mean_mag_idx ON dbo.dr21_legacy_survey_dr8  (gaia_phot_rp_mean_mag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr8_gaia_sourceid_idx ON dbo.dr21_legacy_survey_dr8  (gaia_sourceid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr8_maskbits_idx ON dbo.dr21_legacy_survey_dr8  (maskbits)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr8_nobs_g_idx ON dbo.dr21_legacy_survey_dr8  (nobs_g)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr8_nobs_r_idx ON dbo.dr21_legacy_survey_dr8  (nobs_r)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr8_nobs_z_idx ON dbo.dr21_legacy_survey_dr8  (nobs_z)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr8_parallax_idx ON dbo.dr21_legacy_survey_dr8  (parallax)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr8_ref_cat_idx ON dbo.dr21_legacy_survey_dr8  (ref_cat)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr8_ref_epoch_idx ON dbo.dr21_legacy_survey_dr8  (ref_epoch)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_legacy_survey_dr8_ref_id_idx ON dbo.dr21_legacy_survey_dr8  (ref_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_magnitude_carton_to_target_pk_idx ON dbo.dr21_magnitude  (carton_to_target_pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_magnitude_h_idx ON dbo.dr21_magnitude  (h)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mangadapall_daptype_idx ON dbo.dr21_mangadapall  (daptype) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mangadapall_mangaid_idx ON dbo.dr21_mangadapall  (mangaid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mangadapall_nsa_z_idx ON dbo.dr21_mangadapall  (nsa_z) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mangadapall_plate_idx ON dbo.dr21_mangadapall  (plate) ON [MINIDB];
GO


CREATE UNIQUE NONCLUSTERED INDEX dr21_mangadapall_plateifu_daptype_idx ON dbo.dr21_mangadapall  (plateifu, daptype) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mangadrpall_ifudsgn_idx ON dbo.dr21_mangadrpall  (ifudsgn) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mangadrpall_mangaid_idx ON dbo.dr21_mangadrpall  (mangaid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mangadrpall_nsa_z_idx ON dbo.dr21_mangadrpall  (nsa_z) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mangadrpall_plate_idx ON dbo.dr21_mangadrpall  (plate) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mangatarget_nsa_iauname_idx ON dbo.dr21_mangatarget  (nsa_iauname) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mangatarget_nsa_nsaid_idx ON dbo.dr21_mangatarget  (nsa_nsaid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mangatarget_nsa_pid_idx ON dbo.dr21_mangatarget  (nsa_pid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mangatarget_nsa_z_idx ON dbo.dr21_mangatarget  (nsa_z) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_marvels_dr11_star_gsc_name_idx ON dbo.dr21_marvels_dr11_star  (gsc_name) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_marvels_dr11_star_hip_name_idx ON dbo.dr21_marvels_dr11_star  (hip_name) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_marvels_dr11_star_plate_idx ON dbo.dr21_marvels_dr11_star  (plate) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_marvels_dr11_star_twomass_designation_idx ON dbo.dr21_marvels_dr11_star  (twomass_designation) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_marvels_dr11_star_twomass_name_idx ON dbo.dr21_marvels_dr11_star  (twomass_name) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_marvels_dr11_star_tyc_name_idx ON dbo.dr21_marvels_dr11_star  (tyc_name) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_marvels_dr11_star_tycho2_designation_idx ON dbo.dr21_marvels_dr11_star  (tycho2_designation) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_marvels_dr12_star_gsc_name_idx ON dbo.dr21_marvels_dr12_star  (gsc_name) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_marvels_dr12_star_hip_name_idx ON dbo.dr21_marvels_dr12_star  (hip_name) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_marvels_dr12_star_plate_idx ON dbo.dr21_marvels_dr12_star  (plate) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_marvels_dr12_star_starname_idx ON dbo.dr21_marvels_dr12_star  (starname) ON [MINIDB];
GO


CREATE UNIQUE NONCLUSTERED INDEX dr21_marvels_dr12_star_starname_plate_idx ON dbo.dr21_marvels_dr12_star  (starname, plate) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_marvels_dr12_star_twomass_designation_idx ON dbo.dr21_marvels_dr12_star  (twomass_designation) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_marvels_dr12_star_twomass_name_idx ON dbo.dr21_marvels_dr12_star  (twomass_name) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_marvels_dr12_star_tyc_name_idx ON dbo.dr21_marvels_dr12_star  (tyc_name) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_marvels_dr12_star_tycho2_designation_idx ON dbo.dr21_marvels_dr12_star  (tycho2_designation) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodstars_drpver_idx ON dbo.dr21_mastar_goodstars  (drpver) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodstars_epoch_idx ON dbo.dr21_mastar_goodstars  (epoch) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodstars_input_alpha_m_idx ON dbo.dr21_mastar_goodstars  (input_alpha_m) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodstars_input_fe_h_idx ON dbo.dr21_mastar_goodstars  (input_fe_h) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodstars_input_logg_idx ON dbo.dr21_mastar_goodstars  (input_logg) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodstars_input_teff_idx ON dbo.dr21_mastar_goodstars  (input_teff) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodstars_maxmjd_idx ON dbo.dr21_mastar_goodstars  (maxmjd) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodstars_minmjd_idx ON dbo.dr21_mastar_goodstars  (minmjd) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodstars_mngtarg2_idx ON dbo.dr21_mastar_goodstars  (mngtarg2) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodstars_mprocver_idx ON dbo.dr21_mastar_goodstars  (mprocver) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodstars_nplates_idx ON dbo.dr21_mastar_goodstars  (nplates) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodstars_nvisits_idx ON dbo.dr21_mastar_goodstars  (nvisits) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodstars_photocat_idx ON dbo.dr21_mastar_goodstars  (photocat) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodvisits_coord_source_idx ON dbo.dr21_mastar_goodvisits  (coord_source) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodvisits_drpver_idx ON dbo.dr21_mastar_goodvisits  (drpver) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodvisits_epoch_idx ON dbo.dr21_mastar_goodvisits  (epoch) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodvisits_exptime_idx ON dbo.dr21_mastar_goodvisits  (exptime) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodvisits_heliov_idx ON dbo.dr21_mastar_goodvisits  (heliov) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodvisits_heliov_visit_idx ON dbo.dr21_mastar_goodvisits  (heliov_visit) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodvisits_ifudesign_idx ON dbo.dr21_mastar_goodvisits  (ifudesign) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodvisits_mangaid_idx ON dbo.dr21_mastar_goodvisits  (mangaid) ON [MINIDB];
GO


CREATE UNIQUE NONCLUSTERED INDEX dr21_mastar_goodvisits_mangaid_plate_mjd_idx ON dbo.dr21_mastar_goodvisits  (mangaid, plate, mjd) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodvisits_mjd_idx ON dbo.dr21_mastar_goodvisits  (mjd) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodvisits_mjdqual_idx ON dbo.dr21_mastar_goodvisits  (mjdqual) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodvisits_mngtarg2_idx ON dbo.dr21_mastar_goodvisits  (mngtarg2) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodvisits_mprocver_idx ON dbo.dr21_mastar_goodvisits  (mprocver) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodvisits_nexp_used_idx ON dbo.dr21_mastar_goodvisits  (nexp_used) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodvisits_nexp_visit_idx ON dbo.dr21_mastar_goodvisits  (nexp_visit) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodvisits_nvelgood_idx ON dbo.dr21_mastar_goodvisits  (nvelgood) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodvisits_photocat_idx ON dbo.dr21_mastar_goodvisits  (photocat) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mastar_goodvisits_plate_idx ON dbo.dr21_mastar_goodvisits  (plate) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_milliquas_7_7_b_idx ON dbo.dr21_milliquas_7_7  (b)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_milliquas_7_7_bmag_idx ON dbo.dr21_milliquas_7_7  (bmag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_milliquas_7_7_name_idx ON dbo.dr21_milliquas_7_7  (name)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_milliquas_7_7_qpct_idx ON dbo.dr21_milliquas_7_7  (qpct)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_milliquas_7_7_r_idx ON dbo.dr21_milliquas_7_7  (r)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_milliquas_7_7_rmag_idx ON dbo.dr21_milliquas_7_7  (rmag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_milliquas_7_7_rname_idx ON dbo.dr21_milliquas_7_7  (rname)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_milliquas_7_7_rxpct_idx ON dbo.dr21_milliquas_7_7  (rxpct)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_milliquas_7_7_type_idx ON dbo.dr21_milliquas_7_7  (type)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_milliquas_7_7_xname_idx ON dbo.dr21_milliquas_7_7  (xname)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_milliquas_7_7_z_idx ON dbo.dr21_milliquas_7_7  (z)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mipsgal_glat_idx ON dbo.dr21_mipsgal  (glat) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mipsgal_glimpse_idx ON dbo.dr21_mipsgal  (glimpse) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mipsgal_glon_idx ON dbo.dr21_mipsgal  (glon) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mipsgal_hmag_idx ON dbo.dr21_mipsgal  (hmag) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mipsgal_twomass_name_idx ON dbo.dr21_mipsgal  (twomass_name) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_mwm_tess_ob_h_mag_idx ON dbo.dr21_mwm_tess_ob  (h_mag) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_opsdb_apo_camera_frame_exposure_pk_idx ON dbo.dr21_opsdb_apo_camera_frame  (exposure_pk) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_opsdb_apo_configuration_design_id_idx ON dbo.dr21_opsdb_apo_configuration  (design_id) ON [MINIDB];
GO


CREATE UNIQUE NONCLUSTERED INDEX dr21_opsdb_apo_design_to_status_design_id_idx ON dbo.dr21_opsdb_apo_design_to_status  (design_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_opsdb_apo_exposure_configuration_id_idx ON dbo.dr21_opsdb_apo_exposure  (configuration_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_opsdb_apo_exposure_start_time_idx ON dbo.dr21_opsdb_apo_exposure  (start_time) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_opsdb_lco_camera_frame_exposure_pk_idx ON dbo.dr21_opsdb_lco_camera_frame  (exposure_pk) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_opsdb_lco_configuration_design_id_idx ON dbo.dr21_opsdb_lco_configuration  (design_id) ON [MINIDB];
GO


CREATE UNIQUE NONCLUSTERED INDEX dr21_opsdb_lco_design_to_status_design_id_idx ON dbo.dr21_opsdb_lco_design_to_status  (design_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_opsdb_lco_exposure_configuration_id_idx ON dbo.dr21_opsdb_lco_exposure  (configuration_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_opsdb_lco_exposure_start_time_idx ON dbo.dr21_opsdb_lco_exposure  (start_time) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_panstarrs1_extid_hi_lo_idx ON dbo.dr21_panstarrs1  (extid_hi_lo)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_panstarrs1_flags_idx ON dbo.dr21_panstarrs1  (flags)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_panstarrs1_g_flags_idx ON dbo.dr21_panstarrs1  (g_flags)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_panstarrs1_g_stk_psf_flux_idx ON dbo.dr21_panstarrs1  (g_stk_psf_flux)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_panstarrs1_i_flags_idx ON dbo.dr21_panstarrs1  (i_flags)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_panstarrs1_i_stk_psf_flux_idx ON dbo.dr21_panstarrs1  (i_stk_psf_flux)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_panstarrs1_r_flags_idx ON dbo.dr21_panstarrs1  (r_flags)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_panstarrs1_r_stk_psf_flux_idx ON dbo.dr21_panstarrs1  (r_stk_psf_flux)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_panstarrs1_stargal_idx ON dbo.dr21_panstarrs1  (stargal)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_panstarrs1_z_flags_idx ON dbo.dr21_panstarrs1  (z_flags)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_panstarrs1_z_stk_psf_flux_idx ON dbo.dr21_panstarrs1  (z_stk_psf_flux)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_rave_dr6_gauguin_madera_al_h_chisq_gauguin_idx ON dbo.dr21_rave_dr6_gauguin_madera  (al_h_chisq_gauguin) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_rave_dr6_gauguin_madera_al_h_error_gauguin_idx ON dbo.dr21_rave_dr6_gauguin_madera  (al_h_error_gauguin) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_rave_dr6_gauguin_madera_al_h_gauguin_idx ON dbo.dr21_rave_dr6_gauguin_madera  (al_h_gauguin) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_rave_dr6_gauguin_madera_al_h_nl_gauguin_idx ON dbo.dr21_rave_dr6_gauguin_madera  (al_h_nl_gauguin) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_rave_dr6_gauguin_madera_alpha_fe_chisq_gauguin_idx ON dbo.dr21_rave_dr6_gauguin_madera  (alpha_fe_chisq_gauguin) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_rave_dr6_gauguin_madera_alpha_fe_error_gauguin_idx ON dbo.dr21_rave_dr6_gauguin_madera  (alpha_fe_error_gauguin) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_rave_dr6_gauguin_madera_alpha_fe_gauguin_idx ON dbo.dr21_rave_dr6_gauguin_madera  (alpha_fe_gauguin) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_rave_dr6_gauguin_madera_fe_h_chisq_gauguin_idx ON dbo.dr21_rave_dr6_gauguin_madera  (fe_h_chisq_gauguin) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_rave_dr6_gauguin_madera_fe_h_error_gauguin_idx ON dbo.dr21_rave_dr6_gauguin_madera  (fe_h_error_gauguin) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_rave_dr6_gauguin_madera_fe_h_gauguin_idx ON dbo.dr21_rave_dr6_gauguin_madera  (fe_h_gauguin) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_rave_dr6_gauguin_madera_fe_h_nl_gauguin_idx ON dbo.dr21_rave_dr6_gauguin_madera  (fe_h_nl_gauguin) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_rave_dr6_gauguin_madera_n_elements_gauguin_idx ON dbo.dr21_rave_dr6_gauguin_madera  (n_elements_gauguin) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_rave_dr6_gauguin_madera_ni_h_chisq_gauguin_idx ON dbo.dr21_rave_dr6_gauguin_madera  (ni_h_chisq_gauguin) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_rave_dr6_gauguin_madera_ni_h_error_gauguin_idx ON dbo.dr21_rave_dr6_gauguin_madera  (ni_h_error_gauguin) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_rave_dr6_gauguin_madera_ni_h_gauguin_idx ON dbo.dr21_rave_dr6_gauguin_madera  (ni_h_gauguin) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_rave_dr6_gauguin_madera_ni_h_nl_gauguin_idx ON dbo.dr21_rave_dr6_gauguin_madera  (ni_h_nl_gauguin) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_rave_dr6_gauguin_madera_rave_obs_id_idx ON dbo.dr21_rave_dr6_gauguin_madera  (rave_obs_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_rave_dr6_xgaiae3_gaiae3_idx ON dbo.dr21_rave_dr6_xgaiae3  (gaiae3) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_revised_magnitude_carton_to_target_pk_idx ON dbo.dr21_revised_magnitude  (carton_to_target_pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_revised_magnitude_h_idx ON dbo.dr21_revised_magnitude  (h)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sagitta_av_idx ON dbo.dr21_sagitta  (av) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sagitta_edr3_age_idx ON dbo.dr21_sagitta_edr3  (age) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sagitta_edr3_age_std_idx ON dbo.dr21_sagitta_edr3  (age_std) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sagitta_edr3_av_idx ON dbo.dr21_sagitta_edr3  (av) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sagitta_edr3_av_std_idx ON dbo.dr21_sagitta_edr3  (av_std) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sagitta_edr3_pms_idx ON dbo.dr21_sagitta_edr3  (pms) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sagitta_edr3_pms_std_idx ON dbo.dr21_sagitta_edr3  (pms_std) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sagitta_yso_idx ON dbo.dr21_sagitta  (yso) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sagitta_yso_std_idx ON dbo.dr21_sagitta  (yso_std) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_apogeeallstarmerge_r13_h_idx ON dbo.dr21_sdss_apogeeallstarmerge_r13  (h) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_apogeeallstarmerge_r13_j_idx ON dbo.dr21_sdss_apogeeallstarmerge_r13  (j) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_apogeeallstarmerge_r13_k_idx ON dbo.dr21_sdss_apogeeallstarmerge_r13  (k) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr13_photoobj_primary_objid_idx ON dbo.dr21_sdss_dr13_photoobj_primary  (objid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr16_qso_fiberid_idx ON dbo.dr21_sdss_dr16_qso  (fiberid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr16_qso_mjd_idx ON dbo.dr21_sdss_dr16_qso  (mjd) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr16_qso_mjd_plate_fiberid_idx ON dbo.dr21_sdss_dr16_qso  (mjd, plate, fiberid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr16_qso_plate_idx ON dbo.dr21_sdss_dr16_qso  (plate) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr16_specobj_bestobjid_idx ON dbo.dr21_sdss_dr16_specobj  (bestobjid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr16_specobj_fiberid_idx ON dbo.dr21_sdss_dr16_specobj  (fiberid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr16_specobj_fluxobjid_idx ON dbo.dr21_sdss_dr16_specobj  (fluxobjid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr16_specobj_mjd_idx ON dbo.dr21_sdss_dr16_specobj  (mjd)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE UNIQUE NONCLUSTERED INDEX dr21_sdss_dr16_specobj_mjd_plate_fiberid_idx ON dbo.dr21_sdss_dr16_specobj  (mjd, plate, fiberid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE UNIQUE NONCLUSTERED INDEX dr21_sdss_dr16_specobj_plate_fiberid_mjd_idx ON dbo.dr21_sdss_dr16_specobj  (plate, fiberid, mjd)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr16_specobj_plate_idx ON dbo.dr21_sdss_dr16_specobj  (plate)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr16_specobj_run2d_idx ON dbo.dr21_sdss_dr16_specobj  (run2d)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr16_specobj_scienceprimary_idx ON dbo.dr21_sdss_dr16_specobj  (scienceprimary)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr16_specobj_snmedian_idx ON dbo.dr21_sdss_dr16_specobj  (snmedian)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr16_specobj_targetobjid_idx ON dbo.dr21_sdss_dr16_specobj  (targetobjid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr16_specobj_z_idx ON dbo.dr21_sdss_dr16_specobj  (z)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr16_specobj_zerr_idx ON dbo.dr21_sdss_dr16_specobj  (zerr)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr16_specobj_zwarning_idx ON dbo.dr21_sdss_dr16_specobj  (zwarning)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr17_apogee_allstarmerge_gaia_source_id_idx ON dbo.dr21_sdss_dr17_apogee_allstarmerge  (gaia_source_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr17_specobj_bestobjid_idx ON dbo.dr21_sdss_dr17_specobj  (bestobjid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr17_specobj_bestobjid_idx1 ON dbo.dr21_sdss_dr17_specobj  (bestobjid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr17_specobj_fiberid_idx ON dbo.dr21_sdss_dr17_specobj  (fiberid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr17_specobj_fluxobjid_idx ON dbo.dr21_sdss_dr17_specobj  (fluxobjid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr17_specobj_mjd_idx ON dbo.dr21_sdss_dr17_specobj  (mjd)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr17_specobj_mjd_plate_fiberid_idx ON dbo.dr21_sdss_dr17_specobj  (mjd, plate, fiberid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr17_specobj_mjd_plate_fiberid_run2d_idx ON dbo.dr21_sdss_dr17_specobj  (mjd, plate, fiberid, run2d)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr17_specobj_plateid_idx ON dbo.dr21_sdss_dr17_specobj  (plateid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr17_specobj_run2d_idx ON dbo.dr21_sdss_dr17_specobj  (run2d)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr17_specobj_targetobjid_idx ON dbo.dr21_sdss_dr17_specobj  (targetobjid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr19p_speclite_bestobjid_idx ON dbo.dr21_sdss_dr19p_speclite  (bestobjid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr19p_speclite_catalogid_idx ON dbo.dr21_sdss_dr19p_speclite  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr19p_speclite_mjd_idx ON dbo.dr21_sdss_dr19p_speclite  (mjd)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE UNIQUE NONCLUSTERED INDEX dr21_sdss_dr19p_speclite_mjd_plate_fiberid_idx ON dbo.dr21_sdss_dr19p_speclite  (mjd, plate, fiberid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr19p_speclite_plate_mjd_fiberid_idx ON dbo.dr21_sdss_dr19p_speclite  (plate, mjd, fiberid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr19p_speclite_sn_median_all_idx ON dbo.dr21_sdss_dr19p_speclite  (sn_median_all)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr19p_speclite_z_err_idx ON dbo.dr21_sdss_dr19p_speclite  (z_err)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr19p_speclite_z_idx ON dbo.dr21_sdss_dr19p_speclite  (z)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_dr19p_speclite_zwarning_idx ON dbo.dr21_sdss_dr19p_speclite  (zwarning)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_flat_catalogid_idx ON dbo.dr21_sdss_id_flat  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_flat_dec_catalogid_idx ON dbo.dr21_sdss_id_flat  (dec_catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_flat_dec_sdss_id_idx ON dbo.dr21_sdss_id_flat  (dec_sdss_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_flat_n_associated_idx ON dbo.dr21_sdss_id_flat  (n_associated)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_flat_ra_catalogid_idx ON dbo.dr21_sdss_id_flat  (ra_catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE UNIQUE NONCLUSTERED INDEX dr21_sdss_id_flat_sdss_id_catalogid_idx ON dbo.dr21_sdss_id_flat  (sdss_id, catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_flat_sdss_id_idx ON dbo.dr21_sdss_id_flat  (sdss_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_stacked_catalogid21_idx ON dbo.dr21_sdss_id_stacked  (catalogid21)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_stacked_catalogid25_idx ON dbo.dr21_sdss_id_stacked  (catalogid25)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_stacked_catalogid31_idx ON dbo.dr21_sdss_id_stacked  (catalogid31)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_allstar_dr17_synspec_rev1__apstar_i_idx ON dbo.dr21_sdss_id_to_catalog  (allstar_dr17_synspec_rev1__apstar_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_allwise__cntr_idx ON dbo.dr21_sdss_id_to_catalog  (allwise__cntr)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_apoglimpse__designation_idx ON dbo.dr21_sdss_id_to_catalog  (apoglimpse__designation)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_bhm_rm_v0_2__pk_idx ON dbo.dr21_sdss_id_to_catalog  (bhm_rm_v0_2__pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_bhm_rm_v0__pk_idx ON dbo.dr21_sdss_id_to_catalog  (bhm_rm_v0__pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_catalogid_idx ON dbo.dr21_sdss_id_to_catalog  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_catwise2020__source_id_idx ON dbo.dr21_sdss_id_to_catalog  (catwise2020__source_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_catwise__source_id_idx ON dbo.dr21_sdss_id_to_catalog  (catwise__source_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_deep_glimpse__designation_idx ON dbo.dr21_sdss_id_to_catalog  (deep_glimpse__designation)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_gaia_dr2_source__source_id_idx ON dbo.dr21_sdss_id_to_catalog  (gaia_dr2_source__source_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_gaia_dr3_source__source_id_idx ON dbo.dr21_sdss_id_to_catalog  (gaia_dr3_source__source_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_glimpse__pk_idx ON dbo.dr21_sdss_id_to_catalog  (glimpse__pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_glimpse_proper__designation_idx ON dbo.dr21_sdss_id_to_catalog  (glimpse_proper__designation)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_guvcat__objid_idx ON dbo.dr21_sdss_id_to_catalog  (guvcat__objid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_legacy_survey_dr10__ls_id_idx ON dbo.dr21_sdss_id_to_catalog  (legacy_survey_dr10__ls_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_legacy_survey_dr8__ls_id_idx ON dbo.dr21_sdss_id_to_catalog  (legacy_survey_dr8__ls_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_mangatarget__mangaid_idx ON dbo.dr21_sdss_id_to_catalog  (mangatarget__mangaid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_marvels_dr11_star__starname_idx ON dbo.dr21_sdss_id_to_catalog  (marvels_dr11_star__starname)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_marvels_dr12_star__pk_idx ON dbo.dr21_sdss_id_to_catalog  (marvels_dr12_star__pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_mastar_goodstars__mangaid_idx ON dbo.dr21_sdss_id_to_catalog  (mastar_goodstars__mangaid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_panstarrs1__catid_objid_idx ON dbo.dr21_sdss_id_to_catalog  (panstarrs1__catid_objid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_pk_idx ON dbo.dr21_sdss_id_to_catalog  (pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_ps1_g18__objid_idx ON dbo.dr21_sdss_id_to_catalog  (ps1_g18__objid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_sdss_dr13_photoobj__objid_idx ON dbo.dr21_sdss_id_to_catalog  (sdss_dr13_photoobj__objid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_sdss_dr17_specobj__specobjid_idx ON dbo.dr21_sdss_id_to_catalog  (sdss_dr17_specobj__specobjid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_sdss_dr19p_speclite__pk_idx ON dbo.dr21_sdss_id_to_catalog  (sdss_dr19p_speclite__pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_sdss_id_idx ON dbo.dr21_sdss_id_to_catalog  (sdss_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_skymapper_dr1_1__object_id_idx ON dbo.dr21_sdss_id_to_catalog  (skymapper_dr1_1__object_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_skymapper_dr2__object_id_idx ON dbo.dr21_sdss_id_to_catalog  (skymapper_dr2__object_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_supercosmos__objid_idx ON dbo.dr21_sdss_id_to_catalog  (supercosmos__objid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_tic_v8__id_idx ON dbo.dr21_sdss_id_to_catalog  (tic_v8__id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_twomass_psc__pts_key_idx ON dbo.dr21_sdss_id_to_catalog  (twomass_psc__pts_key)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_tycho2__designation_idx ON dbo.dr21_sdss_id_to_catalog  (tycho2__designation)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_unwise__unwise_objid_idx ON dbo.dr21_sdss_id_to_catalog  (unwise__unwise_objid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_version_id_idx ON dbo.dr21_sdss_id_to_catalog  (version_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdss_id_to_catalog_virac2__sourceid_idx ON dbo.dr21_sdss_id_to_catalog  (virac2__sourceid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_boss_conflist_designid_idx ON dbo.dr21_sdssv_boss_conflist  (designid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_boss_conflist_mjd_idx ON dbo.dr21_sdssv_boss_conflist  (mjd) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_boss_conflist_plate_idx ON dbo.dr21_sdssv_boss_conflist  (plate) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_boss_conflist_plate_mjd_idx ON dbo.dr21_sdssv_boss_conflist  (plate, mjd) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_boss_conflist_platesn2_idx ON dbo.dr21_sdssv_boss_conflist  (platesn2) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_boss_conflist_programname_idx ON dbo.dr21_sdssv_boss_conflist  (programname) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_boss_conflist_sn2_g1_idx ON dbo.dr21_sdssv_boss_conflist  (sn2_g1) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_boss_conflist_sn2_i1_idx ON dbo.dr21_sdssv_boss_conflist  (sn2_i1) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_boss_conflist_sn2_r1_idx ON dbo.dr21_sdssv_boss_conflist  (sn2_r1) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_boss_spall_catalogid_idx ON dbo.dr21_sdssv_boss_spall  (catalogid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_boss_spall_fiberid_idx ON dbo.dr21_sdssv_boss_spall  (fiberid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_boss_spall_firstcarton_idx ON dbo.dr21_sdssv_boss_spall  (firstcarton) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_boss_spall_mjd_idx ON dbo.dr21_sdssv_boss_spall  (mjd) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_boss_spall_plate_idx ON dbo.dr21_sdssv_boss_spall  (plate) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_boss_spall_plate_mjd_fiberid_idx ON dbo.dr21_sdssv_boss_spall  (plate, mjd, fiberid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_boss_spall_plate_mjd_idx ON dbo.dr21_sdssv_boss_spall  (plate, mjd) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_boss_spall_programname_idx ON dbo.dr21_sdssv_boss_spall  (programname) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_boss_spall_sn_median_all_idx ON dbo.dr21_sdssv_boss_spall  (sn_median_all) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_boss_spall_specprimary_idx ON dbo.dr21_sdssv_boss_spall  (specprimary) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_boss_spall_z_err_idx ON dbo.dr21_sdssv_boss_spall  (z_err) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_boss_spall_zwarning_idx ON dbo.dr21_sdssv_boss_spall  (zwarning) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_plateholes_block_idx ON dbo.dr21_sdssv_plateholes  (block) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_plateholes_catalogid_idx ON dbo.dr21_sdssv_plateholes  (catalogid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_plateholes_fiberid_idx ON dbo.dr21_sdssv_plateholes  (fiberid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_plateholes_firstcarton_idx ON dbo.dr21_sdssv_plateholes  (firstcarton) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_plateholes_holetype_idx ON dbo.dr21_sdssv_plateholes  (holetype) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_plateholes_meta_defaultsurveymode_idx ON dbo.dr21_sdssv_plateholes_meta  (defaultsurveymode) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_plateholes_meta_designid_idx ON dbo.dr21_sdssv_plateholes_meta  (designid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_plateholes_meta_isvalid_idx ON dbo.dr21_sdssv_plateholes_meta  (isvalid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_plateholes_meta_locationid_idx ON dbo.dr21_sdssv_plateholes_meta  (locationid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_plateholes_meta_plateid_idx ON dbo.dr21_sdssv_plateholes_meta  (plateid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_plateholes_meta_programname_idx ON dbo.dr21_sdssv_plateholes_meta  (programname) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_plateholes_sdssv_apogee_target0_idx ON dbo.dr21_sdssv_plateholes  (sdssv_apogee_target0) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_plateholes_sdssv_boss_target0_idx ON dbo.dr21_sdssv_plateholes  (sdssv_boss_target0) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_plateholes_sourcetype_idx ON dbo.dr21_sdssv_plateholes  (sourcetype) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_plateholes_targettype_idx ON dbo.dr21_sdssv_plateholes  (targettype) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_sdssv_plateholes_yanny_uid_idx ON dbo.dr21_sdssv_plateholes  (yanny_uid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skies_v1_down_pix_idx ON dbo.dr21_skies_v1  (down_pix)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skies_v1_mag_neighbour_gaia_idx ON dbo.dr21_skies_v1  (mag_neighbour_gaia)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skies_v1_mag_neighbour_ls8_idx ON dbo.dr21_skies_v1  (mag_neighbour_ls8)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skies_v1_mag_neighbour_tmass_idx ON dbo.dr21_skies_v1  (mag_neighbour_tmass)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skies_v1_mag_neighbour_tmass_xsc_idx ON dbo.dr21_skies_v1  (mag_neighbour_tmass_xsc)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skies_v1_mag_neighbour_tycho2_idx ON dbo.dr21_skies_v1  (mag_neighbour_tycho2)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skies_v1_sep_neighbour_gaia_idx ON dbo.dr21_skies_v1  (sep_neighbour_gaia)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skies_v1_sep_neighbour_ls8_idx ON dbo.dr21_skies_v1  (sep_neighbour_ls8)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skies_v1_sep_neighbour_tmass_idx ON dbo.dr21_skies_v1  (sep_neighbour_tmass)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skies_v1_sep_neighbour_tmass_xsc_idx ON dbo.dr21_skies_v1  (sep_neighbour_tmass_xsc)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skies_v1_sep_neighbour_tycho2_idx ON dbo.dr21_skies_v1  (sep_neighbour_tycho2)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skies_v1_tile_32_idx ON dbo.dr21_skies_v1  (tile_32)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skies_v2_down_pix_idx ON dbo.dr21_skies_v2  (down_pix)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skies_v2_mag_neighbour_gaia_idx ON dbo.dr21_skies_v2  (mag_neighbour_gaia)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skies_v2_mag_neighbour_ls8_idx ON dbo.dr21_skies_v2  (mag_neighbour_ls8)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skies_v2_mag_neighbour_ps1dr2_idx ON dbo.dr21_skies_v2  (mag_neighbour_ps1dr2)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skies_v2_mag_neighbour_tmass_idx ON dbo.dr21_skies_v2  (mag_neighbour_tmass)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skies_v2_mag_neighbour_tycho2_idx ON dbo.dr21_skies_v2  (mag_neighbour_tycho2)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skies_v2_sep_neighbour_gaia_idx ON dbo.dr21_skies_v2  (sep_neighbour_gaia)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skies_v2_sep_neighbour_ls8_idx ON dbo.dr21_skies_v2  (sep_neighbour_ls8)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skies_v2_sep_neighbour_ps1dr2_idx ON dbo.dr21_skies_v2  (sep_neighbour_ps1dr2)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skies_v2_sep_neighbour_tmass_idx ON dbo.dr21_skies_v2  (sep_neighbour_tmass)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skies_v2_sep_neighbour_tmass_xsc_idx ON dbo.dr21_skies_v2  (sep_neighbour_tmass_xsc)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skies_v2_sep_neighbour_tycho2_idx ON dbo.dr21_skies_v2  (sep_neighbour_tycho2)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skies_v2_tile_32_idx ON dbo.dr21_skies_v2  (tile_32)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skymapper_dr2_allwise_cntr_idx ON dbo.dr21_skymapper_dr2  (allwise_cntr)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skymapper_dr2_flags_psf_idx ON dbo.dr21_skymapper_dr2  (flags_psf)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skymapper_dr2_g_psf_idx ON dbo.dr21_skymapper_dr2  (g_psf)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skymapper_dr2_gaia_dr2_id1_idx ON dbo.dr21_skymapper_dr2  (gaia_dr2_id1)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skymapper_dr2_gaia_dr2_id2_idx ON dbo.dr21_skymapper_dr2  (gaia_dr2_id2)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skymapper_dr2_i_psf_idx ON dbo.dr21_skymapper_dr2  (i_psf)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skymapper_dr2_nimaflags_idx ON dbo.dr21_skymapper_dr2  (nimaflags)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skymapper_dr2_r_psf_idx ON dbo.dr21_skymapper_dr2  (r_psf)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skymapper_dr2_smss_j_idx ON dbo.dr21_skymapper_dr2  (smss_j)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skymapper_dr2_z_psf_idx ON dbo.dr21_skymapper_dr2  (z_psf)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skymapper_gaia_feh_idx ON dbo.dr21_skymapper_gaia  (feh)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skymapper_gaia_gaia_source_id_idx ON dbo.dr21_skymapper_gaia  (gaia_source_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_skymapper_gaia_teff_idx ON dbo.dr21_skymapper_gaia  (teff)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_supercosmos_classb_idx ON dbo.dr21_supercosmos  (classb)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_supercosmos_classi_idx ON dbo.dr21_supercosmos  (classi)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_supercosmos_classmagb_idx ON dbo.dr21_supercosmos  (classmagb)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_supercosmos_classmagi_idx ON dbo.dr21_supercosmos  (classmagi)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_supercosmos_classmagr1_idx ON dbo.dr21_supercosmos  (classmagr1)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_supercosmos_classmagr2_idx ON dbo.dr21_supercosmos  (classmagr2)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_supercosmos_classr1_idx ON dbo.dr21_supercosmos  (classr1)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_supercosmos_classr2_idx ON dbo.dr21_supercosmos  (classr2)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_target_catalogid_idx ON dbo.dr21_target  (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE UNIQUE NONCLUSTERED INDEX dr21_targetdb_version_plan_idx ON dbo.dr21_targetdb_version  (planname) ON [MINIDB];
GO


CREATE UNIQUE NONCLUSTERED INDEX dr21_targeting_generation_label_idx ON dbo.dr21_targeting_generation  (label) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_targeting_generation_to_carton_carton_pk_idx ON dbo.dr21_targeting_generation_to_carton  (carton_pk) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_targeting_generation_to_carton_generation_pk_idx ON dbo.dr21_targeting_generation_to_carton  (generation_pk) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_targeting_generation_to_version_generation_pk_idx ON dbo.dr21_targeting_generation_to_version  (generation_pk) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_targeting_generation_to_version_version_pk_idx ON dbo.dr21_targeting_generation_to_version  (version_pk) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tess_toi_ticid_idx ON dbo.dr21_tess_toi  (ticid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tess_toi_v05_ctoi_idx ON dbo.dr21_tess_toi_v05  (ctoi) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tess_toi_v05_num_sectors_idx ON dbo.dr21_tess_toi_v05  (num_sectors) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tess_toi_v05_target_type_idx ON dbo.dr21_tess_toi_v05  (target_type) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tess_toi_v05_tess_disposition_idx ON dbo.dr21_tess_toi_v05  (tess_disposition) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tess_toi_v05_tfopwg_disposition_idx ON dbo.dr21_tess_toi_v05  (tfopwg_disposition) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tess_toi_v05_ticid_idx ON dbo.dr21_tess_toi_v05  (ticid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tess_toi_v05_toi_idx ON dbo.dr21_tess_toi_v05  (toi) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tess_toi_v05_user_disposition_idx ON dbo.dr21_tess_toi_v05  (user_disposition) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tess_toi_v1_ctoi_idx ON dbo.dr21_tess_toi_v1  (ctoi) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tess_toi_v1_num_sectors_idx ON dbo.dr21_tess_toi_v1  (num_sectors) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tess_toi_v1_target_type_idx ON dbo.dr21_tess_toi_v1  (target_type) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tess_toi_v1_tess_disposition_idx ON dbo.dr21_tess_toi_v1  (tess_disposition) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tess_toi_v1_tfopwg_disposition_idx ON dbo.dr21_tess_toi_v1  (tfopwg_disposition) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tess_toi_v1_ticid_idx ON dbo.dr21_tess_toi_v1  (ticid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tess_toi_v1_toi_idx ON dbo.dr21_tess_toi_v1  (toi) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tess_toi_v1_user_disposition_idx ON dbo.dr21_tess_toi_v1  (user_disposition) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tic_v8_allwise_idx ON dbo.dr21_tic_v8  (allwise)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tic_v8_gaia_int_idx ON dbo.dr21_tic_v8  (gaia_int)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tic_v8_gaiamag_idx ON dbo.dr21_tic_v8  (gaiamag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tic_v8_hmag_idx ON dbo.dr21_tic_v8  (hmag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tic_v8_kic_idx ON dbo.dr21_tic_v8  (kic)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tic_v8_logg_idx ON dbo.dr21_tic_v8  (logg)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tic_v8_objtype_idx ON dbo.dr21_tic_v8  (objtype)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tic_v8_plx_idx ON dbo.dr21_tic_v8  (plx)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tic_v8_posflag_idx ON dbo.dr21_tic_v8  (posflag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tic_v8_sdss_idx ON dbo.dr21_tic_v8  (sdss)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tic_v8_teff_idx ON dbo.dr21_tic_v8  (teff)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tic_v8_tmag_idx ON dbo.dr21_tic_v8  (tmag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tic_v8_twomass_psc_idx ON dbo.dr21_tic_v8  (twomass_psc)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tic_v8_twomass_psc_pts_key_idx ON dbo.dr21_tic_v8  (twomass_psc_pts_key)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tic_v8_tycho2_tycid_idx ON dbo.dr21_tic_v8  (tycho2_tycid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_too_target_catalogid_idx ON dbo.dr21_too_target  (catalogid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_too_target_gaia_dr3_source_id_idx ON dbo.dr21_too_target  (gaia_dr3_source_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_too_target_sdss_id_idx ON dbo.dr21_too_target  (sdss_id) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_too_target_twomass_pts_key_idx ON dbo.dr21_too_target  (twomass_pts_key) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_twomass_psc_cc_flg_idx ON dbo.dr21_twomass_psc  (cc_flg)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE UNIQUE NONCLUSTERED INDEX dr21_twomass_psc_designation_idx ON dbo.dr21_twomass_psc  (designation)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_twomass_psc_gal_contam_idx ON dbo.dr21_twomass_psc  (gal_contam)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_twomass_psc_jdate_idx ON dbo.dr21_twomass_psc  (jdate)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_twomass_psc_ph_qual_idx ON dbo.dr21_twomass_psc  (ph_qual)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_twomass_psc_rd_flg_idx ON dbo.dr21_twomass_psc  (rd_flg)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tycho2_btmag_idx ON dbo.dr21_tycho2  (btmag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tycho2_tycid_idx ON dbo.dr21_tycho2  (tycid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_tycho2_vtmag_idx ON dbo.dr21_tycho2  (vtmag)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_unwise_flux_w1_idx ON dbo.dr21_unwise  (flux_w1)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_unwise_flux_w2_idx ON dbo.dr21_unwise  (flux_w2)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_uvotssc1_name_idx ON dbo.dr21_uvotssc1  (name)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_uvotssc1_obsid_idx ON dbo.dr21_uvotssc1  (obsid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_uvotssc1_srcid_idx ON dbo.dr21_uvotssc1  (srcid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_visual_binary_gaia_dr3_source_id2_idx ON dbo.dr21_visual_binary_gaia_dr3  (source_id2)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_wd_gaia_dr3_gaiadr2_idx ON dbo.dr21_wd_gaia_dr3  (gaiadr2) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_xmm_om_suss_4_1_iauname_idx ON dbo.dr21_xmm_om_suss_4_1  (iauname)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_xmm_om_suss_5_0_iauname_idx ON dbo.dr21_xmm_om_suss_5_0  (iauname) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_xmm_om_suss_5_0_n_summary_idx ON dbo.dr21_xmm_om_suss_5_0  (n_summary) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_xmm_om_suss_5_0_obsid_idx ON dbo.dr21_xmm_om_suss_5_0  (obsid) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_xmm_om_suss_5_0_srcnum_idx ON dbo.dr21_xmm_om_suss_5_0  (srcnum) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_xmm_om_suss_5_0_uvm2_ab_mag_idx ON dbo.dr21_xmm_om_suss_5_0  (uvm2_ab_mag) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_xmm_om_suss_5_0_uvm2_quality_flag_st_idx ON dbo.dr21_xmm_om_suss_5_0  (uvm2_quality_flag_st) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_xmm_om_suss_5_0_uvm2_signif_idx ON dbo.dr21_xmm_om_suss_5_0  (uvm2_signif) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_xmm_om_suss_5_0_uvw1_ab_mag_idx ON dbo.dr21_xmm_om_suss_5_0  (uvw1_ab_mag) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_xmm_om_suss_5_0_uvw1_quality_flag_st_idx ON dbo.dr21_xmm_om_suss_5_0  (uvw1_quality_flag_st) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_xmm_om_suss_5_0_uvw1_signif_idx ON dbo.dr21_xmm_om_suss_5_0  (uvw1_signif) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_xmm_om_suss_5_0_uvw2_ab_mag_idx ON dbo.dr21_xmm_om_suss_5_0  (uvw2_ab_mag) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_xmm_om_suss_5_0_uvw2_quality_flag_st_idx ON dbo.dr21_xmm_om_suss_5_0  (uvw2_quality_flag_st) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_xmm_om_suss_5_0_uvw2_signif_idx ON dbo.dr21_xmm_om_suss_5_0  (uvw2_signif) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_xpfeh_gaia_dr3_in_training_sample_idx ON dbo.dr21_xpfeh_gaia_dr3  (in_training_sample)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_xpfeh_gaia_dr3_logg_xgboost_idx ON dbo.dr21_xpfeh_gaia_dr3  (logg_xgboost)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_xpfeh_gaia_dr3_mh_xgboost_idx ON dbo.dr21_xpfeh_gaia_dr3  (mh_xgboost)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_xpfeh_gaia_dr3_teff_xgboost_idx ON dbo.dr21_xpfeh_gaia_dr3  (teff_xgboost)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_yso_clustering_bp_idx ON dbo.dr21_yso_clustering  (bp) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_yso_clustering_g_idx ON dbo.dr21_yso_clustering  (g) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_yso_clustering_h_idx ON dbo.dr21_yso_clustering  (h) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_yso_clustering_j_idx ON dbo.dr21_yso_clustering  (j) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_yso_clustering_k_idx ON dbo.dr21_yso_clustering  (k) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_yso_clustering_rp_idx ON dbo.dr21_yso_clustering  (rp) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_zari18pms_bp_over_rp_idx ON dbo.dr21_zari18pms  (bp_over_rp) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_zari18pms_bp_rp_idx ON dbo.dr21_zari18pms  (bp_rp) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_zari18pms_bpmag_idx ON dbo.dr21_zari18pms  (bpmag) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_zari18pms_gmag_idx ON dbo.dr21_zari18pms  (gmag) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_zari18pms_rpmag_idx ON dbo.dr21_zari18pms  (rpmag) ON [MINIDB];
GO


CREATE NONCLUSTERED INDEX dr21_zari18pms_source_idx ON dbo.dr21_zari18pms  (source) ON [MINIDB];
GO
