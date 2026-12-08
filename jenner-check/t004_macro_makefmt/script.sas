%macro makefmt(fmtname=,data=,start=,label=,other=);
  data _fmtcntl;
    retain fmtname "&fmtname";
    set &data(rename=(&start=start)) end=lastrec;
	label=&label;
	output;
	%if &other ^= %then
	%do;
	  if lastrec then
	  do;
	    hlo='O';
		label="&other";
		output;
	  end;
	%end;
  run;
  proc format cntlin=_fmtcntl;
  run;
%mend makefmt;

data agegrp;
  input code $ desc $20.;
  datalines;
1 Under 1 year
2 1 to 4 years
3 5 to 12 years
;
run;

%makefmt(fmtname=$agegrp,data=agegrp,start=code,label=desc,other=Unknown)

data test;
  input code $;
  label=put(code,$agegrp.);
  datalines;
1
3
9
;
run;

proc print data=test noobs;
run;
