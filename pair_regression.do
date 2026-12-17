***** data preparation *****
* open dataset
cd "~/Desktop/jotarepos/corr_equilibrium/Data/"

use "pair_data.dta", clear

prtest in_ce=0.11 if treatment=="MV_L_A" , cluster(session_code) rho(0.003) 
 
prtest in_ce=0.11 if treatment=="MV_L_C" , cluster(session_code) rho(0.01108) 

prtest in_ce=0.11 if treatment=="MV_H_C" , cluster(session_code) rho(0.002) 

prtest in_ce=0.11 if treatment=="MV_H_A" , cluster(session_code) rho(0.00) 


prtest in_ce=0.27 if treatment=="BM_L_C" , cluster(session_code) rho(0.19510)

loneway in_ce session_code if treatment=="BM_L_C"
local rho = r(rho)
prtest in_ce == 0.33 if treatment=="BM_L_C" , cluster(session_code) rho(`rho')

loneway in_ce session_code if treatment=="BM_L_A"
local rho = r(rho)
prtest in_ce == 0.33 if treatment=="BM_L_A" , cluster(session_code) rho(`rho')

loneway in_ce session_code if treatment=="BM_H_C"
local rho = r(rho)
prtest in_ce == 0.33 if treatment=="BM_H_C" , cluster(session_code) rho(`rho')

loneway in_ce session_code if treatment=="BM_H_A"
local rho = r(rho)
prtest in_ce == 0.33 if treatment=="BM_H_A" , cluster(session_code) rho(`rho')







prtest in_ce=0.27 if treatment=="BM_L_A" , cluster(session_code) rho(0.19510) 



prtest in_mne=0.11 if treatment=="MV_L_A" , cluster(session_code) rho(0.003) 
 
prtest in_mne=0.11 if treatment=="MV_L_C" , cluster(session_code) rho(0.01108) 

prtest in_mne=0.11 if treatment=="MV_H_C" , cluster(session_code) rho(0.002) 

prtest in_mne=0.11 if treatment=="MV_H_A" , cluster(session_code) rho(0.00) 











keep if tre==1

g low = 0
replace low = 1 if treatment=="MV_L_A" 
replace low = 1 if treatment=="MV_L_C"

g counter = 0 
replace counter = 1 if treatment=="MV_L_C"
replace counter = 1 if treatment=="MV_H_C"

preserve
keep if low == 1 

reg d_target counter,cluster(session_code)
restore


preserve
keep if low == 0
reg d_target counter,cluster(session_code)
restore


