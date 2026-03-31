*Setup;
libname hw '/home/u64421178/homework';
LIBNAME data1 '/home/u64421178/data1';

/*Creating user made format, but SAS won't allow overlap so I 
had the third option changed to be more than 12,500
*/
proc format;
	value $Aid 'GR' = 'Grant'
		  	   'LO' = 'Loan'
		  	   'SC' = 'Scholarship'
		  	   'WS' = 'Work Study';
		  	   
	value amount low - 7500 = 'Less than $7,500'
				 7500 - 12500 = 'Between $7,500 and $12,500'
				 12500 - high = 'More than $12,500';
run;

*Print the data portion of financialaid;
proc print data=data1.financialaid;
run;
	
*Display the descriptor portion of financial aid;
proc contents data=data1.financialaid;

*d) Create a report using the FinancialAid data set;
*i. Outputs to a listing report and an html report;

*Creating a listing report;
ODS LISTING file ='/home/u64421178/homework/Homework 2/financialAid.lst';

*Create title at line 5, justified to the right, color red;
title h=5 c=red j=Right "Financial Aid Report";

*Display with no date, start at page 3 with number of lines per page = 95.;
options nodate pageno=3 ps=95;

*Print with no obs and set # of obs at bottom;
proc print data=data1.financialaid label noobs N;
var  ID Aid Source Major GPA AwardDate GraduationDate;
where GPA >= 2.5; *Filter students with GPA less than 2.5;
label	ID = 'Student ID'
		Aid = 'Aid Amount'
		Source = 'Aid Source'
		Major = 'Major'
		GPA = 'GPA'
		AwardDate = 'Award Date'
		GraduationDate = 'Projected Graduation Date'
		;
format 
	AwardDate MMDDYY10. 
	GraduationDate MMDDYY10.
	Aid amount.
	Source $Aid.
	;
run;

ODS LISTING close;





