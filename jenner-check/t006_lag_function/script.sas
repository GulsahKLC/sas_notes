/* Adapted from sas_applications_all/note/applications/advance_technique.sas.
   This excerpt is self-contained in the original (inline DATALINES), so it
   runs unmodified: LAG1/LAG2 applied to a short numeric stream, then
   PROC PRINT with the original title. */

/* LAG FUNCTIONS */
/* LAG <n> (argument)*/
data one;
    input x @@;
    y=lag1(x);
    z=lag2(x);
    datalines;
 1 2 3 4 5 6
 ;
 proc print data=one;
    title 'LAG Output';
 run;
