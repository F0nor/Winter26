libname hw5 '/home/u64421178/homework/HW 5';

/*
The following SAS data sets, posted on Canvas, contain information on home sales in three
cities in Los Angeles: Irvine.sas7bdat, Pasadena.sas7bdat, and
SantaMonica.sas7bdat. Note that the name of each data set reflects the city of the
home sales contained in that data set.

a) Browse the descriptor portion of each of the three data sets.
How many variables and observations are in each data set?
Irvine 11 var and 99 obs
Pasadena ____________________________________
SantaMonica ____________________________________
PSTAT 130 W26
List the names of the variables in each data set.
Irvine ____________________________________
Pasadena ____________________________________
SantaMonica ____________________________________
*/

proc contents data = hw5.irvine;
run;

proc contents data =hw5.pasadena;
run;

proc contents data=hw5.santamonica;
run;

proc contents data=hw5.conditions;
run;

/*

b) Combine the three data sets into a new data set in the work library called sales. If
necessary, rename variables such that the variable names are as seen in the Irvine
data set. In this new data set, create a new variable called City that contains the city
of each home sale (i.e. ‘Irvine’, ‘Pasadena’, or ‘Santa Monica’).
*/

data work.sales;
merge hw5.Irvine(in = inIrv) 
	  HW5.Pasadena(rename=(ListingDate = ListDate
	  				   ListingPrice = ListPrice
	  				   PID = PropID
	  				   PropertyType = PropType)
	  		   in=inPas)
	  hw5.SantaMonica(rename=(Bedrooms = Bed)
	   			  in=inSan)
	  ;
if inIrv then City = 'Irvine';
else if inPas then City = 'Pasadena';
else if inSan then City = 'Santa Monica';
run;


/*
c) Look at the values of the variable City. What do you notice about two of the values?
Rewrite the DATA step in part B to fix this issue.
*/


data work.sales;
set hw5.Irvine(in = inIrv) 
	  hw5.Pasadena(rename=(ListingDate = ListDate
	  				   ListingPrice = ListPrice
	  				   PID = PropID
	  				   PropertyType = PropType)
	  		   in=inPas)
	  hw5.SantaMonica(rename=(Bedrooms = Bed)
	   			  in=inSan)
	  ;

length City $13;

if inIrv then City = 'Irvine';
else if inPas then City = 'Pasadena';
else if inSan then City = 'Santa Monica';

run;



/*
d) Create a report using your newly created data set. How many observations are there?
*/

proc print data=work.sales;
run;


/*
e) Using sales, create a new data set called sales_ordered that sorts the values of
Agency in the following order: ‘Compass’, ‘Village’, and ‘Berkshire Hathaway’. (Hint: Use
a lookup table.)
*/

data work.agency_lookup;
input Agency $1-19 Order 20-21;
datalines;
Compass            1
Village            2
Berkshire Hathaway 3
;
run;

proc sort data=work.agency_lookup;
by Agency;
run;

proc sort data=work.sales out=work.sales_ordered;
by Agency;
run;

data work.sales_ordered;
merge work.agency_lookup(in = inLook)
	  work.sales_ordered(in = inSales)
	  ;
by Agency;
if inLook and inSales;
run;

proc sort data=work.sales_ordered;
by Order;
run;
/*
f) Create a listing report using sales_ordered. Display the date and time, and set the
starting page number to 3. Display ‘2025 Home Sales’ in the first title line. Display
‘Cities: Irvine, Pasadena, Santa Monica’ in the third title line. Only display the variables:
Agency, PropID, City, SalePrice, SaleDate, PropType, Bed, and Size (in this order).
Display the values of SalePrice with dollar signs, commas, and no decimal places, and
the values of SaleDate in the form of mm/dd/yy. Display the column headers: ‘Listing
Agency’, ‘Property ID’, ‘City’, ‘Sale Price’, ‘Sale Date’, ‘Property Type’, ‘Number of
Bedrooms’, and ‘Size (sqft)’.
*/

ods listing file='/home/u64421178/homework/HW 5/sales_ordered.lst';

options date pageno=3;

proc print data=work.sales_ordered label;

title1 '2025 Home Sales';
title3 'Cities: Irvinve, Pasadena, Santa Monica';

var Agency PropID City SalePrice SaleDate PropType Bed Size;
format SalePrice dollar12.
	   SaleDate mmddyy8.
	   ;
label Agency = 'Listing Agency'
	  PropID = 'Property ID'
	  City = 'City'
	  SalePrice = 'Sale Price'
	  SaleDate = 'Sale Date'
	  PropType = 'Property Type'
	  Bed = 'Number of Bedrooms'
	  Size = 'Size (sqft)'
	  ;
run;

ods listing close;

/*
g) Take a look at the conditions data set posted on Canvas. What term could you use
to describe this data set?
*/



/*
h) Combine sales_ordered with conditions into a new data set called sales2 to
replace the abbreviated values of Condition with the corresponding non-abbreviated
values. Make sure the non-abbreviated values of Condition are not truncated. Only
select observations that have more than 1 bedroom. Additionally, sort the values of
SaleDate from most recent to least recent.
*/

proc sort data=work.sales_ordered out=work.sales_orderedByCond;
by Cond;
run;

proc sort data=hw5.conditions;
by Abbr;
run;

data sales2;
length Cond $13;
merge work.sales_orderedByCond(in = inSal)
	  hw5.conditions(rename=(Abbr = Cond)
	  				 in = inCond)
	  ;
by Cond;
if Bed > 1;
if inSal and inCond then Cond = Condition;
drop Condition;
run;


/*
i) Use sales2 to create an html report that displays the variables: SaleDate, City, Zip,
SalePrice, ListPrice, PropType, Condition, Bed, and Size (in this order). On the first title
line, display ‘2+ Bedroom Home Sales’ in green size 6 font. On the second title line,
display ‘(Irvine, Pasadena, Santa Monica)’ in blue size 5 font. Display the column
headers: ‘Sale Date’, ‘City’, ‘Zip Code’, ‘Sale Price’, ‘Listing Price’, ‘Property Type’,
‘Condition’, ‘Number of Bedrooms’, and ‘Size (sqft)’. Suppress observation numbers.
Display the number of observations at the bottom of the report. Display the values of
PSTAT 130 W26
SaleDate in the form of mm/dd/yyyy, and the values of SalePrice and ListPrice with
dollar signs, commas, and no decimal places. How many observations are in this report?



*/



