function summary_stats = load_summary_stats(disorder)
%
% Usage: 
%   summary_stats = load_summary_stats(disorder)
%
% Description:
%   Outputs summary statistics for a given disorder (author: @saratheriver)
% 
% Inputs:
%   disorder - One of '22q', 'adhd', 'anorexia', 'antisocial', 'asymmetry',
%   'asd', 'bipolar', 'depression', 'eop', 'epilepsy', 'lifespan', 'ocd',
%   'parkinsons', 'psychosis', 'schizophrenia', or 'schizotypy'.
%
% Outputs:
%   summary_stats - Structure of tables. Hyphens in Python field names
%   are represented by underscores in MATLAB.
%
% Sara Lariviere  |  saratheriver@gmail.com

if nargin < 1
    disp('must specify a valid disorder...!')
end

switch disorder
    case '22q'                  
        summary_stats.CortThick_case_vs_controls = readtable('22q_case-controls_CortThick.csv');
        summary_stats.CortSurf_case_vs_controls  = readtable('22q_case-controls_CortSurf.csv');
        summary_stats.CortThick_psychP_vs_psychN = readtable('22q_psych+-psych-_CortThick.csv');
        summary_stats.CortSurf_psychP_vs_psychN  = readtable('22q_psych+-psych-_CortSurf.csv');
        summary_stats.SubVol_case_vs_controls = readtable('22q_case-controls_SubVol.csv');
        summary_stats.SubVol_case_vs_controls_AD = readtable('22q_case-controls_SubVol_AD.csv');
        summary_stats.SubVol_case_vs_controls_AB = readtable('22q_case-controls_SubVol_AB.csv');
        summary_stats.SubVol_AB_vs_AD = readtable('22q_AB-AD_SubVol.csv');   
        summary_stats.SubVol_psychP_vs_psychN = readtable('22q_psych+-psych-_SubVol.csv');
        
    case 'adhd'
        summary_stats.CortThick_case_vs_controls_allages = readtable('adhdallages_case-controls_CortThick.csv');
        summary_stats.CortSurf_case_vs_controls_allages = readtable('adhdallages_case-controls_CortSurf.csv');
        summary_stats.CortThick_case_vs_controls_adult = readtable('adhdadult_case-controls_CortThick.csv');
        summary_stats.CortSurf_case_vs_controls_adult = readtable('adhdadult_case-controls_CortSurf.csv');
        summary_stats.CortThick_case_vs_controls_adolescent = readtable('adhdadolescent_case-controls_CortThick.csv');
        summary_stats.CortSurf_case_vs_controls_adolescent = readtable('adhdadolescent_case-controls_CortSurf.csv');
        summary_stats.CortThick_case_vs_controls_pediatric = readtable('adhdpediatric_case-controls_CortThick.csv');
        summary_stats.CortSurf_case_vs_controls_pediatric = readtable('adhdpediatric_case-controls_CortSurf.csv');
        summary_stats.SubVol_case_vs_controls_allages = readtable('adhdallages_case-controls_SubVol.csv');
        summary_stats.SubVol_case_vs_controls_adult = readtable('adhdadult_case-controls_SubVol.csv');
        summary_stats.SubVol_case_vs_controls_adolescent = readtable('adhdadolescent_case-controls_SubVol.csv');
        summary_stats.SubVol_case_vs_controls_pediatric = readtable('adhdpediatric_case-controls_SubVol.csv');

    case 'anorexia'
        summary_stats.CortThick_anorexia_case_controls = readtable('anorexia_case-controls_CortThick.csv');
        summary_stats.CortSurf_anorexia_case_controls = readtable('anorexia_case-controls_CortSurf.csv');
        summary_stats.SubVol_anorexia_case_controls = readtable('anorexia_case-controls_SubVol.csv');
        summary_stats.CortThick_anorexia_case_controls_wGlo = readtable('anorexia_case-controls_CortThick_wGlo.csv');
        summary_stats.CortSurf_anorexia_case_controls_wGlo = readtable('anorexia_case-controls_CortSurf_wGlo.csv');
        summary_stats.CortThick_anorexia_acAN_controls = readtable('anorexia_acAN-controls_CortThick.csv');
        summary_stats.CortSurf_anorexia_acAN_controls = readtable('anorexia_acAN-controls_CortSurf.csv');
        summary_stats.SubVol_anorexia_acAN_controls = readtable('anorexia_acAN-controls_SubVol.csv');
        summary_stats.CortThick_anorexia_acAN_controls_wGlo = readtable('anorexia_acAN-controls_CortThick_wGlo.csv');
        summary_stats.CortSurf_anorexia_acAN_controls_wGlo = readtable('anorexia_acAN-controls_CortSurf_wGlo.csv');
        summary_stats.CortThick_anorexia_acANpwrAN_wGlo = readtable('anorexia_acAN-pwrAN_CortThick_wGlo.csv');
        summary_stats.CortSurf_anorexia_acANpwrAN = readtable('anorexia_acAN-pwrAN_CortSurf.csv');
        summary_stats.CortThick_anorexia_acANpwrAN = readtable('anorexia_acAN-pwrAN_CortThick.csv');
        summary_stats.CortSurf_anorexia_acANpwrAN_wGlo = readtable('anorexia_acAN-pwrAN_CortSurf_wGlo.csv');
        summary_stats.SubVol_anorexia_acAN_pwrAN = readtable('anorexia_acAN-pwrAN_SubVol.csv');
        summary_stats.CortSurf_anorexia_pwrANcontrols_wGlo = readtable('anorexia_pwrAN-controls_CortSurf_wGlo.csv');
        summary_stats.CortSurf_anorexia_pwrAN_controls = readtable('anorexia_pwrAN-controls_CortSurf.csv');
        summary_stats.CortThick_anorexia_pwrAN_controls_wGlo = readtable('anorexia_pwrAN-controls_CortThick_wGlo.csv');
        summary_stats.CortThick_anorexia_pwrAN_controls = readtable('anorexia_pwrAN-controls_CortThick.csv');
        summary_stats.SubVol_anorexia_pwrAN_controls = readtable('anorexia_pwrAN-controls_SubVol.csv');

        % Preserve existing MATLAB field names.
        summary_stats.CortThick_case_controls_meta_analysis = summary_stats.CortThick_anorexia_case_controls;
        summary_stats.CortSurf_case_controls_meta_analysis = summary_stats.CortSurf_anorexia_case_controls;
        summary_stats.SubVol_case_controls_meta_analysis = summary_stats.SubVol_anorexia_case_controls;

    case 'antisocial'
        summary_stats.CortThick_case_controls_antisocial = readtable('Antisocial_case-controls_CortThick.csv');
        summary_stats.CortSurf_case_controls_antisocial = readtable('Antisocial_case-controls_CortSurf.csv');
        summary_stats.SubVol_case_controls_antisocial = readtable('Antisocial_case-controls_SubVol.csv');

        % Preserve existing MATLAB field names.
        summary_stats.CortThick_case_vs_controls_meta_analysis = summary_stats.CortThick_case_controls_antisocial;
        summary_stats.CortThick_case_vs_controls_mega_analysis = summary_stats.CortSurf_case_controls_antisocial;
        summary_stats.SubVol_case_vs_controls_meta_analysis = summary_stats.SubVol_case_controls_antisocial;

    case 'asymmetry'
        summary_stats.CortThick_asymm_ICVeffects = readtable('Asymm_ICVeffects_CorticalThick.csv');
        summary_stats.CortSurf_asymm_ICVeffects = readtable('Asymm_ICVeffects _CorticalSurf.csv');
        summary_stats.CortThick_asymm_handedness_diff = readtable('Asymm_Handedness-diff_CorticalThick.csv');
        summary_stats.CortSurf_asymm_handedness_diff = readtable('Asymm_Handedness-diff_CorticalSurf.csv');
        summary_stats.CortThick_asymm_ageeffects = readtable('Asymm_Ageeffects_CorticalThick.csv');
        summary_stats.CortSurf_asymm_ageeffects = readtable('Asymm_Ageeffects_CorticalSurf.csv');
        summary_stats.CortThick_asymm_ageeffects_20years = readtable('Asymm_Ageeffects_CorticalThick_20years.csv');
        summary_stats.CortSurf_asymm_ageeffects_20years = readtable('Asymm_Ageeffects_CorticalSurf_20years.csv');
        summary_stats.CortThick_asymm_sexeffects = readtable('Asymm_Sexeffects_CorticalThick.csv');
        summary_stats.CortSurf_asymm_sexeffects = readtable('Asymm_Sexeffects_CorticalSurf.csv');
        summary_stats.CortThick_asymm_population_level = readtable('Asymm_population-level_asymmetry_CortThick.csv');
        summary_stats.CortSurf_asymm_population_level = readtable('Asymm_population-level_asymmetry_CortSurf.csv');

    case 'asd'
        summary_stats.CortThick_case_vs_controls_meta_analysis = readtable('asd_meta-analysis_case-controls_CortThick.csv');
        summary_stats.CortThick_case_vs_controls_mega_analysis = readtable('asd_mega-analysis_case-controls_CortThick.csv');
        summary_stats.SubVol_case_vs_controls_meta_analysis = readtable('asd_meta-analysis_case-controls_SubVol.csv');
           
    case 'bipolar'
        summary_stats.CortThick_case_vs_controls_adult = readtable('bd_case-controls_CortThick_adult.csv');
        summary_stats.CortSurf_case_vs_controls_adult = readtable('bd_case-controls_CortSurf_adult.csv');
        summary_stats.CortThick_typeI_vs_typeII_adult = readtable('bd_typeI-typeII_CortThick_adult.csv');
        summary_stats.CortSurf_typeI_vs_typeII_adult = readtable('bd_typeI-typeII_CortSurf_adult.csv');
        summary_stats.CortThick_case_vs_controls_adolescent = readtable('bd_case-controls_CortThick_adolescent.csv');
        summary_stats.CortSurf_case_vs_controls_adolescent = readtable('bd_case-controls_CortSurf_adolescent.csv');
        summary_stats.CortThick_typeI_vs_typeII_adolescent = readtable('bd_typeI-typeII_CortThick_adolescent.csv');
        summary_stats.CortSurf_typeI_vs_typeII_adolescent = readtable('bd_typeI-typeII_CortSurf_adolescent.csv');
        summary_stats.SubVol_case_vs_controls_typeI = readtable('bd_case-controls_SubVol_typeI.csv');
        summary_stats.SubVol_case_vs_controls_typeII = readtable('bd_case-controls_SubVol_typeII.csv');
        summary_stats.SubVol_typeII_vs_typeI = readtable('bd_typeII-typeI_SubVol.csv');

        % Preserve existing MATLAB field names.
        summary_stats.CortThick_case_vs_controls_adolecscent = summary_stats.CortThick_case_vs_controls_adolescent;
        summary_stats.CortSurf_case_vs_controls_adolecscent = summary_stats.CortSurf_case_vs_controls_adolescent;
        summary_stats.CortThick_typeI_vs_typeII_adolecscent = summary_stats.CortThick_typeI_vs_typeII_adolescent;

    case 'depression'
        summary_stats.CortThick_case_vs_controls_adult = readtable('mddadult_case-controls_CortThick.csv');
        summary_stats.CortSurf_case_vs_controls_adult = readtable('mddadult_case-controls_CortSurf.csv');
        summary_stats.CortThick_case_vs_controls_adult_firstepisode = readtable('mddadult_case-controls_CortThick_firstepisode.csv');
        summary_stats.CortSurf_case_vs_controls_adult_firstepisode = readtable('mddadult_case-controls_CortSurf_firstepisode.csv');
        summary_stats.CortThick_case_vs_controls_adult_recurrent = readtable('mddadult_case-controls_CortThick_recurrent.csv');
        summary_stats.CortSurf_case_vs_controls_adult_recurrent = readtable('mddadult_case-controls_CortSurf_recurrent.csv');
        summary_stats.CortThick_firstepisode_vs_recurrent_adult = readtable('mddadult_firstepisode-recurrent_CortThick.csv');
        summary_stats.CortSurf_firstepisode_vs_recurrent_adult = readtable('mddadult_firstepisode-recurrent_CortSurf.csv');
        summary_stats.CortThick_case_vs_controls_adult_early = readtable('mddadult_case-controls_CortThick_early.csv');
        summary_stats.CortSurf_case_vs_controls_adult_early = readtable('mddadult_case-controls_CortSurf_early.csv');
        summary_stats.CortThick_case_vs_controls_adult_late = readtable('mddadult_case-controls_CortThick_late.csv');
        summary_stats.CortSurf_case_vs_controls_adult_late = readtable('mddadult_case-controls_CortSurf_late.csv');
        summary_stats.CortThick_early_vs_late_adult = readtable('mddadult_early-late_CortThick.csv');
        summary_stats.CortSurf_early_vs_late_adult = readtable('mddadult_early-late_CortSurf.csv');
        summary_stats.CortThick_case_vs_controls_adolescent = readtable('mddadolescent_case-controls_CortThick.csv');
        summary_stats.CortSurf_case_vs_controls_adolescent = readtable('mddadolescent_case-controls_CortSurf.csv');
        summary_stats.CortThick_case_vs_controls_adolescent_firstepisode = readtable('mddadolescent_case-controls_CortThick_firstepisode.csv');
        summary_stats.CortSurf_case_vs_controls_adolescent_firstepisode = readtable('mddadolescent_case-controls_CortSurf_firstepisode.csv');
        summary_stats.CortThick_case_vs_controls_adolescent_recurrent = readtable('mddadolescent_case-controls_CortThick_recurrent.csv');
        summary_stats.CortSurf_case_vs_controls_adolescent_recurrent = readtable('mddadolescent_case-controls_CortSurf_recurrent.csv');
        summary_stats.CortThick_firstepisode_vs_recurrent_adolescent = readtable('mddadolescent_firstepisode-recurrent_CortThick.csv');
        summary_stats.CortSurf_firstepisode_vs_recurrent_adolescent = readtable('mddadolescent_firstepisode-recurrent_CortSurf.csv');
        summary_stats.SubVol_case_vs_controls = readtable('mdd_case-controls_SubVol.csv');
        summary_stats.SubVol_case_vs_controls_late = readtable('mddlate_case-controls_SubVol.csv');
        summary_stats.SubVol_case_vs_controls_early = readtable('mddearly_case-controls_SubVol.csv');
        summary_stats.SubVol_late_vs_early = readtable('mdd_late-early_SubVol.csv');
        summary_stats.SubVol_case_vs_controls_firstepisode = readtable('mddfirstepisode_case-controls_SubVol.csv');
        summary_stats.SubVol_case_vs_controls_recurrent = readtable('mddrecurrent_case-controls_SubVol.csv');
        summary_stats.SubVol_recurrrent_vs_firstepisode = readtable('mdd_recurrent-firstepisode_SubVol.csv');

        % Preserve existing MATLAB field names.
        summary_stats.SubVol_recurrent_vs_firstepisode = summary_stats.SubVol_recurrrent_vs_firstepisode;

    case 'eop'
        % Early-onset psychosis. No ICV adjustment despite the _icv headers.
        summary_stats.CortThick_case_vs_controls = readtable('eop_case-controls_CortThick.csv');
        summary_stats.CortSurf_case_vs_controls = readtable('eop_case-controls_CortSurf.csv');

    case 'epilepsy'
        summary_stats.CortThick_case_vs_controls_allepilepsy = readtable('allepi_case-controls_CortThick.csv');
        summary_stats.SubVol_case_vs_controls_allepilepsy = readtable('allepi_case-controls_SubVol.csv');
        summary_stats.CortThick_case_vs_controls_gge = readtable('gge_case-controls_CortThick.csv');
        summary_stats.SubVol_case_vs_controls_gge = readtable('gge_case-controls_SubVol.csv');
        summary_stats.CortThick_case_vs_controls_ltle = readtable('tlemtsl_case-controls_CortThick.csv');
        summary_stats.SubVol_case_vs_controls_ltle = readtable('tlemtsl_case-controls_SubVol.csv');
        summary_stats.CortThick_case_vs_controls_rtle = readtable('tlemtsr_case-controls_CortThick.csv');
        summary_stats.SubVol_case_vs_controls_rtle = readtable('tlemtsr_case-controls_SubVol.csv');
        summary_stats.CortThick_case_vs_controls_allotherepilepsy = readtable('allotherepi_case-controls_CortThick.csv');
        summary_stats.SubVol_case_vs_controls_allotherepilepsy = readtable('allotherepi_case-controls_SubVol.csv');
            
    case 'lifespan'
        summary_stats.CortThick_agevsthick_all_3to29 = readtable('lifespan_CortThick_age_vs_thickness_all3-29years.csv');
        summary_stats.CortThick_agevsthick_all_30to59 = readtable('lifespan_CortThick_age_vs_thickness_all30-59years.csv');
        summary_stats.CortThick_agevsthick_all_60to90 = readtable('lifespan_CortThick_age_vs_thickness_all60-90years.csv');
        summary_stats.CortThick_agevsthick_F_3to29 = readtable('lifespan_CortThick_age_vs_thickness_F3-29years.csv');
        summary_stats.CortThick_agevsthick_F_30to59 = readtable('lifespan_CortThick_age_vs_thickness_F30-59years.csv');
        summary_stats.CortThick_agevsthick_F_60to90 = readtable('lifespan_CortThick_age_vs_thickness_F60-90years.csv');
        summary_stats.CortThick_agevsthick_M_3to29 = readtable('lifespan_CortThick_age_vs_thickness_M3-29years.csv');
        summary_stats.CortThick_agevsthick_M_30to59 = readtable('lifespan_CortThick_age_vs_thickness_M30-59years.csv');
        summary_stats.CortThick_agevsthick_M_60to90 = readtable('lifespan_CortThick_age_vs_thickness_M60-90years.csv');

    case 'ocd'
        summary_stats.CortThick_case_vs_controls_adult = readtable('ocdadults_case-controls_CortThick.csv');
        summary_stats.CortSurf_case_vs_controls_adult = readtable('ocdadults_case-controls_CortSurf.csv');
        summary_stats.CortThick_medicatedcase_vs_controls_adult = readtable('ocdadults_medicatedcase-controls_CortThick.csv');
        summary_stats.CortSurf_medicatedcase_vs_controls_adult = readtable('ocdadults_medicatedcase-controls_CortSurf.csv');
        summary_stats.CortThick_case_vs_controls_pediatric = readtable('ocdpediatric_case-controls_CortThick.csv');
        summary_stats.CortSurf_case_vs_controls_pediatric = readtable('ocdpediatric_case-controls_CortSurf.csv');
        summary_stats.CortThick_medicatedcase_vs_controls_pediatric = readtable('ocdpediatric_medicatedcase-controls_CortThick.csv');
        summary_stats.CortSurf_medicatedcase_vs_controls_pediatric = readtable('ocdpediatric_medicatedcase-controls_CortSurf.csv');
        
        summary_stats.SubVol_case_vs_controls_adult = readtable('ocdadult_case-controls_SubVol.csv');
        summary_stats.SubVol_medicatedcase_vs_controls_adult = readtable('ocdadult_medicatedcase-controls_SubVol.csv');
        summary_stats.SubVol_unmedicatedcase_vs_controls_adult = readtable('ocdadult_unmedicatedcase-controls_SubVol.csv');
        summary_stats.SubVol_medicatedcase_vs_unmedicated_adult = readtable('ocdadult_medicatedcase-unmedicatedcase_SubVol.csv');
        summary_stats.SubVol_case_vs_controls_adult_late = readtable('ocdadult_case-controls_SubVol_late.csv');
        summary_stats.SubVol_case_vs_controls_adult_early = readtable('ocdadult_case-controls_SubVol_early.csv');
        summary_stats.SubVol_late_vs_early_adult = readtable('ocdadult_late-early_SubVol.csv');
        summary_stats.SubVol_case_vs_controls_adult_depression = readtable('ocdadult_case-controls_SubVol_depression.csv');
        summary_stats.SubVol_case_vs_controls_adult_nodepression = readtable('ocdadult_case-controls_SubVol_nodepression.csv');
        summary_stats.SubVol_depression_vs_nodepression_adult = readtable('ocdadult_depression-nodepression_SubVol.csv');
        summary_stats.SubVol_case_vs_controls_adult_anxiety = readtable('ocdadult_case-controls_SubVol_anxiety.csv');
        summary_stats.SubVol_case_vs_controls_adult_noanxiety = readtable('ocdadult_case-controls_SubVol_noanxiety.csv');
        summary_stats.SubVol_anxiety_vs_noanxiety_adult = readtable('ocdadult_anxiety-noanxiety_SubVol.csv');
        
        summary_stats.SubVol_case_vs_controls_pediatric = readtable('ocdpediatric_case-controls_SubVol.csv');
        summary_stats.SubVol_medicatedcase_vs_controls_pediatric = readtable('ocdpediatric_medicatedcase-controls_SubVol.csv');
        summary_stats.SubVol_unmedicatedcase_vs_controls_pediatric = readtable('ocdpediatric_unmedicatedcase-controls_SubVol.csv');
        summary_stats.SubVol_medicatedcase_vs_unmedicated_pediatric = readtable('ocdpediatric_medicatedcase-unmedicatedcase_SubVol.csv');
               
    case 'parkinsons'
        summary_stats.CortSurf_HY1PDvsCN = readtable('parkinsons_case-controls_CortSurf_HY1PDvsCN.csv');
        summary_stats.CortSurf_HY1PDvsHY2PD = readtable('parkinsons_case-controls_CortSurf_HY1PDvsHY2PD.csv');
        summary_stats.CortSurf_HY2PDvsH3YPD = readtable('parkinsons_case-controls_CortSurf_HY2PDvsHY3PD.csv');
        summary_stats.CortSurf_HY2PDvsCN = readtable('parkinsons_case-controls_CortSurf_HY2PDvsCN.csv');
        summary_stats.CortSurf_HY3PDvsHY4PDandH5YPD = readtable('parkinsons_case-controls_CortSurf_HY3PDvsHY4PDandHY5PD.csv');
        summary_stats.CortSurf_HY3PDvsCN = readtable('parkinsons_case-controls_CortSurf_HY3PDvsCN.csv');
        summary_stats.CortSurf_HY4PDandHY5PDvsCN = readtable('parkinsons_case-controls_CortSurf_HY4PDandHY5PDvsCN.csv');
        summary_stats.CortSurf_MoCAvsCN = readtable('parkinsons_case-controls_CortSurf_MoCAvsCN.csv');
        summary_stats.CortSurf_PDvsCN = readtable('parkinsons_case-controls_CortSurf_PDvsCN.csv');
        summary_stats.CortThick_HY1PDvsCN = readtable('parkinsons_case-controls_CortThick_HY1PDvsCN.csv');
        summary_stats.CortThick_HY1PDvsHY2PD = readtable('parkinsons_case-controls_CortThick_HY1PDvsHY2PD.csv');
        summary_stats.CortThick_HY2PDvsHY3PD = readtable('parkinsons_case-controls_CortThick_HY2PDvsHY3PD.csv');
        summary_stats.CortThick_HY2PDvsCN = readtable('parkinsons_case-controls_CortThick_HY2PDvsCN.csv');
        summary_stats.CortThick_HY3PDvsHY4PDandHY5PD = readtable('parkinsons_case-controls_CortThick_HY3PDvsHY4PDandHY5PD.csv');
        summary_stats.CortThick_HY3PDvsCN = readtable('parkinsons_case-controls_CortThick_HY3PDvsCN.csv');
        summary_stats.CortThick_HY4PDandHY5PDvsCN = readtable('parkinsons_case-controls_CortThick_HY4PDandHY5PDvsCN.csv');
        summary_stats.CortThick_MoCAvsCN = readtable('parkinsons_case-controls_CortThick_MoCAvsCN.csv');
        summary_stats.CortThick_PDvsCN = readtable('parkinsons_case-controls_CortThick_PDvsCN.csv');
        summary_stats.SubVol_HY1PDvsHY2PD = readtable('parkinsons_case-controls_SubVol_HY1PDvsHY2PD.csv');
        summary_stats.SubVol_HY1PDvsCN = readtable('parkinsons_case-controls_SubVol_HY1PDvsCN.csv');
        summary_stats.SubVol_HY2PDvsHY3PD = readtable('parkinsons_case-controls_SubVol_HY2PDvsHY3PD.csv');
        summary_stats.SubVol_HY2PDvsCN = readtable('parkinsons_case-controls_SubVol_HY2PDvsCN.csv');
        summary_stats.SubVol_HY3PDvsHY4PDandHY5PD = readtable('parkinsons_case-controls_SubVol_HY3PDvsHY4PDandHY5PD.csv');
        summary_stats.SubVol_HY3PDvsCN = readtable('parkinsons_case-controls_SubVol_HY3PDvsCN.csv');
        summary_stats.SubVol_HY4PDandHY5PDvsCN = readtable('parkinsons_case-controls_SubVol_HY4PDandHY5PDvsCN.csv');
        summary_stats.SubVol_MoCAvsCN = readtable('parkinsons_case-controls_SubVol_MoCAvsCN.csv');
        summary_stats.Subvol_PDvsCN = readtable('parkinsons_case-controls_Subvol_PDvsCN.csv');

    case 'psychosis'
        summary_stats.CortThick_CHR_vs_HC_postCombat_mega = readtable('psychosis_case-controls_CortThick_ICV.csv');
        summary_stats.CortSurf_CHR_vs_HC_postCombat_mega = readtable('psychosis_case-controls_CortSurf_ICV.csv');
        summary_stats.SubVol_CHR_vs_HC_postCombat_mega = readtable('psychosis_case-controls_SubVol_ICV.csv');
        summary_stats.CortThick_CHR_vs_HC_postCombat_ICVexcluded_mega = readtable('psychosis_case-controls_CortThick_postComBatmegaanalysis_ICVex.csv');
        summary_stats.CortSurf_CHR_vs_HC_postCombat_ICVexcluded_mega = readtable('psychosis_case-controls_CortSurf_postComBatmegaanalysis_ICVex.csv');
        summary_stats.SubVol_CHR_vs_HC_postCombat_ICVexcluded_mega = readtable('psychosis_case-controls_SubVol_postComBatmegaanalysis_ICVex.csv');
        summary_stats.CortThick_CHR_Subgroup_APS_vs_HC = readtable('psychosis_case-controls_CortThick_CHR_Subgroup_APSvsCN.csv');
        summary_stats.CortSurf_CHR_Subgroup_APS_vs_HC = readtable('psychosis_case-controls_CortSurf_CHR_Subgroup_APSvsCN.csv');
        summary_stats.SubVol_CHR_Subgroup_APS_vs_HC = readtable('psychosis_case-controls_SubVol_CHR_Subgroup_APSvsCN.csv');
        summary_stats.CortThick_CHR_Subgroup_BIPS_vs_HC = readtable('psychosis_case-controls_CortThick_CHR_Subgroup_BIPSvsCN.csv');
        summary_stats.CortSurf_CHR_Subgroup_BIPS_vs_HC = readtable('psychosis_case-controls_CortSurf_CHR_Subgroup_BIPSvcCN.csv');
        summary_stats.SubVol_CHR_Subgroup_BIPS_vs_HC = readtable('psychosis_case-controls_SubVol_CHR_Subgroup_BIPSvsCN.csv');
        summary_stats.CortThick_CHR_Subgroup_GRD_vs_HC = readtable('psychosis_case-controls_CortThick_CHR_Subgroup_GRDvsCN.csv');
        summary_stats.CortSurf_CHR_Subgroup_GRD_vs_HC = readtable('psychosis_case-controls_CortSurf_CHR_Subgroup_GRDvsCN.csv');
        summary_stats.SubVol_CHR_Subgroup_GRD_vs_HC = readtable('psychosis_case-controls_SubVol_CHR_Subgroup_GRDvsCN.csv');
        summary_stats.CortThick_CHR_Subgroup_APS_vs_BIPS = readtable('psychosis_case-controls_CortThick_CHR_Subgroup_APSvsBIPS.csv');
        summary_stats.CortSurf_CHR_Subgroup_APS_vs_BIPS = readtable('psychosis_case-controls_CortSurf_CHR_Subgroup_APSvsBIPS.csv');
        summary_stats.SubVol_CHR_Subgroup_APS_vs_BIPS = readtable('psychosis_case-controls_SubVol_CHR_Subgroup_APSvsBIPS.csv');
        summary_stats.CortThick_CHR_Subgroup_GRD_vs_BIPS = readtable('psychosis_case-controls_CortThick_CHR_Subgroup_GRDvsBIPS.csv');
        summary_stats.CortSurf_CHR_Subgroup_GRD_vs_BIPS = readtable('psychosis_case-controls_CortSurf_CHR_Subgroup_GRDvsBIPS.csv');
        summary_stats.SubVol_CHR_Subgroup_GRD_vs_BIPS = readtable('psychosis_case-controls_SubVol_CHR_Subgroup_GRDvsBIPS.csv');
        summary_stats.CortThick_CHR_Subgroup_APS_vs_GRD = readtable('psychosis_case-controls_CortThick_CHR_Subgroup_APSvsGRD.csv');
        summary_stats.CortSurf_CHR_Subgroup_APS_vs_GRD = readtable('psychosis_case-controls_CortSurf_CHR_Subgroup_APSvsGRD.csv');
        summary_stats.SubVol_CHR_Subgroup_APS_vs_GRD = readtable('psychosis_case-controls_SubVol_CHR_Subgroup_APSvsGRD.csv');
        summary_stats.CortThick_APS_Subgroup_APS_vs_HC = readtable('psychosis_case-controls_CortThick_APS_Subgroup_APSvsCN.csv');
        summary_stats.CortSurf_APS_Subgroup_APS_vs_HC = readtable('psychosis_case-controls_CortSurf_APS_Subgroup_APSvsCN.csv');
        summary_stats.SubVol_APS_Subgroup_APS_vs_HC = readtable('psychosis_case-controls_SubVol_APS_Subgroup_APSvsCN.csv');
        summary_stats.CortThick_APS_Subgroup_APS_vs_noAPS = readtable('psychosis_case-controls_CortThick_APS_Subgroup_APSvsnoAPS.csv');
        summary_stats.CortSurf_APS_Subgroup_APS_vs_noAPS = readtable('psychosis_case-controls_CortSurf_APS_Subgroup_APSvsnoAPS.csv');
        summary_stats.SubVol_APS_Subgroup_APS_vs_noAPS = readtable('psychosis_case-controls_SubVol_APS_Subgroup_APSvsnoAPS.csv');
        summary_stats.CortThick_APS_Subgroup_noAPS_vs_HC = readtable('psychosis_case-controls_CortThick_APS_Subgroup_noAPSvsCN.csv');
        summary_stats.CortSurf_APS_Subgroup_noAPS_vs_HC = readtable('psychosis_case-controls_CortSurf_APS_Subgroup_noAPSvsCN.csv');
        summary_stats.SubVol_APS_Subgroup_noAPS_vs_HC = readtable('psychosis_case-controls_SubVol_APS_Subgroup_noAPSvsCN.csv');
        summary_stats.CortThick_BIPS_Subgroup_BIPS_vs_HC = readtable('psychosis_case-controls_CortThick_BIPS_Subgroup_BIPSvsCN.csv');
        summary_stats.CortSurf_BIPS_Subgroup_BIPS_vs_HC = readtable('psychosis_case-controls_CortSurf_BIPS_Subgroup_BIPSvsCN.csv');
        summary_stats.SubVol_BIPS_Subgroup_BIPS_vs_HC = readtable('psychosis_case-controls_SubVol_BIPS_Subgroup_BIPSvsCN.csv');
        summary_stats.CortThick_BIPS_Subgroup_BIPS_vs_noBIPS = readtable('psychosis_case-controls_CortThick_BIPS_Subgroup_BIPSvsnoBIPS.csv');
        summary_stats.CortSurf_BIPS_Subgroup_BIPS_vs_noBIPS = readtable('psychosis_case-controls_CortSurf_BIPS_Subgroup_BIPSvsnoBIPS.csv');
        summary_stats.SubVol_BIPS_Subgroup_BIPS_vs_noBIPS = readtable('psychosis_case-controls_SubVol_BIPS_Subgroup_BIPSvsnoBIPS.csv');
        summary_stats.CortThick_BIPS_Subgroup_noBIPS_vs_HC = readtable('psychosis_case-controls_CortThick_BIPS_Subgroup_noBIPSvsCN.csv');
        summary_stats.CortSurf_BIPS_Subgroup_noBIPS_vs_HC = readtable('psychosis_case-controls_CortSurf_BIPS_Subgroup_noBIPSvsCN.csv');
        summary_stats.SubVol_BIPS_Subgroup_noBIPS_vs_HC = readtable('psychosis_case-controls_SubVol_BIPS_Subgroup_noBIPSvsCN.csv');
        summary_stats.CortThick_GRD_Subgroup_GRD_vs_HC = readtable('psychosis_case-controls_CortThick_GRD_Subgroup_GRDvsCN.csv');
        summary_stats.CortSurf_GRD_Subgroup_GRD_vs_HC = readtable('psychosis_case-controls_CortSurf_GRD_Subgroup_GRDvsCN.csv');
        summary_stats.SubVol_GRD_Subgroup_GRD_vs_HC = readtable('psychosis_case-controls_SubVol_GRD_Subgroup_GRDvsCN.csv');
        summary_stats.CortThick_GRD_Subgroup_GRD_vs_noGRD = readtable('psychosis_case-controls_CortThick_GRD_Subgroup_GRDvsnoGRD.csv');
        summary_stats.CortSurf_GRD_Subgroup_GRD_vs_noGRD = readtable('psychosis_case-controls_CortSurf_GRD_Subgroup_GRDvsnoGRD.csv');
        summary_stats.SubVol_GRD_Subgroup_GRD_vs_noGRD = readtable('psychosis_case-controls_SubVol_GRD_Subgroup_GRDvsnoGRD.csv');
        summary_stats.CortThick_GRD_Subgroup_noGRD_vs_HC = readtable('psychosis_case-controls_CortThick_GRD_Subgroup_noGRDvsCN.csv');
        summary_stats.CortSurf_GRD_Subgroup_noGRD_vs_HC = readtable('psychosis_case-controls_CortSurf_GRD_Subgroup_noGRDvsCN.csv');
        summary_stats.SubVol_GRD_Subgroup_noGRD_vs_HC = readtable('psychosis_case-controls_SubVol_GRD_Subgroup_noGRDvsCN.csv');
        summary_stats.CortThick_CHR_PS_Subgroup_PSpos_vs_HC = readtable('psychosis_case-controls_CortThick_CHR-PS+vsCN_postComBatmegaanalysis.csv');
        summary_stats.CortSurf_CHR_PS_Subgroup_PSpos_vs_HC = readtable('psychosis_case-controls_CortSurf_CHR-PS+vsCN_postComBatmegaanalysis.csv');
        summary_stats.SubVol_CHR_PS_Subgroup_PSpos_vs_HC = readtable('psychosis_case-controls_SubVol_CHR-PS+vsCN_postComBatmegaanalysis.csv');
        summary_stats.CortThick_CHR_PS_Subgroup_PSneg_vs_HC = readtable('psychosis_case-controls_CortThick_CHR-PS-vsCN_postComBatmegaanalysis.csv');
        summary_stats.CortSurf_CHR_PS_Subgroup_PSneg_vs_HC = readtable('psychosis_case-controls_CortSurf_CHR-PS-vsCN_postComBatmegaanalysis.csv');
        summary_stats.SubVol_CHR_PS_Subgroup_PSneg_vs_HC = readtable('psychosis_case-controls_SubVol_CHR-PS-vsCN_postComBatmegaanalysis.csv');
        summary_stats.CortThick_CHR_PS_Subgroup_PSpos_vs_PSneg = readtable('psychosis_case-controls_CortThick_CHR-PS+vsCHR-PS-_postComBatmegaanalysis.csv');
        summary_stats.CortSurf_CHR_PS_Subgroup_PSpos_vs_PSneg = readtable('psychosis_case-controls_CortSurf_CHR-PS+vsCHR-PS-_postComBatmegaanalysis.csv');
        summary_stats.SubVol_CHR_PS_Subgroup_PSpos_vs_PSneg = readtable('psychosis_case-controls_SubVol_CHR-PS+vsCHR-PS-_postComBatmegaanalysis.csv');

    case 'schizophrenia'
        summary_stats.CortThick_case_vs_controls = readtable('scz_case-controls_CortThick.csv');
        summary_stats.CortSurf_case_vs_controls = readtable('scz_case-controls_CortSurf.csv');
        summary_stats.SubVol_case_vs_controls = readtable('scz_case-controls_SubVol.csv');
        summary_stats.SubVol_case_vs_controls_mean = readtable('scz_case-controls_SubVol_mean.csv');
        summary_stats.Schizo_CortThick = readtable('Schizophrenia_case-controls_CortThick.csv');
        summary_stats.Schizo_SubVol = readtable('Schizophrenia_case-controls_SubVol.csv');

    case 'schizotypy'
        summary_stats.CortThick_Controlling_SmokingStatus = readtable('schizotypy_SmokingCN.csv');
        summary_stats.CortThick_Smoking_Subgroup = readtable('schizotypy_SmokingSubgroup.csv');
        summary_stats.SubVol_Controlling_SmokingStatus = readtable('schizotypy_SubVolnoSmokingSubgroup.csv');
        summary_stats.SubVol_Smoking_Subgroup = readtable('schizotypy_SubVolSmokingSubgroup.csv');
        summary_stats.CortSurf_noSurfAreaCovariate = readtable('schizotypy_CortSurf_noSurfAreaCovariate.csv');
        summary_stats.CortSurf_SurfAreaCovariate = readtable('schizotypy_CortSurf_SurfAreaCovariate.csv');
        summary_stats.CortThick_noThicknessCovariate = readtable('schizotypy_CortThick_noThicknessCovariate.csv');
        summary_stats.CortThick_ThicknessCovariate = readtable('schizotypy_CortThick_ThicknessCovariate.csv');
        summary_stats.SubVol_CorrelationModel = readtable('schizotypy_SubVol_CorrelationModel.csv');
end

return
