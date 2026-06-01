*Figure 2; 
%macro metric (var=); 
ods select Diffs; 
proc genmod data=b._matching; 
class &var(ref='0') sex_type income preterm low_birth region birth_season delivery_type parity; 
model admission_cnt=&var age sex_type income preterm low_birth region birth_season delivery_type
parity smm_score admission_n outpatient_n/dist=poisson link=log offset=_log; 
lsmeans &var / exp cl diff; run; 

ods select Diffs; 
proc genmod data=b._matching; 
class &var(ref='0') sex_type income preterm low_birth region birth_season delivery_type parity mom_np mom_sud; 
model admission_cnt=&var age sex_type income preterm low_birth region birth_season delivery_type
parity smm_score admission_n outpatient_n mom_np mom_sud twin/dist=poisson link=log offset=_log; 
lsmeans &var / exp cl diff; run; 
%mend; 
%metric(var=opioid);

%macro metric2 (var=);
*opioid (model1); 
ods select Diffs; 
proc genmod data=b._matching; 
class opioid(ref='0') sex_type income preterm low_birth region birth_season delivery_type parity; 
model &var._cnt=opioid age sex_type income preterm low_birth region birth_season delivery_type
parity smm_score admission_n outpatient_n/dist=poisson link=log offset=_log; 
lsmeans opioid / exp cl diff; run; 

*opioid (model2); 
ods select Diffs; 
proc genmod data=b._matching; 
class opioid(ref='0') sex_type income preterm low_birth region birth_season delivery_type parity mom_np mom_sud; 
model &var._cnt=opioid age sex_type income preterm low_birth region birth_season delivery_type
parity smm_score admission_n outpatient_n mom_np mom_sud twin/dist=poisson link=log offset=_log; 
lsmeans opioid / exp cl diff; run; 
%mend;
%metric2(var=infection); 
%metric2(var=res_noninfection); 
%metric2(var=gas_noninfection); 
%metric2(var=oral); 
%metric2(var=injury); 
%metric2(var=gen_noninfection); 


*Figure 3; 
%macro metric (var=); 
*opioid_dosage_g (model1); 
ods select Diffs; 
proc genmod data=b._matching; 
class opioid_dosage_g(ref='0') sex_type income preterm low_birth region birth_season delivery_type parity; 
model &var._cnt=opioid_dosage_g age sex_type income preterm low_birth region birth_season delivery_type
parity smm_score admission_n outpatient_n/dist=poisson link=log offset=_log; 
lsmeans opioid_dosage_g / exp cl diff; run; 

*opioid_dosage_g (model2);  
ods select Diffs; 
proc genmod data=b._matching; 
class opioid_dosage_g(ref='0') sex_type income preterm low_birth region birth_season delivery_type parity mom_np mom_sud; 
model &var._cnt=opioid_dosage_g age sex_type income preterm low_birth region birth_season delivery_type
parity smm_score admission_n outpatient_n mom_np mom_sud twin/dist=poisson link=log offset=_log; 
lsmeans opioid_dosage_g / exp cl diff; run; 
%mend;
%metric(var=admission); 
%metric(var=infection); 
%metric(var=res_noninfection); 
%metric(var=gas_noninfection); 
%metric(var=oral); 
%metric(var=injury); 
%metric(var=gen_noninfection); 


*Table 2; 
%macro metric (var=); 
ods select Diffs; 
proc genmod data=b._matching; 
class &var(ref='0') sex_type byear_g income preterm low_birth region birth_season delivery_type parity; 
model admission_cnt=&var age sex_type byear_g income preterm low_birth region birth_season delivery_type
parity smm_score admission_n outpatient_n/dist=poisson link=log offset=_log; 
lsmeans &var / exp cl diff; run; 

ods select Diffs; 
proc genmod data=b._matching; 
class &var(ref='0') sex_type byear_g income preterm low_birth region birth_season delivery_type parity mom_np mom_sud; 
model admission_cnt=&var age byear_g sex_type income preterm low_birth region birth_season delivery_type
parity smm_score admission_n outpatient_n mom_np mom_sud twin/dist=poisson link=log offset=_log; 
lsmeans &var / exp cl diff; run; 
%mend; 
%metric(var=opioid);
%metric(var=opioid_period);
%metric(var=opioid_dosage_g);
%metric(var=opioid_sum_g);
%metric(var=opioid_count_g);
%metric(var=final);
%metric(var=opioid_type);


*Table 3; 
%macro metric (var=); 
proc sort data=b._matching; by child_age_g; run; 

ods select Diffs; 
proc genmod data=b._matching; 
by child_age_g; 
class &var(ref='0') sex_type byear_g income preterm low_birth region birth_season delivery_type parity; 
model admission_cnt=&var age byear_g sex_type income preterm low_birth region birth_season delivery_type
parity smm_score admission_n outpatient_n/dist=poisson link=log offset=_log; 
lsmeans &var / exp cl diff; run; 

ods select Diffs; 
proc genmod data=b._matching; 
by child_age_g; 
class &var(ref='0') sex_type byear_g income preterm low_birth region birth_season delivery_type parity mom_np mom_sud; 
model admission_cnt=&var age byear_g sex_type income preterm low_birth region birth_season delivery_type
parity smm_score admission_n outpatient_n mom_np mom_sud twin/dist=poisson link=log offset=_log; 
lsmeans &var / exp cl diff; run; 
%mend; 
%metric(var=opioid);
%metric(var=opioid_dosage_g);


*Table 4; 
%macro metric (var=); 
ods select Diffs; 
proc genmod data=b._sibling; 
class &var(ref='0') sex_type byear_g income preterm low_birth region birth_season delivery_type parity; 
model admission_cnt=&var age byear_g sex_type income preterm low_birth region birth_season delivery_type
parity smm_score admission_n outpatient_n/dist=poisson link=log offset=_log; 
lsmeans &var / exp cl diff; run; 

ods select Diffs; 
proc genmod data=b._sibling; 
class &var(ref='0') sex_type byear_g income preterm low_birth region birth_season delivery_type parity mom_np mom_sud; 
model admission_cnt=&var age byear_g sex_type income preterm low_birth region birth_season delivery_type
parity smm_score admission_n outpatient_n mom_np mom_sud twin/dist=poisson link=log offset=_log; 
lsmeans &var / exp cl diff; run; 
%mend; 
%metric(var=opioid);
%metric(var=opioid_period);
%metric(var=opioid_dosage_g);
%metric(var=opioid_sum_g);
%metric(var=opioid_count_g);
%metric(var=final);
%metric(var=opioid_type);


*Table S3; 
%macro metric (var=); 
ods select Diffs; 
proc genmod data=b._fin; 
class &var(ref='0') sex_type byear_g income preterm low_birth region birth_season delivery_type parity; 
model admission_cnt=&var age sex_type byear_g income preterm low_birth region birth_season delivery_type
parity smm_score admission_n outpatient_n/dist=poisson link=log offset=_log; 
lsmeans &var / exp cl diff; run; 

ods select Diffs; 
proc genmod data=b._fin; 
class &var(ref='0') sex_type byear_g income preterm low_birth region birth_season delivery_type parity mom_np mom_sud; 
model admission_cnt=&var age byear_g sex_type income preterm low_birth region birth_season delivery_type
parity smm_score admission_n outpatient_n mom_np mom_sud twin/dist=poisson link=log offset=_log; 
lsmeans &var / exp cl diff; run; 
%mend; 
%metric(var=opioid);
%metric(var=opioid_period);
%metric(var=opioid_dosage_g);
%metric(var=opioid_sum_g);
%metric(var=opioid_count_g);
%metric(var=final);
%metric(var=opioid_type);


*Table S4; 
%macro metric (var=); 
*opioid (model1); 
ods select Diffs; 
proc genmod data=b._fin; 
class opioid(ref='0') sex_type income preterm low_birth region birth_season delivery_type parity; 
model &var._cnt=opioid age sex_type income preterm low_birth region birth_season delivery_type
parity smm_score admission_n outpatient_n/dist=poisson link=log offset=_log; 
lsmeans opioid / exp cl diff; run; 

*opioid (model2);  
ods select Diffs; 
proc genmod data=b._fin; 
class opioid(ref='0') sex_type byear_g income preterm low_birth region birth_season delivery_type parity mom_np mom_sud; 
model &var._cnt=opioid age byear_g sex_type income preterm low_birth region birth_season delivery_type
parity smm_score admission_n outpatient_n mom_np mom_sud twin/dist=poisson link=log offset=_log; 
lsmeans opioid / exp cl diff; run; 
%mend;
%metric(var=admission); 
%metric(var=infection); 
%metric(var=res_noninfection); 
%metric(var=gas_noninfection); 
%metric(var=oral); 
%metric(var=injury); 
%metric(var=gen_noninfection); 

%macro metric (var=); 
*opioid_dosage_g (model1); 
ods select Diffs; 
proc genmod data=b._fin; 
class opioid_dosage_g(ref='0') sex_type income preterm low_birth region birth_season delivery_type parity; 
model &var._cnt=opioid_dosage_g age sex_type income preterm low_birth region birth_season delivery_type
parity smm_score admission_n outpatient_n/dist=poisson link=log offset=_log; 
lsmeans opioid_dosage_g / exp cl diff; run; 

*opioid_dosage_g (model2);  
ods select Diffs; 
proc genmod data=b._fin; 
class opioid_dosage_g(ref='0') sex_type byear_g income preterm low_birth region birth_season delivery_type parity mom_np mom_sud; 
model &var._cnt=opioid_dosage_g age byear_g sex_type income preterm low_birth region birth_season delivery_type
parity smm_score admission_n outpatient_n mom_np mom_sud twin/dist=poisson link=log offset=_log; 
lsmeans opioid_dosage_g / exp cl diff; run; 
%mend;
%metric(var=admission); 
%metric(var=infection); 
%metric(var=res_noninfection); 
%metric(var=gas_noninfection); 
%metric(var=oral); 
%metric(var=injury); 
%metric(var=gen_noninfection); 


*Table S5; 
%macro metric (var=); 
*opioid (model1); 
ods select Diffs; 
proc genmod data=ps_sibling; 
class opioid(ref='0') sex_type byear_g income preterm low_birth region birth_season delivery_type parity; 
model &var._cnt=opioid age byear_g sex_type income preterm low_birth region birth_season delivery_type
parity smm_score admission_n outpatient_n/dist=poisson link=log offset=_log; 
lsmeans opioid / exp cl diff; run; 

*opioid (model2);  
ods select Diffs; 
proc genmod data=ps_sibling; 
class opioid(ref='0') sex_type byear_g income preterm low_birth region birth_season delivery_type parity mom_np mom_sud; 
model &var._cnt=opioid age byear_g sex_type income preterm low_birth region birth_season delivery_type
parity smm_score admission_n outpatient_n mom_np mom_sud twin/dist=poisson link=log offset=_log; 
lsmeans opioid / exp cl diff; run; 
%mend;
%metric(var=admission); 
%metric(var=infection); 
%metric(var=res_noninfection); 
%metric(var=gas_noninfection); 
%metric(var=oral); 
%metric(var=injury); 
%metric(var=gen_noninfection); 

%macro metric (var=); 
*opioid_dosage_g (model1); 
ods select Diffs; 
proc genmod data=b._sibling; 
class opioid_dosage_g(ref='0') sex_type byear_g income preterm low_birth region birth_season delivery_type parity; 
model &var._cnt=opioid_dosage_g age byear_g sex_type income preterm low_birth region birth_season delivery_type
parity smm_score admission_n outpatient_n/dist=poisson link=log offset=_log; 
lsmeans opioid_dosage_g / exp cl diff; run; 

*opioid_dosage_g (model2);  
ods select Diffs; 
proc genmod data=b._sibling; 
class opioid_dosage_g(ref='0') sex_type byear_g income preterm low_birth region birth_season delivery_type parity mom_np mom_sud; 
model &var._cnt=opioid_dosage_g age byear_g sex_type income preterm low_birth region birth_season delivery_type
parity smm_score admission_n outpatient_n mom_np mom_sud twin/dist=poisson link=log offset=_log; 
lsmeans opioid_dosage_g / exp cl diff; run; 
%mend;
%metric(var=admission); 
%metric(var=infection); 
%metric(var=res_noninfection); 
%metric(var=gas_noninfection); 
%metric(var=oral); 
%metric(var=injury); 
%metric(var=gen_noninfection); 


*Table S7; 
%macro metric (var=); 
ods select Diffs; 
proc genmod data=b._sibling2; 
class &var(ref='0') sex_type byear_g income preterm low_birth region birth_season delivery_type parity; 
model admission_cnt=&var age byear_g sex_type income preterm low_birth region birth_season delivery_type
parity smm_score admission_n outpatient_n/dist=poisson link=log offset=_log; 
lsmeans &var / exp cl diff; run; 

ods select Diffs; 
proc genmod data=b._sibling2; 
class &var(ref='0') sex_type byear_g income preterm low_birth region birth_season delivery_type parity mom_np mom_sud; 
model admission_cnt=&var age byear_g sex_type income preterm low_birth region birth_season delivery_type
parity smm_score admission_n outpatient_n mom_np mom_sud twin/dist=poisson link=log offset=_log; 
lsmeans &var / exp cl diff; run; 
%mend; 
%metric(var=opioid);
%metric(var=opioid_period);
%metric(var=opioid_dosage_g);
%metric(var=opioid_sum_g);
%metric(var=opioid_count_g);
%metric(var=final);
%metric(var=opioid_type);


*Table S8; 
%macro metric (var=); 
ods select Diffs; 
proc genmod data=b._matching; 
class &var(ref='0') sex_type byear_g income region birth_season parity; 
model admission_cnt=&var age sex_type byear_g income region birth_season
parity smm_score admission_n outpatient_n/dist=poisson link=log offset=_log; 
lsmeans &var / exp cl diff; run; 

ods select Diffs; 
proc genmod data=b._matching; 
class &var(ref='0') sex_type byear_g income region birth_season parity mom_np mom_sud; 
model admission_cnt=&var age byear_g sex_type income region birth_season
parity smm_score admission_n outpatient_n mom_np mom_sud twin/dist=poisson link=log offset=_log; 
lsmeans &var / exp cl diff; run; 
%mend;
%metric(var=opioid);
%metric(var=opioid_dosage_g);

%macro metric (var=); 
ods select Diffs; 
proc genmod data=b._sibling; 
class &var(ref='0') sex_type byear_g income region birth_season parity; 
model admission_cnt=&var age sex_type byear_g income region birth_season
parity smm_score admission_n outpatient_n/dist=poisson link=log offset=_log; 
lsmeans &var / exp cl diff; run; 

ods select Diffs; 
proc genmod data=b._sibling; 
class &var(ref='0') sex_type byear_g income region birth_season parity mom_np mom_sud; 
model admission_cnt=&var age byear_g sex_type income region birth_season
parity smm_score admission_n outpatient_n mom_np mom_sud twin/dist=poisson link=log offset=_log; 
lsmeans &var / exp cl diff; run; 
%mend; 
%metric(var=opioid);
%metric(var=opioid_dosage_g);


*Table S9; 
%macro metric (var=); 
proc sort data=_matching; by &var; run; 

ods select Diffs; 
proc genmod data=_matching; 
by &var; 
class opioid(ref='0') sex_type byear_g income preterm low_birth region birth_season delivery_type parity; 
model admission_cnt=opioid age byear_g sex_type income preterm low_birth region birth_season delivery_type
parity smm_score admission_n outpatient_n/dist=poisson link=log offset=_log; 
lsmeans opioid / exp cl diff; run; 

ods select Diffs; 
proc genmod data=_matching; 
by &var; 
class opioid(ref='0') sex_type byear_g income preterm low_birth region birth_season delivery_type parity mom_np mom_sud; 
model admission_cnt=opioid age byear_g sex_type income preterm low_birth region birth_season delivery_type
parity smm_score admission_n outpatient_n mom_np mom_sud twin/dist=poisson link=log offset=_log; 
lsmeans opioid / exp cl diff; run; 
%mend; 
%metric(var=age_g);
%metric(var=region);
%metric(var=income);
%metric(var=parity);
%metric(var=smm_g);
%metric(var=delivery_type);
%metric(var=admission_g);
%metric(var=outpatient_g);
%metric(var=mom_np);
%metric(var=mom_sud);
%metric(var=twin_g);
%metric(var=sex_type);
%metric(var=birth_season);
%metric(var=byear_g);
%metric(var=preterm);
%metric(var=low_birth);