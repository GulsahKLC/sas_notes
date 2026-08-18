/* Adapted from sas_applications_all/note/applications/app4.sas.
   The original queried an external sq.customer library
   (proc sql; create table Customer&State as select ... from sq.customer
   where State="&State" and CreditScore > &CreditMin; quit;) that isn't
   part of this repository. sq.customer is replaced here with a small
   inline mock table (work.customer, synthetic values, same column shape:
   CustomerID, Employed, Race, Married, State, CreditScore) built from a
   DATALINES DATA step, and the LIBNAME reference in the original query is
   swapped from sq.customer to work.customer. The %let macro-variable
   assignments and the macro-variable-driven PROC SQL WHERE clause that
   follow are otherwise unchanged from the original. */

data work.customer;
    length State $ 2 Race $ 10 Employed Married $ 1;
    input CustomerID State $ CreditScore Employed $ Married $ Race $;
    datalines;
1 GA 712 Y N White
2 GA 655 Y Y Black
3 GA 601 N N Asian
4 GA 780 Y Y White
5 FL 590 Y N Hispanic
6 FL 668 N N White
7 GA 699 Y Y Black
8 GA 640 Y N Asian
9 FL 720 Y Y White
10 GA 505 N N Hispanic
;
run;

/* sql macro variable */

%let State=GA;
%let CreditMin = 650;

/* macro dilinde yazımı */
proc sql;
    create table Customer&State as
        select CustomerID, Employed, Race, Married,
        State, CreditScore
        from work.customer
        where State="&State" and
        CreditScore > &CreditMin;
quit;

proc print data=Customer&State;
run;
