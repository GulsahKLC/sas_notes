/* Adapted from sas_applications_all/note/applications/macro.sas.
   These two macro definitions and their invocations are unchanged from
   the original: %add uses %eval to add two macro-variable arguments and
   %put the result, and %print_numbers loops %do i=1 %to 10 writing each
   number to the log. Nothing in this excerpt touched CAS or an external
   library, so no substitution was needed beyond selecting this slice. */

/* iki sayısı tolayan bir makro */

%macro add(a,b);
%let result=%eval(&a + &b);   /*  %eval fonksiyonu, sayısal ifadeleri değerlendirir.*/
%put result of adding &a and &b is: &result;

%mend add;
%add (5, 7);

/*
1'den 10'a kadar olan sayıları loga yazdırmak için bir makro döngüsü oluşturun.
*/

%macro print_numbers;
	%do i=1 %to 10;
		%put Number: &i;
		%end;
	%mend print_numbers;

	%print_numbers;
