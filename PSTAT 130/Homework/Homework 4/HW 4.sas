*Setup;
libname hw '/home/u64421178/homework';
LIBNAME data1 '/home/u64421178/data1';

/*
Programming Assignment
1. The shop.xlsx file posted on Canvas has a worksheet named ‘transactions’ that
contains coffee shop transactions.

a) Write an IMPORT procedure to create a SAS data set named transactions from
the Excel file. Import the worksheet named ‘transactions’.
*/
proc import datafile='/home/u64421178/homework/shop.xlsx'
    out=transactions
    dbms=xlsx
    replace;
    sheet='transactions';
run;


/*
b) Create a listing report displaying the descriptor portion of the transactions data
set. Display the date and time but do not display page numbers.
*/

ods listing file='/home/u64421178/homework/Homework 4/transactions_contents.lst';

options nonumber date;

proc contents data=work.transactions;
run;

ods listing close;
/*
c) Now create an html report displaying the data portion of the transactions data
set.
*/

proc print data=work.transactions;
run;

/*
2. Use the transactions data set created in Exercise 1.
a) Create a SAS data set named transactions2 that reads in the transactions
data set. Then do the following in transactions2:

i. Create a variable named Store that is assigned a value based on the value of the
Location variable:
 Airport: AP
 Campus: CP
 Downtown: DT
 Suburb: SB
 Uptown: UP

ii. Create a variable named Bill that categorizes the values of Amount as follows:
 ‘Less than $10’
 ‘Between $10 and $20’
 ‘More than $20’

iii. The transactions2 dataset should contain all the variables except Age.
*/
data transaction2;
	set work.transactions(drop=Age);
	if Location = 'AP' then Store = 'Airport';
	else if Location = 'CP' then Store = 'Campus';
	else if Location = 'DT' then Store = 'Downtown';
	else if Location = 'SB' then Store = 'Suburb';
	else if Location = 'UP' then Store = 'Uptown';
	
	if Amount < 10 then Bill = 'Less than $10';
	else if 10 < Amount < 20 then Bill = 'Between $10 and $20';
	else if Amount > 20 then Bill = 'More than $20';
run;


/*
b) Now create a report using the transactions2 data set:

i. Add an appropriate title.

ii. Suppress the Obs. column.

iii. Display the variables Date, Store, TID, Payment, Bill, Amount, and Tip (in this
order).

iv. Display the values of Date in the form of ‘03FEB2026’.

v. Display the values of Amount and Tip with dollar signs, and two decimal places.

vi. Display the following column headers: ‘Transaction Date’ for Date, ‘Store
Location’ for Store, ‘Transaction ID’ for TID, ‘Payment Type’ for Payment, ‘Bill’
for Bill, ‘Purchase Amount’ for Amount, and ‘Tip Amount’ for Tip.
*/


ods listing file='/home/u64421178/homework/Homework 4/Transactions.lst';

title 'Transactions Stores Info';

proc print data=transaction2 noobs label;
	var Date Store TID Payment Bill Amount Tip;
	format  Date date9.
			Amount Tip dollar12.2;
	label	Date = 'Transaction Date'
			Store = 'Store Location'
			TID = 'Transaction ID'
			Payment = 'Payment Type'
			Bill = 'Bill'
			Amount = 'Purchase Amount'
			Tip = 'Tip Amount'
			;
run;

ods listing close;

/*
c) Look at the report from part B. What is the problem with some of the values of
Store and Bill?
*/

*The values of Store and Bill are cut off.;

/*
d) Modify the code from part A to fix this problem (highlight the updated code in your
pdf file). Hint: use a format or length statement. Rerun your updated code and the
code from part B. Check the output to see if the problem has been fixed.
*/

data transaction2;
	set work.transactions(drop=Age);
	*Change the length of the variables and create them at the same time;
	length Store $9
	 	   Bill $19
	 	   ;
	
	if Location = 'AP' then Store = 'Airport';
	else if Location = 'CP' then Store = 'Campus';
	else if Location = 'DT' then Store = 'Downtown';
	else if Location = 'SB' then Store = 'Suburb';
	else if Location = 'UP' then Store = 'Uptown';
	
	if Amount < 10 then Bill = 'Less than $10';
	else if 10 < Amount < 20 then Bill = 'Between $10 and $20';
	else if Amount > 20 then Bill = 'More than $20';
	
	*Change how many char are shown in display but not change the length of the variables;
	format Store $9.
		   Bill $19.
		   ;
run;


/*
e) Use the updated transactions2 data set from part D. Create a SAS data set
named transactions3 from transactions2 that only reads in the variables
TID, Date, Amount, Payment, Location, Tip, Store, and Bill. In this new data set:

i. Permanently assign a format to Amount and Tip that displays the values with
dollar signs and two decimal places.

ii. Permanently assign a format to Date that displays the values in the form of
‘02/03/26’.

iii. Create a new variable called Total that equals Amount + Tip.

iv. Create a new variable called TipLevel that is assigned the value (see below) that
corresponds to the value of Tip/Amount:
 Less than 15%
 Between 15% and 20%
 More than 20%
Note: Make sure to format the variable TipLevel appropriately so that each
value displays fully.
*/

data transactions3;
	set transaction2(keep=TID Date Amount Payment Location Tip Store Bill);
	format Amount Tip dollar12.2
		   Date mmddyy8.
		   ;
 	Total = Amount + Tip;
 	
 	length TipLevel $20;
 	
 	if Tip / Amount < 0.15 then TipLevel = 'Less than 15%';
 	else if 0.15 < Tip / Amount < 0.20 then TipLevel = 'Between 15% and 20%';
 	else if Tip / Amount > 0.20 then TipLevel = 'More than 20%';
 	
run;

/*
f) Now create a report using the transactions3 data set.
i. Add an appropriate title.

ii. Group the values (alphabetically) by Store. Display the different groups on
separate pages.

iii. Within each value of Store, sort the observations by TipLevel (alphabetically),
and then by Date (most recent to least recent).

iv. Only display TipLevel, Date, TID, Payment, Amount, Tip, and Total (in this
order).

v. Use ‘Store Location’ as the label for Store. Display the following column
headers: ‘Tip Level’ for TipLevel, ‘Transaction Date’ for Date, ‘Transaction ID’ for
TID, ‘Payment Type’ for Payment, ‘Purchase Amount’ for Amount, ‘Tip Amount’
for Tip, and ‘Total Transaction Amount’ for Total.

vi. Do not display the Obs. column. Display the number of observations for each
group at the bottom of the group.

vii. Display the values of Total with dollar signs and 2 decimal places.
*/

ods listing file='/home/u64421178/homework/Homework 4/transactions_grouped_tiplvl.lst';

title 'Transactions Grouped Sorted with Tip Level';

*Sort first;
proc sort data=transactions3 out=sorted_transactions3;
	by Store TipLevel descending Date;
run;

*Create report;
proc print data=sorted_transactions3 label noobs N;
	by Store;
	pageby Store;
	var TipLevel Date TID Payment Amount Tip Total;
	label	Store = 'Store Location'
			TipLevel = 'Tip Level'
			Date = 'Transaction Date'
			TID = 'Transaction ID'
			Payment = 'Payment Type'
			Amount = 'Purchase Amount'
			Tip = 'Tip Amount'
			Total = 'Total Transaction Amount'
			;
	format Total dollar12.2;
run;

ods listing close;


