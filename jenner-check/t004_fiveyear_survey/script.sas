/*comment before code - kat*/
Options nonumber;

PROC FORMAT;
    VALUE q1f  5     = "Strongly Agree"
               4     = "Agree"
               3     = "Neutral"
               2     = "Disagree"
               1     = "Strongly Disagree"
               .     = "No Answer";
    value p1f  1="EDCS" 2="EDCI" 3="SPED" 4="EDAD" 5="EDEL" 6="EDSE" 8="ED.D.";
    value r1f  1="Fall (beginning)"
               2="Winter (midpoint)"
               3="Spring (end)";
    value s1f  1= "Advanced Programs"
               2= "Initial TED Programs";
    value t1f  1= "Main Campus"
               2= "Sub-Campus"
               3= "Online";
    value o1f  1="AY 2009-10"
               2="AY 2010-11"
               3="AY 2011-12"
               4="AY 2012-13"
               5="AY 2013-14"
               6="AY 2014-15"
               7="AY 2015-16"
               8="AY 2016-17"
               9="AY 2017-18";
run;

data prog6_1_9_1;
input q1-q12 @@;
program=6;
Term=1;
Year=9;
Campus=1;
array z q1-q12;
do over z;
if z=6 then z=.;
end;
cards;
3 2 1 3 3 1 2 3 4 4 2 1
2 2 3 2 1 1 3 3 3 3 1 2
3 4 3 4 4 2 4 2 4 4 2 3
5 5 5 5 5 6 5 5 5 5 5 5
3 4 5 2 3 3 2 1 3 3 3 1
4 4 5 4 4 6 4 3 3 3 3 3
4 . 3 3 3 2 4 3 4 4 3 3
5 4 4 3 2 6 5 2 5 5 4 3
3 3 4 4 4 6 2 2 2 3 3 3
4 3 2 3 3 6 3 3 4 4 4 2
;

data prog5_1_9_1;
input q1-q12 @@;
program=5;
Term=1;
Year=9;
Campus=1;
array z q1-q12;
do over z;
if z=6 then z=.;
end;
cards;
3 4 4 3 3 1 3 4 3 3 3 3
4 5 5 5 5 6 5 5 5 5 4 5
5 2 3 4 4 1 4 4 4 5 4 4
5 5 3 5 5 3 4 5 5 5 5 5
5 5 5 4 5 6 4 2 4 4 4 4
2 3 1 4 3 1 1 1 3 4 2 1
5 3 4 5 5 6 5 4 4 5 4 4
;

data all_data;
set prog6_1_9_1 prog5_1_9_1;
run;

proc means data=all_data mean std n;
  var q1-q12;
  class program;
  format program p1f.;
  title 'Five-Year Program Survey: Mean Item Scores by Program';
run;

proc freq data=all_data;
  tables program*q1 / nocum nopercent norow;
  format q1 q1f. program p1f.;
  title 'Response Distribution for Q1 by Program';
run;
