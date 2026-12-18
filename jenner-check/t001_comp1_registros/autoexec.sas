/* cap input rows for the captured run */
options obs=100;
/* sample tables standing in for the DEE library */
libname DEE "%sysfunc(pathname(work))";
data DEE.TD_ACC_TVRES_ITE_VA;
  input FOLIO $ CONCESIONARIO $ ANIO MES;
  datalines;
F001 ALFA 2020 1
F001 ALFA 2020 1
F001 ALFA 2020 2
F002 BETA 2020 1
F002 BETA 2020 1
F002 BETA 2020 1
F003 GAMA 2021 3
;
run;
data DEE.R1151H01_;
  input FOLIO $ CONCESIONARIO $ C070 C071;
  datalines;
F001 ALFA 2020 1
F001 ALFA 2020 1
F002 BETA 2020 1
F002 BETA 2020 1
F004 DELTA 2021 5
;
run;
