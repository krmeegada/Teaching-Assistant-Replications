* SELFIE Retrospective Pulmonary Analysis
* Survival analysis with propensity score weighting

* Load data (modify path to your data file)
import excel "pulmo_retro20200904.xlsx", sheet("maiadat") firstrow

* Data preparation
rename VS_event death
rename Surv_from_1stcode fuptime

* testing before propensity weighting 
tab Intervention ChestCTbefore1stcode, row chi2


* =====================================
* Creating Weights
* =====================================

* Calculate Propensity Score
xi: logit Intervention Age i.Sex i.Residence_type JKM_score ///
    i.Initial_symptom_group i.Days_onset_to_1stcode_cat ///
    i.ChestCTbefore1stcode i.Bronchoscopybefore1stcode ///
    i.Brainimagingbefore1stcode i.PETCTbefore1stcode i.Hist_final_groups
	
predict prob, pr

* Generate ATET weights
gen weight = 1 if Intervention==1 & prob~=.
replace weight = prob/(1-prob) if Intervention==0

*======================================
* Modified Descriptives Table (Weighted Only)
*======================================

bysort Intervention: sum Age _ISex_2 _IResidence_2 _IChestCTbe_2 _IBronchosc_2 [iweight = weight]

* =====================================
* WEIGHTED COX REGRESSION
* =====================================

* Kaplan Meier Curves

stset fuptime, failure(death)
sts graph, by(Intervention) name(unweighted, replace)

stset fuptime [pweight = weight], failure(death)
sts graph, by(Intervention) name(weighted,replace)

* Full Cox model with all covariates
qui: xi: stcox i.Intervention Age i.Sex i.Residence_type JKM_score ///
    i.Initial_symptom_group i.Days_onset_to_1stcode_cat ///
    i.ChestCTbefore1stcode i.Bronchoscopybefore1stcode ///
    i.Brainimagingbefore1stcode i.PETCTbefore1stcode i.Hist_final_groups
eststo m1

*label for table
label var _IIntervent_1 "Intervention Cohort"
label var _ISex_2 "Male Sex"
label var _IResidence_2 "Urban Residence"
label var JKM_score "Residence Development Score"
label var _IHist_fina_2 "Squamous cell CC"
label var _IChestCTbe_2 "Prior Chest CT"
label var _IInitial_s_3 "Symptomatic"

*table display
esttab m1, eform label ci starlevels(+ 0.10 * 0.05 ** 0.01 *** 0.001) title("Table 2: Association between mortality and patient characteristics (weighted data)")
