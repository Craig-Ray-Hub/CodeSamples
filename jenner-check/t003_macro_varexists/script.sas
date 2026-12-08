%macro VarExists(data=,var=);
  /******************************************************************
  /* THIS MACRO DETERMINES THE VARIABLE &VAR IN DATASET &DATA EXISTS.
  /* THE MARCO SETS GLOBAL &VAREXISTS=1 IF IT EXISTS, 0 OTHERWISE.
  /******************************************************************/
  %global VarExists;
  %local dsid varnum;
  %let dsid=%sysfunc(open(&data));
  %let varnum=%sysfunc(varnum(&dsid,&var));
  %if &varnum^=0 %then %let VarExists=1;
  %else %let VarExists=0;
  %if &dsid>0 %then %let rc=%sysfunc(close(&dsid));
%mend VarExists;

%macro vartype(data=,var=);
  /******************************************************************
  /* THIS MACRO DETERMINES THE VARIABLE TYPE OF PARAMETER &VAR
  /* FROM DATASET &DATA.
  /* THE VARIABLE TYPE IS RETURNED IN GLOBAL MACRO VARIABLE &VARTYPE.
  /* VALUES OF &VARTYPE = C OR N (FOR CHARACTER OR NUMERIC)
  /******************************************************************/
  %global vartype;
  %local dsid varnum;
  %let dsid=%sysfunc(open(&data));
  %let varnum=%sysfunc(varnum(&dsid,&var));
  %let vartype=%sysfunc(vartype(&dsid,&varnum));
  %if &dsid>0 %then %let rc=%sysfunc(close(&dsid));
%mend vartype;

%macro varlen(data=,var=);
  /******************************************************************
  /* THIS MACRO DETERMINES THE VARIABLE LENGTH OF PARAMETER &VAR
  /* FROM DATASET &DATA.
  /* THE VARIABLE LENTGH IS RETURNED IN GLOBAL MACRO VARIABLE &VARTYPE.
  /* VALUES OF &VARLEN 
  /******************************************************************/
  %global varlen;
  %local dsid varnum;
  %let dsid=%sysfunc(open(&data));
  %let varnum=%sysfunc(varnum(&dsid,&var));
  %let varlen=%sysfunc(varlen(&dsid,&varnum));
  %if &dsid>0 %then %let rc=%sysfunc(close(&dsid));
%mend varlen;

%VarExists(data=sashelp.class,var=Height)
%put HEIGHT_EXISTS=&VarExists;
%VarExists(data=sashelp.class,var=Bogus)
%put BOGUS_EXISTS=&VarExists;
%vartype(data=sashelp.class,var=Name)
%put NAME_TYPE=&vartype;
%varlen(data=sashelp.class,var=Name)
%put NAME_LEN=&varlen;
