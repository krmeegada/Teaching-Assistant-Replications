* Installing Necessary Library
ssc install estout

* Labelling variables
label variable crisis_mon "Banking Crisis"
label variable fm_gender "Women Minister"
label variable womenrep_lag "Women in Parliament"
label variable leadgender "Woman Head of Government"
label variable presidential "Presidential System"
label variable unified_aut "Unified Government"
label variable xm_qudsest "Democracy Score"
label variable inflate_lag "Inflation"
label variable loggdppc_lag "Per capita GDP (logged)"
label variable growth_lag "Economic Growth"
label variable tradepergdp_i_lag "Trade Openness"
label variable kaopen_i_lag "Capital Openness"
label variable gender_crisis "Crisis x Woman"


* Finding Descriptive Statistics
qui: estpost sum womenrep_lag leadgender presidential unified_aut xm_qudsest inflate_lag loggdppc_lag growth_lag tradepergdp_i_lag kaopen_i_lag

* Descriptive Statistics Table
esttab ., cells("count(fmt(0)) mean(fmt(2)) sd(fmt(2)) min(fmt(2)) max(fmt(2))") collabels("N" "Mean" "St.Dev" "Min" "Max") title("Table A1: Descriptive Statistics for Annually Measured Covariates, 1972-2017")label nonumber noobs

*Kaplan Meier Curve for Table 1

* Setting up survival-time data
stset fwfm72_t, failure(fwfm72_d) enter(fwfm72_t0)

* KM Curve by Banking Crisis
sts graph, by(crisis_mon) risktable(,order(1 "No Banking Crisis" 2 "Banking Crisis")) ytitle("Survival Probability")

* Running Models in Table 1 - Banking Crisis and Women's Initial Access to the Finance Ministry

* Model 1 - Only Bank Failure, Hazard Coefficients, stores the model into m1
qui: stcox crisis_mon, vce(cluster iso3c) efron nohr
eststo m1

* Model 2 - Bank Failures + Women, Hazard Coefficients
qui: stcox crisis_mon womenrep_lag leadgender, vce(cluster iso3c) efron nohr
eststo m2

* Model 3 - Bank Failures + Institutions, Hazard Coefficients
qui:stcox crisis_mon presidential xm_qudsest unified_aut, vce(cluster iso3c) efron nohr
eststo m3

* Model 4 - Bank Failures + Economic Conditions, Hazard Coefficients
qui:stcox crisis_mon growth_lag inflate_lag loggdppc_lag tradepergdp_i_lag kaopen_i_lag, vce(cluster iso3c) efron nohr
eststo m4

* Model 5 - Full Analysis, Hazard Coefficients
qui:stcox crisis_mon womenrep_lag leadgender presidential xm_qudsest unified_aut growth_lag inflate_lag loggdppc_lag tradepergdp_i_lag kaopen_i_lag, vce(cluster iso3c) efron nohr
eststo m5

*Display Table 1, Hazard Coefficients and Standard Errors
esttab m1 m2 m3 m4 m5, label se star(* 0.10 ** 0.05 *** 0.01) title("TABLE 1. Banking Crisis and Women's Initial Access to the Finance Ministry, 1972–2017")

*Display Table 1, Hazard Ratios and Confidence Intervals
esttab m1 m2 m3 m4 m5, eform label cells(b(fmt(3)) ci(fmt(2) par)) title("TABLE 1. Banking Crisis and Women's Initial Access to the Finance Ministry, 1972–2017")


* Running Models in Table 2 - Risk of a Finance Minister Leaving Office

* Setting up survival-time data
stset tenure_t, failure(tenure_d) enter(tenure_t0)

* Model 1 - Bank Failures, Hazard Coefficients
qui: stcox crisis_mon , vce(cluster spellid) efron nohr
eststo m6

* Model 2 - Gender, Hazard Coefficients
qui: stcox fm_gender, vce(cluster spellid) efron nohr
eststo m7

* Model 3 - Bank Failures + Gender, Hazard Coefficients
qui: stcox crisis_mon fm_gender, vce(cluster spellid) efron nohr
eststo m8

* Model 4 - Bank Failures + Gender + Crisis*Gender , Hazard Coefficients
qui: stcox crisis_mon fm_gender gender_crisis, vce(cluster spellid) efron nohr
eststo m9

* Model 5 - Full Model - Crisis*Gender, Hazard Coefficients
qui: stcox crisis_mon fm_gender womenrep_lag leadgender presidential xm_qudsest unified_aut growth_lag inflate_lag loggdppc_lag tradepergdp_i_lag kaopen_i_lag, vce(cluster spellid) efron nohr
eststo m10

* Model 6 - Full Analysis, Hazard Coefficients
qui: stcox crisis_mon fm_gender gender_crisis womenrep_lag leadgender presidential xm_qudsest unified_aut growth_lag inflate_lag loggdppc_lag tradepergdp_i_lag kaopen_i_lag, vce(cluster spellid) efron nohr
eststo m11

* Display Table 2
esttab m6 m7 m8 m9 m10 m11, eform label se star(* 0.10 ** 0.05 *** 0.01) title("TABLE 2. Risk of a Finance Minister Leaving Office, 1972–2017")

