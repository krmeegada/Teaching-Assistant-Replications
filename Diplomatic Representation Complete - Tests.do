*Diplomatic Representation Data Revised*

*importing data
use "/Users/mbfehrs/Documents/Papers/Diplomatic Rapprochement/Diplomatic Representation Data Revised.dta"

*Install Necessary Package
ssc install estout

*Descriptive Statistics
qui: estpost sum duration_new gdp_tot_low dem_low waroverterritory new_regime trade_dep_low cinc_ratio dem_change gdp_low death_high

esttab ., cells("mean(fmt(2)) sd(fmt(2)) min(fmt(2)) max(fmt(2))") collabels("Mean" "St.Dev" "Min" "Max") title("Table 1 Summary Statistics")label nonumber noobs

*This was the STSET method used for the key regressions*
stset duration_new, id(dyadid) failure(end)

*Kaplan - Meier Curve
sts graph

*Cox Proportional Hazard Regressions, we are only running models 1 and 5

*Model 1 Baseline 
qui: stcox gdp_tot_low dem_low waroverterritory new_regime trade_dep_low cinc_ratio, vce(robust)
eststo m1

*Model 5 Democracy High
qui: stcox gdp_tot_low dem_low waroverterritory new_regime trade_dep_low cinc_ratio dem_high, vce(robust)
eststo m5

*Displaying Regression Table
esttab m1 m5, eform label se starlevels(+ 0.10 * 0.05 ** 0.01 *** 0.001) title("Tables 3 & 5: Correlates of Reconciliation and Alternate Cox Models") mtitles("Baseline" "Democratization" "Democracy High" "GDP Per Capita" "Battle Deaths")

