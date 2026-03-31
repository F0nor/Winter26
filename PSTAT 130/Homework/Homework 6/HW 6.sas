libname hw6 '/home/u64421178/homework/Homework 6';

/*
The payroll data set posted on Canvas contains information on employee payroll at a small
company.
1. PROC MEANS: Use the payroll data set.
a) Use the MEANS procedure (with default options) to create a report of summary
statistics.
*/

proc means data=hw6.payroll;
run;


/*
b) Which variables are displayed in the report? Does this represent all of the variables in
the data set?

There are 207 variables

c) Which variable(s), if any, would you want to exclude from the analysis (i.e. should not
have summary statistics)?

d) Now run the MEANS procedure again, but this time only analyze the variables Salary
and Performance. Display the following statistics (with no decimal places): frequency
count, mean, standard deviation, min, median, and max.
*/


proc means data=hw6.payroll n mean stddev min median max;
var Salary Performance;
run;
 

/*
e) Take a look at this report and at the data set. What is unusual about the range for
Performance?

What is odd is that the maximum for performance is crazy high but its minimum is only 60 and the median only 81.

f) Modify the code from part D to display summary statistics for the subgroups of
Department. Do not presort the data set. How many tables are in this report? How
many observations have a Department value of ‘Sales’?
*/



proc means data=hw6.payroll n mean stddev min median max;
var Salary Performance;
class Department;
run;

/*
2. PROC FREQ: Use the payroll data set.
a) Use the FREQ procedure (with default options) to create a frequency report. For this
part only, do not include a screenshot of the output. How many frequency tables are
displayed? Does this represent all of the variables in the data set?
*/

proc freq data=hw6.payroll;
run;

/*
b) Create a frequency report with only the following tables: Department and Title. How
many missing values does each variable have?
*/

proc freq data=hw6.payroll;
table Department Title;
run;

/*
c) Create a two-way frequency table of Department by Title. What do you notice about
the values of Title?
*/

proc freq data=hw6.payroll;
tables Department * Title;
run;

/*
d) Create an updated two-way frequency table of Department by Title, where the
inconsistent values of Title are fixed by applying an appropriate user-defined format.
*/

proc format;
	value $Capitalize 
		'analyst' = 'Analyst'
		'coordinator' = 'Coordinator'
		'engineer' = 'Engineer'
		'manager' = 'Manager'
		;
run;

proc freq data=hw6.payroll;
tables Department * Title;
format Title $Capitalize.;
run;
			


/*
3. PROC TABULATE: Use the payroll data set. Apply the user-defined format from Problem
2D when using the associated variable.
a) Create a user-defined format that assigns the following categories for Performance:
‘Outstanding’ (for values 98-100), ‘Excellent’ (for values 90-97), ‘Great’ (for values 80-
89), ‘Good’ (for values 70-79), and ‘Fair’ (for values 60-69).
*/

proc format;
	value performFmt
		98 - 100 = 'Outstanding'
		90 - 97 = 'Excellent'
		80 - 89 = 'Great'
		70 - 79 = 'Good'
		60 - 69 = 'Fair'
		;
run;

/*
b) In a single PROC step, create a one-way table for the Performance categories with
default statistics, and a one-way table for Title that displays the mean Salary. Fix the
inconsistent values of Title, and exclude observations where the Performance is greater
than 100.
*/


proc tabulate data=hw6.payroll;
where Performance < 100;

class Performance Title;
var Salary;
table Performance;

table Title, Salary*mean;

format Title $Capitalize.;
run;

/*
c) Create a two-way table for Title by Performance. Fix the inconsistent values of Title,
and exclude observations where the Performance is greater than 100. Apply the format
from part A appropriately. Add totals to both dimensions.
*/

proc tabulate data=hw6.payroll;
where Performance < 100;
class Title Performance;
tables Title all, Performance all;
format Title $Capitalize.
	   Performance performFmt.;
run;


/*
d) What is the column variable and what is the row variable?

e) Which statistic is displayed in the table?

f) Now modify your code from part C so that the table displays the mean Salary.
*/

proc tabulate data=hw6.payroll;
where Performance < 100;
class Title Performance;
var Salary;
tables Title all, (Performance all)*Salary*mean;
format Title $Capitalize.
	   Performance performFmt.;
run;

/*
4. PROC REPORT: Use the payroll data set. Apply the user-defined formats from Problems
2D and 3A when using the associated variables.

a) Create a list report called payroll_list.lst that displays the Department, Title,
Performance, and Salary. Add an appropriate title. Do not display the date and time,
set the page numbers to start at 3. Fix the inconsistent values of Title, and exclude
observations where the Performance is greater than 100. Display the column header
‘Department’ for Department, ‘Job Title’ for Title, ‘Performance Rating’ for
Performance, and ‘Annual Salary’ for Salary. Display the values of Salary with commas
and no decimal places.
*/

ods listing file='/home/u64421178/homework/Homework 6/payroll_list.lst';

option nodate pageno=3;

proc report data=hw6.payroll;
title 'Payroll List';
column Department Title Performance Salary;
where Performance < 100;
define Department / 'Department';
define Title / 'Job Title' format=$Capitalize.;
define Performance / 'Performance Rating';
define Salary / 'Annual Salary' format=comma7.;
run;

ods listing close;

/*
b) Modify the code in part A to create a summary report called payroll_summary.lst that
combines observations on Department, Title, and Performance, and displays the mean
Salary. Additionally,
i. Place a line below the column headers.
ii. Add a total (mean) after each Title group. Add a double line above this value.
iii. Add a grand total (mean) at the end of the report. Add a single line above and
below this value.
iv. Display the following column headers: ‘Department’, ‘Job Title’, ‘Performance
Rating’, ‘Mean Annual Salary’.
*/


ods listing file='/home/u64421178/homework/Homework 6/payroll_summary.lst';

option nodate pageno=3;

proc report data=hw6.payroll headline;
title 'Payroll Summary';
column Department Title Performance Salary;
where Performance < 100;
define Department / group 'Department';
define Title / group 'Job Title' format=$Capitalize.;
define Performance / group 'Performance Rating' format=performFmt.;
define Salary / analysis mean 'Mean Annual Salary' format=comma7.;
break after Title /  summarize dol;
rbreak after / summarize ol ul;
run;

ods listing close;


