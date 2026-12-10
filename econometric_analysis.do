* AI-assisted reconstruction of selected ECN702 commands. Not executed.
* Place original datasets in current working directory.
set more off

* Fertility and labour supply
use "fertility.dta", clear
reg weeksm1 morekids, robust
reg morekids samesex, robust
ivregress 2sls weeksm1 (morekids = samesex), robust
ivregress 2sls weeksm1 agem1 black hispan othrace (morekids=samesex), robust

* Movie attendance and assaults
use "Movies.dta", clear
gen ln_assaults = log(assaults)
gen attend = attend_v + attend_m +attend_n
gen attend_v_a = attend_v/6
gen attend_m_a = attend_m + 2*attend_v_a
gen attend_n_a = attend_n + attend_v_a
regress ln_assaults year* month2 month3 month4 month5 month6 month7 month8 month9 month10 month11 month12,robust
regress attend year* month2 month3 month4 month5 month6 month7 month8 month9 month10 month11 month12, robust
regress ln_assaults attend_v attend_m attend_n year* month* h* w*,robust
regress ln_assaults attend_v_a attend_m_a attend_n_a year* month* h* w*,robust
ivregress 2sls ln_assaults (attend_v attend_m attend_n = pr_attend_v pr_attend_m pr_attend_n) year* month* h* w*,robust
ivregress 2sls ln_assaults (attend_v_a attend_m_a attend_n_a = pr_attend_v pr_attend_m pr_attend_n) year* month* h* w*,robust
ivregress 2sls ln_assaults (attend_v attend_m attend_n = attend_v_f attend_v_b attend_m_f attend_m_b attend_n_f attend_n_b) year* month* h* w*,robust
ivregress 2sls ln_assaults (attend_v_a attend_m_a attend_n_a = attend_v_f attend_v_b attend_m_f attend_m_b attend_n_f attend_n_b) year* month* h* w*,robust
ivregress 2sls ln_assaults (attend_v attend_m attend_n = pr_attend_v pr_attend_m pr_attend_n attend_v_f attend_m_f attend_n_f attend_v_b attend_m_b attend_n_b) year* month* h* w*,robust

* Workplace smoking restrictions
use "Smoking.dta", clear
reg smoker smkban, robust
gen age2 = age*age
reg smoker smkban age age2 hsdrop hsgrad colsome colgrad black hispanic female, robust
probit smoker smkban age age2 hsdrop hsgrad colsome colgrad black hispanic female
logit smoker smkban age age2 hsdrop hsgrad colsome colgrad black hispanic female
probit smoker age hispanic hsdrop smkban
probit smoker age black female colgrad smkban
regress smoker age hispanic hsdrop hsgrad colsome colgrad black female smkban
logit smoker age hispanic hsdrop hsgrad colsome colgrad black female smkban

* Public policy and crime
use "Guns.dta", clear
gen lvio = ln(vio)
gen lrob = ln(rob)
gen lmur = ln(mur)
tabulate year, generate(yr)
global yr_vars "yr2 yr3 yr4 yr5 yr6 yr7 yr8 yr9 yr10 yr11 yr12 yr13 yr14 yr15 yr16 yr17 yr18 yr19 yr20 yr21 yr22 yr23"
global basevars "incarc_rate density avginc pop pb1064 pw1064 pm1029"
xtset stateid year
reg lvio shall, vce(cluster stateid)
reg lvio shall $basevars, vce(cluster stateid)
xtreg lvio shall $basevars, fe vce(cluster stateid)
xtreg lvio shall $basevars $yr_vars, fe vce(cluster stateid)
reg lrob shall, vce(cluster stateid)
reg lrob shall $basevars, vce(cluster stateid)
xtreg lrob shall $basevars, fe vce(cluster stateid)
xtreg lrob shall $basevars $yr_vars, fe vce(cluster stateid)
reg lmur shall, vce(cluster stateid)
reg lmur shall $basevars, vce(cluster stateid)
xtreg lmur shall $basevars, fe vce(cluster stateid)
xtreg lmur shall $basevars $yr_vars, fe vce(cluster stateid)

* Employment callbacks
use "Names.dta", clear
reg call_back black, robust
gen f_b = female*black
reg call_back black f_b, vce(robust)
gen h_b = high*black
reg call_back high, vce(robust)
reg call_back black high h_b, vce(robust)
