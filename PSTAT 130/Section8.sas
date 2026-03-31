* 0. Setting up library ;

LIBNAME data1 '/home/u63367253/data1';



* 1. OUTPUT: control when and how each row is output;

* 1.a. First inspect the data; 
PROC PRINT DATA=data1.flightrevenue_italy; 
RUN; 

*Create a new dataset with current and projected sales;
DATA revenue_years;
SET data1.flightrevenue_italy; *SAS reads the data one observation at a time;
Year=2026;
OUTPUT; *Output the current row;
Year=2027;
totalsales = totalsales + 1000000000; *Projection: sales grow by 1B;
OUTPUT; *Output the row again with the new changes; 
RUN; *Move on to the next row. Keep going until the last one;

PROC PRINT DATA=revenue_years; 
RUN;


* Let's add more years; 
DATA revenue_years;
SET data1.flightrevenue_italy;
Year=2026;
OUTPUT;
Year=2027;
totalsales=totalsales*1.1;
OUTPUT;
Year=2028;
totalsales=totalsales*0.8;
OUTPUT;
RUN;

PROC PRINT DATA=revenue_years; 
RUN;


* 1.b. Output to multiple datasets in a single DATA step; 

* Creating a dataset for each quarter;
DATA Winter Spring Summer Fall;
SET data1.flightrevenue_italy;
IF month in ('Jan','Feb','Mar') THEN OUTPUT Winter;
ELSE IF month in ('Apr','May','Jun') THEN OUTPUT Spring;
ELSE IF month in ('Jul','Aug','Sep') THEN OUTPUT Summer;
ELSE IF month in ('Oct','Nov','Dec') THEN OUTPUT Fall;
RUN;

PROC PRINT DATA=Winter; RUN;
PROC PRINT DATA=Spring; RUN;
PROC PRINT DATA=Summer; RUN;
PROC PRINT DATA=Fall; RUN;


* Use dataset options KEEP and DROP; 

* Creating separate datasets with different variables;
DATA Winter Spring(DROP=month) Summer(DROP=totalsales) Fall;
SET data1.flightrevenue_italy;
IF month in ('Jan','Feb','Mar') THEN OUTPUT Winter;
ELSE IF month in ('Apr','May','Jun') THEN OUTPUT Spring;
ELSE IF month in ('Jul','Aug','Sep') THEN OUTPUT Summer;
ELSE IF month in ('Oct','Nov','Dec') THEN OUTPUT Fall;
RUN;

PROC PRINT DATA=Winter; RUN;
PROC PRINT DATA=Spring; RUN;
PROC PRINT DATA=Summer; RUN;
PROC PRINT DATA=Fall; RUN;


* 2. Running totals: RETAIN, SUM function and SUM statement;

* 2.a. Example: how can I calculate the change in monthly sales?;
DATA revenue_difference;
SET data1.flightrevenue_italy;
difference = totalsales - totalsales2; *totalsales2 initially doesn't exist, so difference starts as missing;
totalsales2 = totalsales; *now it gets created using the current row;
RETAIN; *keeps current values of calculated variables for the next row;
RUN; *move on to next row;

PROC PRINT DATA=revenue_difference;
FORMAT difference COMMAX14.;
RUN;

* 2.b. Running totals: SUM function;
DATA revenue_cumulative;
SET data1.flightrevenue_italy;
Cumulative = SUM(Cumulative, totalsales);
RETAIN; *Remember to write 'retain' so that Cumulative is retained for the next row;
RUN;

PROC PRINT DATA=revenue_cumulative;
FORMAT Cumulative COMMAX14.;
RUN;

* 2.c. Running totals: SUM statement;
DATA revenue_cumulative2;
SET data1.flightrevenue_italy;
Cumulative + totalsales; * 'Cumulative' doesnt exist: SAS creates it to acumulate totalsales;
RUN; *No need to use RETAIN when using SUM statement;

PROC PRINT DATA=revenue_cumulative2;
FORMAT Cumulative COMMAX14.;
RUN;

* 2.d. Running totals: for each category using BY;

* Lets create a quarter variable first ;
DATA revenue_quarter;
SET data1.flightrevenue_italy;
IF month in ('Jan','Feb','Mar') THEN Quarter=1; 
ELSE IF month in ('Apr','May','Jun') THEN Quarter=2; 
ELSE IF month in ('Jul','Aug','Sep') THEN Quarter=3; 
ELSE IF month in ('Oct','Nov','Dec') THEN Quarter=4;
run;

PROC PRINT DATA=revenue_quarter; 
RUN;

* Running totals per quarter;
DATA revenue_cumulative3;
SET revenue_quarter;
BY quarter; *BY allows us to use first.quarter. If needed, remember to sort beforehand;
IF first.quarter THEN CumulativeQuarter=0; *Restart cumulative sales at the beginning of each quarter;
CumulativeQuarter + totalsales; * SUM STATEMENT: accumulating sales in variable CumulativeQuarter;
RUN;

PROC PRINT DATA=revenue_cumulative3;
FORMAT CumulativeQuarter COMMAX14.;
RUN;




