

ALTER TABLE dbo.dr21_allstar_dr17_synspec_rev1
    ADD CONSTRAINT dr21_allstar_dr17_synspec_rev1_pkey PRIMARY KEY CLUSTERED (apstar_id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_allwise
    ADD CONSTRAINT dr21_allwise_pkey PRIMARY KEY CLUSTERED (cntr)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_assignment
    ADD CONSTRAINT dr21_assignment_pkey PRIMARY KEY CLUSTERED (pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_bailer_jones_edr3
    ADD CONSTRAINT dr21_bailer_jones_edr3_pkey PRIMARY KEY CLUSTERED (source_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_best_brightest
    ADD CONSTRAINT dr21_best_brightest_pkey PRIMARY KEY CLUSTERED (cntr) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_bhm_csc
    ADD CONSTRAINT dr21_bhm_csc_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_bhm_csc_v2
    ADD CONSTRAINT dr21_bhm_csc_v2_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_bhm_csc_v3
    ADD CONSTRAINT dr21_bhm_csc_v3_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_bhm_efeds_veto
    ADD CONSTRAINT dr21_bhm_efeds_veto_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_bhm_rm_tweaks
    ADD CONSTRAINT dr21_bhm_rm_tweaks_pkey PRIMARY KEY CLUSTERED (pkey) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_bhm_rm_v0_2
    ADD CONSTRAINT dr21_bhm_rm_v0_2_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_bhm_rm_v0
    ADD CONSTRAINT dr21_bhm_rm_v0_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_bhm_rm_v1_1
    ADD CONSTRAINT dr21_bhm_rm_v1_1_pkey PRIMARY KEY CLUSTERED (pkey) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_bhm_rm_v1_3
    ADD CONSTRAINT dr21_bhm_rm_v1_3_pkey PRIMARY KEY CLUSTERED (pkey) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_bhm_rm_v1
    ADD CONSTRAINT dr21_bhm_rm_v1_pkey PRIMARY KEY CLUSTERED (pkey) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_bhm_spiders_agn_superset
    ADD CONSTRAINT dr21_bhm_spiders_agn_superset_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_bhm_spiders_clusters_superset
    ADD CONSTRAINT dr21_bhm_spiders_clusters_superset_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_cadence_epoch
    ADD CONSTRAINT dr21_cadence_epoch_pkey PRIMARY KEY CLUSTERED (label, epoch) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_cadence
    ADD CONSTRAINT dr21_cadence_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_carton
    ADD CONSTRAINT dr21_carton_pkey PRIMARY KEY CLUSTERED (carton_pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_carton_to_target
    ADD CONSTRAINT dr21_carton_to_target_pkey PRIMARY KEY CLUSTERED (carton_to_target_pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_cataclysmic_variables
    ADD CONSTRAINT dr21_cataclysmic_variables_pkey PRIMARY KEY CLUSTERED (ref_id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog
    ADD CONSTRAINT dr21_catalog_pkey PRIMARY KEY CLUSTERED (catalogid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_allstar_dr17_synspec_rev1
    ADD CONSTRAINT dr21_catalog_to_allstar_dr17_synspec_rev1_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_allwise
    ADD CONSTRAINT dr21_catalog_to_allwise_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_bhm_csc
    ADD CONSTRAINT dr21_catalog_to_bhm_csc_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_bhm_efeds_veto
    ADD CONSTRAINT dr21_catalog_to_bhm_efeds_veto_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_bhm_rm_v0_2
    ADD CONSTRAINT dr21_catalog_to_bhm_rm_v0_2_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_bhm_rm_v0
    ADD CONSTRAINT dr21_catalog_to_bhm_rm_v0_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_catwise2020
    ADD CONSTRAINT dr21_catalog_to_catwise2020_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_gaia_dr2_source
    ADD CONSTRAINT dr21_catalog_to_gaia_dr2_source_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_gaia_dr3_source
    ADD CONSTRAINT dr21_catalog_to_gaia_dr3_source_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_glimpse
    ADD CONSTRAINT dr21_catalog_to_glimpse_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_guvcat
    ADD CONSTRAINT dr21_catalog_to_guvcat_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_legacy_survey_dr10
    ADD CONSTRAINT dr21_catalog_to_legacy_survey_dr10_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_legacy_survey_dr8
    ADD CONSTRAINT dr21_catalog_to_legacy_survey_dr8_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_mangatarget
    ADD CONSTRAINT dr21_catalog_to_mangatarget_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_marvels_dr11_star
    ADD CONSTRAINT dr21_catalog_to_marvels_dr11_star_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_marvels_dr12_star
    ADD CONSTRAINT dr21_catalog_to_marvels_dr12_star_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_mastar_goodstars
    ADD CONSTRAINT dr21_catalog_to_mastar_goodstars_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_milliquas_7_7
    ADD CONSTRAINT dr21_catalog_to_milliquas_7_7_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_panstarrs1
    ADD CONSTRAINT dr21_catalog_to_panstarrs1_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_sdss_dr13_photoobj_primary
    ADD CONSTRAINT dr21_catalog_to_sdss_dr13_photoobj_primary_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_sdss_dr16_specobj
    ADD CONSTRAINT dr21_catalog_to_sdss_dr16_specobj_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_sdss_dr17_specobj
    ADD CONSTRAINT dr21_catalog_to_sdss_dr17_specobj_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_skies_v1
    ADD CONSTRAINT dr21_catalog_to_skies_v1_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_skies_v2
    ADD CONSTRAINT dr21_catalog_to_skies_v2_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_skymapper_dr2
    ADD CONSTRAINT dr21_catalog_to_skymapper_dr2_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_supercosmos
    ADD CONSTRAINT dr21_catalog_to_supercosmos_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_tic_v8
    ADD CONSTRAINT dr21_catalog_to_tic_v8_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_twomass_psc
    ADD CONSTRAINT dr21_catalog_to_twomass_psc_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_tycho2
    ADD CONSTRAINT dr21_catalog_to_tycho2_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_unwise
    ADD CONSTRAINT dr21_catalog_to_unwise_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_uvotssc1
    ADD CONSTRAINT dr21_catalog_to_uvotssc1_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_xmm_om_suss_4_1
    ADD CONSTRAINT dr21_catalog_to_xmm_om_suss_4_1_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalog_to_xmm_om_suss_5_0
    ADD CONSTRAINT dr21_catalog_to_xmm_om_suss_5_0_pkey PRIMARY KEY CLUSTERED (version_id, catalogid, target_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catalogdb_version
    ADD CONSTRAINT dr21_catalogdb_version_pkey PRIMARY KEY CLUSTERED (id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_category
    ADD CONSTRAINT dr21_category_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_catwise2020
    ADD CONSTRAINT dr21_catwise2020_pkey PRIMARY KEY CLUSTERED (source_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_design_mode_check_results
    ADD CONSTRAINT dr21_design_mode_check_results_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_design_mode
    ADD CONSTRAINT dr21_design_mode_pkey PRIMARY KEY CLUSTERED (label) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_design
    ADD CONSTRAINT dr21_design_pkey PRIMARY KEY CLUSTERED (design_id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_design_to_field
    ADD CONSTRAINT dr21_design_to_field_pkey PRIMARY KEY CLUSTERED (pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_ebosstarget_v5
    ADD CONSTRAINT dr21_ebosstarget_v5_pkey PRIMARY KEY CLUSTERED (pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_erosita_superset_agn
    ADD CONSTRAINT dr21_erosita_superset_agn_pkey PRIMARY KEY CLUSTERED (pkey)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_erosita_superset_clusters
    ADD CONSTRAINT dr21_erosita_superset_clusters_pkey PRIMARY KEY CLUSTERED (pkey) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_erosita_superset_compactobjects
    ADD CONSTRAINT dr21_erosita_superset_compactobjects_pkey PRIMARY KEY CLUSTERED (pkey) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_erosita_superset_stars
    ADD CONSTRAINT dr21_erosita_superset_stars_pkey PRIMARY KEY CLUSTERED (pkey) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_erosita_superset_v1_agn
    ADD CONSTRAINT dr21_erosita_superset_v1_agn_pkey PRIMARY KEY CLUSTERED (pkey)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_erosita_superset_v1_clusters
    ADD CONSTRAINT dr21_erosita_superset_v1_clusters_pkey PRIMARY KEY CLUSTERED (pkey) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_erosita_superset_v1_compactobjects
    ADD CONSTRAINT dr21_erosita_superset_v1_compactobjects_pkey PRIMARY KEY CLUSTERED (pkey) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_erosita_superset_v1_stars
    ADD CONSTRAINT dr21_erosita_superset_v1_stars_pkey PRIMARY KEY CLUSTERED (pkey) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_field
    ADD CONSTRAINT dr21_field_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_gaia_assas_sn_cepheids
    ADD CONSTRAINT dr21_gaia_assas_sn_cepheids_pkey PRIMARY KEY CLUSTERED (source_id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_gaia_dr2_ruwe
    ADD CONSTRAINT dr21_gaia_dr2_ruwe_pkey PRIMARY KEY CLUSTERED (source_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_gaia_dr2_source
    ADD CONSTRAINT dr21_gaia_dr2_source_pkey PRIMARY KEY CLUSTERED (source_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_gaia_dr2_wd
    ADD CONSTRAINT dr21_gaia_dr2_wd_pkey PRIMARY KEY CLUSTERED (source_id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_gaia_dr3_astrophysical_parameters
    ADD CONSTRAINT dr21_gaia_dr3_astrophysical_parameters_pkey PRIMARY KEY CLUSTERED (source_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_gaia_dr3_nss_two_body_orbit
    ADD CONSTRAINT dr21_gaia_dr3_nss_two_body_orbit_pkey PRIMARY KEY CLUSTERED (source_id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_gaia_dr3_source
    ADD CONSTRAINT dr21_gaia_dr3_source_pkey PRIMARY KEY CLUSTERED (source_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_gaia_dr3_synthetic_photometry_gspc
    ADD CONSTRAINT dr21_gaia_dr3_synthetic_photometry_gspc_pkey PRIMARY KEY CLUSTERED (source_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_gaia_dr3_vari_rrlyrae
    ADD CONSTRAINT dr21_gaia_dr3_vari_rrlyrae_pkey PRIMARY KEY CLUSTERED (source_id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_gaia_unwise_agn
    ADD CONSTRAINT dr21_gaia_unwise_agn_pkey PRIMARY KEY CLUSTERED (gaia_sourceid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_gaiadr2_tmass_best_neighbour
    ADD CONSTRAINT dr21_gaiadr2_tmass_best_neighbour_pkey PRIMARY KEY CLUSTERED (source_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_galah_dr3
    ADD CONSTRAINT dr21_galah_dr3_pkey PRIMARY KEY CLUSTERED (sobject_id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_galex_gr7_gaia_dr3
    ADD CONSTRAINT dr21_galex_gr7_gaia_dr3_pkey PRIMARY KEY CLUSTERED (pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_gedr3spur_main
    ADD CONSTRAINT dr21_gedr3spur_main_pkey PRIMARY KEY CLUSTERED (source_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_geometric_distances_gaia_dr2
    ADD CONSTRAINT dr21_geometric_distances_gaia_dr2_pkey PRIMARY KEY CLUSTERED (source_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_glimpse
    ADD CONSTRAINT dr21_glimpse_pkey PRIMARY KEY CLUSTERED (pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_guvcat
    ADD CONSTRAINT dr21_guvcat_pkey PRIMARY KEY CLUSTERED (objid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_hecate_1_1
    ADD CONSTRAINT dr21_hecate_1_1_pkey PRIMARY KEY CLUSTERED (pgc) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_hole
    ADD CONSTRAINT dr21_hole_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_instrument
    ADD CONSTRAINT dr21_instrument_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_lamost_dr6
    ADD CONSTRAINT dr21_lamost_dr6_pkey PRIMARY KEY CLUSTERED (obsid, source_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_legacy_survey_dr10
    ADD CONSTRAINT dr21_legacy_survey_dr10_pkey PRIMARY KEY CLUSTERED (ls_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_legacy_survey_dr8
    ADD CONSTRAINT dr21_legacy_survey_dr8_pkey PRIMARY KEY CLUSTERED (ls_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_magnitude
    ADD CONSTRAINT dr21_magnitude_pkey PRIMARY KEY CLUSTERED (magnitude_pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_mangadapall
    ADD CONSTRAINT dr21_mangadapall_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_mangadrpall
    ADD CONSTRAINT dr21_mangadrpall_pkey PRIMARY KEY CLUSTERED (mangaid, plate) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_mangatarget
    ADD CONSTRAINT dr21_mangatarget_pkey PRIMARY KEY CLUSTERED (mangaid) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_mapper
    ADD CONSTRAINT dr21_mapper_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_marvels_dr11_star
    ADD CONSTRAINT dr21_marvels_dr11_star_pkey PRIMARY KEY CLUSTERED (starname) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_marvels_dr12_star
    ADD CONSTRAINT dr21_marvels_dr12_star_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_mastar_goodstars
    ADD CONSTRAINT dr21_mastar_goodstars_pkey PRIMARY KEY CLUSTERED (mangaid) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_mastar_goodvisits
    ADD CONSTRAINT dr21_mastar_goodvisits_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_milliquas_7_7
    ADD CONSTRAINT dr21_milliquas_7_7_pkey PRIMARY KEY CLUSTERED (pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_mipsgal
    ADD CONSTRAINT dr21_mipsgal_pkey PRIMARY KEY CLUSTERED (mipsgal) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_mwm_tess_ob
    ADD CONSTRAINT dr21_mwm_tess_ob_pkey PRIMARY KEY CLUSTERED (gaia_dr2_id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_observatory
    ADD CONSTRAINT dr21_observatory_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_obsmode
    ADD CONSTRAINT dr21_obsmode_pkey PRIMARY KEY CLUSTERED (label) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_opsdb_apo_camera_frame
    ADD CONSTRAINT dr21_opsdb_apo_camera_frame_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_opsdb_apo_camera
    ADD CONSTRAINT dr21_opsdb_apo_camera_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_opsdb_apo_completion_status
    ADD CONSTRAINT dr21_opsdb_apo_completion_status_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_opsdb_apo_configuration
    ADD CONSTRAINT dr21_opsdb_apo_configuration_pkey PRIMARY KEY CLUSTERED (configuration_id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_opsdb_apo_design_to_status
    ADD CONSTRAINT dr21_opsdb_apo_design_to_status_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_opsdb_apo_exposure_flavor
    ADD CONSTRAINT dr21_opsdb_apo_exposure_flavor_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_opsdb_lco_camera_frame
    ADD CONSTRAINT dr21_opsdb_lco_camera_frame_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_opsdb_lco_camera
    ADD CONSTRAINT dr21_opsdb_lco_camera_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_opsdb_lco_completion_status
    ADD CONSTRAINT dr21_opsdb_lco_completion_status_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_opsdb_lco_configuration
    ADD CONSTRAINT dr21_opsdb_lco_configuration_pkey PRIMARY KEY CLUSTERED (configuration_id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_opsdb_lco_design_to_status
    ADD CONSTRAINT dr21_opsdb_lco_design_to_status_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_opsdb_lco_exposure_flavor
    ADD CONSTRAINT dr21_opsdb_lco_exposure_flavor_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_opsdb_lco_exposure
    ADD CONSTRAINT dr21_opsdb_lco_exposure_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_panstarrs1
    ADD CONSTRAINT dr21_panstarrs1_pkey PRIMARY KEY CLUSTERED (catid_objid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_positioner_status
    ADD CONSTRAINT dr21_positioner_status_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_rave_dr6_gauguin_madera
    ADD CONSTRAINT dr21_rave_dr6_gauguin_madera_pkey PRIMARY KEY CLUSTERED (rave_obs_id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_rave_dr6_xgaiae3
    ADD CONSTRAINT dr21_rave_dr6_xgaiae3_pkey PRIMARY KEY CLUSTERED (obsid) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_revised_magnitude
    ADD CONSTRAINT dr21_revised_magnitude_pkey PRIMARY KEY CLUSTERED (revised_magnitude_pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_sagitta_edr3
    ADD CONSTRAINT dr21_sagitta_edr3_pkey PRIMARY KEY CLUSTERED (source_id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_sagitta
    ADD CONSTRAINT dr21_sagitta_pkey PRIMARY KEY CLUSTERED (source_id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_sdss_apogeeallstarmerge_r13
    ADD CONSTRAINT dr21_sdss_apogeeallstarmerge_r13_pkey PRIMARY KEY CLUSTERED (apogee_id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_sdss_dr13_photoobj_primary
    ADD CONSTRAINT dr21_sdss_dr13_photoobj_primary_pkey PRIMARY KEY CLUSTERED (objid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_sdss_dr16_qso
    ADD CONSTRAINT dr21_sdss_dr16_qso_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_sdss_dr16_specobj
    ADD CONSTRAINT dr21_sdss_dr16_specobj_pkey PRIMARY KEY CLUSTERED (specobjid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_sdss_dr17_apogee_allstarmerge
    ADD CONSTRAINT dr21_sdss_dr17_apogee_allstarmerge_pkey PRIMARY KEY CLUSTERED (apogee_id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_sdss_dr17_specobj
    ADD CONSTRAINT dr21_sdss_dr17_specobj_pkey PRIMARY KEY CLUSTERED (specobjid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_sdss_dr19p_speclite
    ADD CONSTRAINT dr21_sdss_dr19p_speclite_pkey PRIMARY KEY CLUSTERED (pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_sdss_id_flat
    ADD CONSTRAINT dr21_sdss_id_flat_pkey PRIMARY KEY CLUSTERED (pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_sdss_id_stacked
    ADD CONSTRAINT dr21_sdss_id_stacked_pkey PRIMARY KEY CLUSTERED (sdss_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_sdss_id_to_catalog
    ADD CONSTRAINT dr21_sdss_id_to_catalog_pkey PRIMARY KEY CLUSTERED (pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_sdssv_boss_conflist
    ADD CONSTRAINT dr21_sdssv_boss_conflist_pkey PRIMARY KEY CLUSTERED (pkey) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_sdssv_boss_spall
    ADD CONSTRAINT dr21_sdssv_boss_spall_pkey PRIMARY KEY CLUSTERED (pkey) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_sdssv_plateholes_meta
    ADD CONSTRAINT dr21_sdssv_plateholes_meta_pkey PRIMARY KEY CLUSTERED (yanny_uid) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_sdssv_plateholes
    ADD CONSTRAINT dr21_sdssv_plateholes_pkey PRIMARY KEY CLUSTERED (pkey) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_skies_v1
    ADD CONSTRAINT dr21_skies_v1_pkey PRIMARY KEY CLUSTERED (pix_32768)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_skies_v2
    ADD CONSTRAINT dr21_skies_v2_pkey PRIMARY KEY CLUSTERED (pix_32768)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_skymapper_dr2
    ADD CONSTRAINT dr21_skymapper_dr2_pkey PRIMARY KEY CLUSTERED (object_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_skymapper_gaia
    ADD CONSTRAINT dr21_skymapper_gaia_pkey PRIMARY KEY CLUSTERED (skymapper_object_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_supercosmos
    ADD CONSTRAINT dr21_supercosmos_pkey PRIMARY KEY CLUSTERED (objid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_target
    ADD CONSTRAINT dr21_target_pkey PRIMARY KEY CLUSTERED (target_pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_targetdb_version
    ADD CONSTRAINT dr21_targetdb_version_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_targeting_generation
    ADD CONSTRAINT dr21_targeting_generation_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_targeting_generation_to_carton
    ADD CONSTRAINT dr21_targeting_generation_to_carton_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_targeting_generation_to_version
    ADD CONSTRAINT dr21_targeting_generation_to_version_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_tess_toi
    ADD CONSTRAINT dr21_tess_toi_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_tess_toi_v05
    ADD CONSTRAINT dr21_tess_toi_v05_pkey PRIMARY KEY CLUSTERED (pkey) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_tess_toi_v1
    ADD CONSTRAINT dr21_tess_toi_v1_pkey PRIMARY KEY CLUSTERED (pkey) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_tic_v8
    ADD CONSTRAINT dr21_tic_v8_pkey PRIMARY KEY CLUSTERED (id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_too_metadata
    ADD CONSTRAINT dr21_too_metadata_pkey PRIMARY KEY CLUSTERED (too_id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_too_target
    ADD CONSTRAINT dr21_too_target_pkey PRIMARY KEY CLUSTERED (too_id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_twomass_psc
    ADD CONSTRAINT dr21_twomass_psc_pkey PRIMARY KEY CLUSTERED (pts_key)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_tycho2
    ADD CONSTRAINT dr21_tycho2_pkey PRIMARY KEY CLUSTERED (designation)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_unwise
    ADD CONSTRAINT dr21_unwise_pkey PRIMARY KEY CLUSTERED (unwise_objid)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_uvotssc1
    ADD CONSTRAINT dr21_uvotssc1_pkey PRIMARY KEY CLUSTERED (id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_visual_binary_gaia_dr3
    ADD CONSTRAINT dr21_visual_binary_gaia_dr3_pkey PRIMARY KEY CLUSTERED (source_id1)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_wd_gaia_dr3
    ADD CONSTRAINT dr21_wd_gaia_dr3_pkey PRIMARY KEY CLUSTERED (gaiaedr3) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_xmm_om_suss_4_1
    ADD CONSTRAINT dr21_xmm_om_suss_4_1_pkey PRIMARY KEY CLUSTERED (pk)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_xmm_om_suss_5_0
    ADD CONSTRAINT dr21_xmm_om_suss_5_0_pkey PRIMARY KEY CLUSTERED (pk) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_xpfeh_gaia_dr3
    ADD CONSTRAINT dr21_xpfeh_gaia_dr3_pkey PRIMARY KEY CLUSTERED (source_id)
WITH (DATA_COMPRESSION = PAGE) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_yso_clustering
    ADD CONSTRAINT dr21_yso_clustering_pkey PRIMARY KEY CLUSTERED (source_id) ON [MINIDB];
GO


ALTER TABLE dbo.dr21_zari18pms
    ADD CONSTRAINT dr21_zari18pms_pkey PRIMARY KEY CLUSTERED (source) ON [MINIDB];
GO
