/* Adapted from churn_analysis.sas.
   The original read Churn_Predictions.csv via a SAS Studio FILESRVC path
   (FILENAME REFFILE FILESRVC FOLDERPATH=...) and persisted results to a CAS
   library (cas casoto; caslib _all_ assign; proc casutil ... promote/save).
   Those two pieces are Viya/CAS session infrastructure, not analysis logic.
   This bundle carries a small inline sample with the same columns (same
   shape as the repo's dataset/Churn_Predictions.csv) via DATALINES instead
   of PROC IMPORT, and drops the CAS session/casutil calls. Every PROC step
   and the DATA step logic below (feature engineering, missing-value
   handling, Geography recoding, ShortGender) are unchanged from the
   original. */

data work.import;
    length Surname $ 20 Geography $ 10 Gender $ 6;
    input RowNumber CustomerId Surname $ CreditScore Geography $ Gender $
          Age Tenure Balance NumOfProducts HasCrCard IsActiveMember
          EstimatedSalary Exited;
    datalines;
1 90000001 Anderson 650 France Female 42 2 0 1 1 1 101000.00 1
2 90000002 Baker 608 Spain Female 41 1 83000.50 1 0 1 112000.00 0
3 90000003 Chapman 502 France Female 42 8 159000.60 3 1 0 113000.00 1
4 90000004 Douglas 699 France Female 39 1 0 2 0 0 93000.00 0
5 90000005 Ellison 850 Spain Female 43 2 125000.00 1 1 1 79000.00 0
6 90000006 Foster 645 Spain Male 44 8 113000.00 2 1 0 149000.00 1
7 90000007 Grant 822 France Male 50 7 0 2 1 1 10000.00 0
8 90000008 Harris 376 Germany Female 29 4 115000.00 4 1 0 119000.00 1
9 90000009 Ingram 501 France Male 44 4 142000.00 2 0 1 74000.00 0
10 90000010 Jenkins 684 France Male 27 2 134000.00 1 1 1 71000.00 0
11 90000011 Keller 528 France Male 31 6 102000.00 2 0 0 80000.00 0
12 90000012 Lawson 497 Spain Male 24 3 0 2 1 0 76000.00 0
13 90000013 Morgan 476 France Female 34 10 0 2 1 0 26000.00 0
14 90000014 Nelson 549 France Female 25 5 0 2 0 0 190000.00 0
15 90000015 Owens 635 Spain Female 35 7 0 2 1 1 65000.00 0
16 90000016 Parker 616 Germany Male 45 3 143000.00 2 0 1 64000.00 0
17 90000017 Quinn 653 Spain Male 58 1 132000.00 1 1 0 5000.00 1
18 90000018 Reed 549 Spain Female 24 9 0 2 1 1 14000.00 0
19 90000019 Simmons 587 Spain Male 45 6 0 1 0 0 158000.00 0
20 90000020 Turner 726 France Female 24 6 0 2 1 1 54000.00 0
;
run;

PROC CONTENTS DATA=WORK.IMPORT; RUN;

proc print data=work.import (obs=5);
run;

proc means data=work.import;
    var CreditScore Age Tenure Balance EstimatedSalary;
run;

proc freq data=work.import;
    tables Geography Gender HasCrCard IsActiveMember Exited;
run;

proc sgplot data=work.import;
    histogram Age;
    density Age;
run;

proc sgscatter data=work.import;
    matrix Age Balance CreditScore EstimatedSalary;
run;

data cleaned;
    set work.import;
    /* Feature engineering example */
    ExperienceScore = Age * Tenure;
    /* Handle missing values */
    if missing(Balance) then Balance = 0;
run;

/* region da bulunan ülkeler hangileri */
proc sql;
    select distinct Geography
    from work.import;
quit;

data churn;
    set work.import;
  if Geography = 'France' then Geo = 'FR';
    else if Geography = 'Germany' then Geo = 'GR';
    else if Geography = 'Spain' then Geo = 'SPN';
run;

/* Let's write the shortened values of the Gender column into a new column */

data churn;
    set churn;
    ShortGender = substr(Gender, 1, 1);
run;

proc print data=churn (obs=5);
run;
