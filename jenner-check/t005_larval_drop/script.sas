/* Larval drop study analysis - mock data replaces Excel import */
/* Original: PROC IMPORT from "Larvae Drop 2019.xlsx" */

data drop;
input Site $ date_collected date9. rep n_hwa date_larvae_collected date9. n_larvae;
format date_collected date_larvae_collected date9.;
cards;
SiteA 15mar2019 1 12 22mar2019 8
SiteA 15mar2019 2 15 22mar2019 11
SiteA 22mar2019 1 18 29mar2019 14
SiteA 22mar2019 2 10 29mar2019 6
SiteB 15mar2019 1 20 22mar2019 18
SiteB 15mar2019 2 25 22mar2019 22
SiteB 22mar2019 1 30 29mar2019 27
SiteB 22mar2019 2 28 29mar2019 24
SiteC 15mar2019 1 8 22mar2019 5
SiteC 29mar2019 1 14 05apr2019 10
;

proc sort data=drop;
by Site date_collected;

proc print data=drop;
  title 'HWA Larval Drop Raw Data';
run;

proc means noprint data=drop;
var n_hwa n_larvae;
output out=drop_sum
mean=n_hwa n_larvae
sum=sum_n_hwa sum_n_larvae;
by Site date_collected;

data drop2;
set drop_sum;
ln_hwa_ratio = sum_n_larvae / n_hwa;
ln_hwa_perc = ln_hwa_ratio * 100;

proc print data=drop2;
  title 'Larval to HWA Ratio by Site and Collection Date';
run;
