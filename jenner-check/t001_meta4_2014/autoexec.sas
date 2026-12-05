/* cap input rows for the captured run */
options obs=100;
/* stand-in for the Enterprise Guide helper macro: drop a table if it exists */
%macro _eg_conditional_dropds(dsname);
  %if %sysfunc(exist(&dsname)) %then %do;
    proc sql; drop table &dsname; quit;
  %end;
%mend _eg_conditional_dropds;
/* small mock of the census enrolment table the script reads */
libname DATADEED ".";
data DATADEED.BAS_MATRICULA;
  input NU_ANO_CENSO TP_SEXO TP_COR_RACA CO_REGIAO CO_UF CO_MUNICIPIO TP_DEPENDENCIA TP_LOCALIZACAO
        TP_TIPO_ATENDIMENTO_TURMA NU_IDADE_REFERENCIA IN_NECESSIDADE_ESPECIAL IN_ESPECIAL_EXCLUSIVA
        NU_DUR_AEE_MESMA_REDE NU_DUR_AEE_OUTRAS_REDES;
  datalines;
2014 1 1 3 35 3550308 2 1 1 8 1 0 0 0
2014 1 1 3 35 3550308 2 1 1 9 1 1 0 0
2014 1 1 3 35 3550308 2 1 2 10 1 0 120 0
2014 2 3 3 35 3550308 3 1 1 12 1 0 0 60
2014 2 3 3 35 3550308 3 1 1 6 1 0 0 0
2014 2 2 2 43 4314902 4 2 2 15 1 1 0 0
2014 1 4 2 43 4314902 1 1 1 5 1 0 0 0
2014 2 5 2 43 4314902 2 2 1 11 1 0 90 0
2014 1 0 3 35 3550308 2 1 1 7 0 0 0 0
2014 1 1 3 35 3550308 2 1 3 8 1 0 0 0
2014 1 1 3 35 3550308 2 1 1 30 1 0 0 0
2015 1 1 3 35 3550308 2 1 1 8 1 0 0 0
;
run;
