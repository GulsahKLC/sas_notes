/* Adapted from sas_applications_all/note/applications/macro.sas.
   The original opened with a CAS session (CAS MYSESSION; CASLIB _ALL_
   ASSIGN;) before this macro-variable filtering example. That session
   setup is dropped here since sashelp.cars needs no CAS session; the
   %LET assignments, the WHERE filter that references them, and the
   %put/&myVar demonstration below are unchanged from the original. */

/* proc print ile macro yazımı*/

%let type=Truck; /* Assigns the value "Truck" to the macro variable type */
%let hp=250; /* Assigns the value 250 to the macro variable hp */

proc print data=sashelp.cars;
   var Make Model MSRP Horsepower; /* Specifies variables to be printed */
   where Type="&type" and Horsepower>&hp; /* Filters the data */
run;

/* %put */
%let myVar=Hello World;

%put NOTE: This is a note message.;
%put &myVar;
/* --- output: Hello World */
