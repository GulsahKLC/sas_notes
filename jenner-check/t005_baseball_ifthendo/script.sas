/* Adapted from sas_applications_all/note/applications/app2.sas.
   sashelp.baseball is a bundled reference table, so this excerpt runs
   unmodified from the original -- the IF-THEN-DO / OUTPUT split into three
   named tables by salary tier, and the trailing PROC PRINT/CONTENTS calls,
   including the original inline comment. */

/* for baseball
maaşı yüksek olanları ayrı bir tabloda tut
maası <500 ise x  */
data maaşı_yuksek x ;
	set sashelp.baseball;
	keep League Name Position Salary Team nHits nHome;

	if Salary<=500 then do; x="under_expectation";
		output x;
		end;
	else if Salary<1000 then do; x="average_expectation";
		output x;
		end;
	else do; x="overrate_expectation";
		output maaşı_yuksek;
		end;
run;

/* 2. bir deneme */
data under_expectation average_expectation maasi_yuksek;
	set sashelp.baseball;
	keep League Name Position Team nHits nHome;
	if Salary<=500 then do; x=1;
		output under_expectation;
		end;
	else if Salary<1000 then do; x=2;
		output average_expectation;
		end;
	else do;
         x=3;
		output maasi_yuksek;
		end;
run;

proc print data=maaşı_yuksek (obs=10);
run;

proc print data=maasi_yuksek (obs=10);
run;

proc contents data=sashelp.baseball;
run;
