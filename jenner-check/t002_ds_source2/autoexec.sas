options obs=100; /* cap input rows for the captured run */
libname ds2_sas "%sysfunc(pathname(work))"; /* course library pointed at a scratch location */
/* banks table, as created by cre8data.sas */
DATA ds2_sas.banks;
    LENGTH Name             $ 26
           Rate               8 ;
    INFILE DATALINES   TRUNCOVER DSD DLM=',';
    INPUT Name :$26. Rate :??COMMA10.;
datalines4;
Carolina Bank and Trust,0.0318
State Savings Bank,0.0321
National Savings and Trust,0.0328
;;;;
