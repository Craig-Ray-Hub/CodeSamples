%macro T0_Frequencies(data=&State._Report,
                     var=,
                     out=,
		     id=file,  /* DEFAULT FOR REPORT 1 TABLES, CAN BE OVERRIDDEN */
		     by=,
                     weight=);
/**********************************************************************************
 Macro Name:  T0_Frequencies.sas
 Programmer:  CKR	
 Project:     NATS 2021
 Created:     February 2022
 Last Updated:  	

 Macro purpose:	Computes frequencies for input data and transposes the output to a single record 
***********************************************************************************/

  proc freq data=&data;
    tables &id*&var/noprint missing out=&out;
	%if &by ^= %then
	%do;
          by &by;
	%end;
	%if &weight^= %then
	%do;
          weight &weight;
	%end;
  run;

  /* OUTPUT ONE RECORD WITH VARIABLE NAMES BASED ON VALUES OF FILE/CERT_CAT */
  proc transpose data=&out out=t&out;
	id &id &var;
	var count;
	%if &by ^= %then
	%do;
          by &by;
	%end;
  run;  
%mend T0_Frequencies;


data MD_Report;
  input file cert_cat $;
  datalines;
1 11
1 11
1 12
1 21
2 11
2 21
2 21
2 22
;
run;

%let State=MD;
%T0_Frequencies(var=cert_cat,out=Freq_TP)

proc print data=Freq_TP noobs;
run;
proc print data=tFreq_TP noobs;
run;
