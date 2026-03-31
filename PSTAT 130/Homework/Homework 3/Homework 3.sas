*Setup;
libname hw '/home/u64421178/homework';
LIBNAME data1 '/home/u64421178/data1';
libname hw3 '/home/u64421178/homework/Homework 3';

/*
1. Use the corporate data set posted on Canvas. This data set contains corporate travel
expenses.

a) Sort the data set by Destination (reverse alphabetically), Purpose (alphabetically),
and Departure (most recent to least recent). Output the sorted data set into a
temporary data set called corporate_sorted.
*/

proc sort data=hw3.corporate out=hw3.corporate_sorted;
by descending Destination Purpose descending Departure;
run;

/*
b) Use the sorted data set to create a listing report that
*/

*Create the listing report;
ods listing file='/home/u64421178/homework/Homework 3/Corporate_sorted.lst';

*set date to appear and start page at 2;
options date pageno=2;

*Titles and footnote;
title1 'Corporate Travel Expenses';

title3 '- Miami Branch -';

footnote 'Sorted By Travel Destination, Travel Purpose, and Departure Date';

*create report to group by Destination and display num obs in each group, formatted and labeled;
proc print data=hw3.corporate_sorted label N;
by descending Destination;
var Purpose Departure Return Total;
label	Destination = 'Travel Destination'
		Purpose = 'Travel Purpose'
		Departure = 'Departure Date'
		Return = 'Return Date'
		Total = 'Total Expenses'
		;
format Departure Return mmddyy10.
	   Total dollar9.2  
	   ;
run;

*Note dollar counts the dollar sign as a character;


ods listing close;

/*
2. Reading Raw Data Using Formatted Input
a) Create a SAS data set named billing in the work library by writing a DATA step
that only uses formatted input to read in and create the following variables:
Location, PatientID, DOB, Height, Weight, Admission, Discharge, Bill, Provider, and
Department. Use pointer control AND an appropriate informat for each variable. Of
what type is the variable DOB? How are missing numeric values displayed?
*/

data work.billing;
infile '/home/u64421178/homework/Homework 3/billing.txt';
input @1 Location $11.
	  @14 PatientID $18.
	  @34 DOB Date10.
	  @45 Height 4.
	  @51 Weight 5.
	  @58 Admission Date8.
	  @67 Discharge Date8.
	  @76 Bill comma9.2
	  @87 Provider $12.
	  @101 Department $10.
	  ;
run;


*DOB is a numeric variable, and missing numeric values are displayed with a period;



/*
b) Read the log to answer the following questions:
i. How many records were read from the raw data file?

There were 182 records read from the raw file.

ii. How many observations does the resulting (output) SAS data set contain?

There are 182 observations in the SAS data set.

iii. How many variables does the resulting (output) SAS data set contain?

There are 10 variables in the SAS data set.
*/



/*
c) Create a listing report that displays the data portion of the data set. Assign an
appropriate title. Display page numbers starting at 4 and display the date and time.
Set the line size to 90. Display the values of DOB, Admission, and Discharge in the
form of ‘21JAN2026’.
*/

ods listing file='/home/u64421178/homework/Homework 3/billing.lst';

options pageno=4 date ls=90;

title 'Hospital Billing';

proc print data=work.billing;
format DOB Admission Discharge Date10.;
run;

ods listing close;


/*
3. Reading Raw Data Using Column Input
a) Create another SAS data set named billing2 in the work library by writing a
DATA step that only uses column input. Read in and create the following variables:
Location, PatientID, DOB, Height, Weight, Admission, Discharge, Bill, Provider, and
Department.
*/

data work.billing2;
infile '/home/u64421178/homework/Homework 3/billing.txt';
input  Location $ 1-11
	   PatientID $ 14-31
	   DOB $ 34-42
	   Height 45-48
	   Weight 51-55
	   Admission $ 58-64
	   Discharge $ 67-73
	   Bill $ 76-84
	   Provider $ 87-98
	   Department $ 101-110
	  ;
run;

/*
b) Create a report displaying the descriptor portion of the data set. Of what type is the
variable DOB? How are missing character values displayed?
*/


proc contents data=work.billing2;
run;

*DOB is of character type, and missing character values are displayed with a blank.;

/*
c) Create a listing report that displays the data portion of the data set. Do not display
the Obs. column. Do not display page numbers and do not display the date and
time. Set the page size to 82 and the line size to 115. Assign an appropriate title.
*/

ods listing file='/home/u64421178/homework/Homework 3/Hospital_billing.lst';

options nonumber nodate ps=82 ls=115;

title 'Hospital Billing';

proc print data=work.billing2 noobs;
run;

ods listing close;

/*
4. Changing Variable Attributes
a) Modify the DATA step from exercise 2A) to assign the following attributes:
i. Assign the label ‘Hospital Location’ to the Location variable.
ii. Assign the label ‘Patient ID’ to the Patient variable.
iii. Assign the label ‘Date of Birth’ to the DOB variable.
iv. Assign the label ‘Admission Date’ to the Admission variable.
v. Assign the label ‘Discharge Date’ to the Discharge variable.
vi. Assign the label ‘Total Bill’ to the Bill variable.

vii. Assign the label ‘Insurance Provider’ to the Provider variable.
viii. Assign a format that displays the values of the three date variables in the form
of mm/dd/yyyy.
ix. Run PROC CONTENTS to verify that the changes were made.
*/

*From 2A);
data work.billing;
infile '/home/u64421178/homework/Homework 3/billing.txt';
input @1 Location $11.
	  @14 PatientID $18.
	  @34 DOB Date10.
	  @45 Height 4.
	  @51 Weight 5.
	  @58 Admission Date8.
	  @67 Discharge Date8.
	  @76 Bill comma9.2
	  @87 Provider $12.
	  @101 Department $10.
	  ;
label Location = 'Hospital Location'
	  PatientID = 'Patient ID'
	  DOB = 'Date of Birth'
	  Admission = 'Admission Date'
	  Discharge = 'Discharge Date'
	  Bill = 'Total Bill'
	  Provider = 'Insurance Provider'
	  ;
informat DOB Admission Discharge mmddyy10.;
run;

proc contents data=work.billing;
run;



/*
b) Use PROC DATASETS to change the following attributes:
i. Assign the label ‘Date of Admission’ to the Admission variable.
ii. Assign the date9 format to the DOB variable.
iii. Run PROC CONTENTS to verify that the changes were made.

*/