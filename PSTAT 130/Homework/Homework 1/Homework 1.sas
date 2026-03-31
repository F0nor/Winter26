*1. Creating a hw library;
libname hw '/home/u64421178/homework';

/*2. Use the diabetes data set located in the data1 library;
a) Displays the number of observations at the bottom of the report.
b) Only displays the following variables (in this order): ID, Age, Height, Weight, and
Sex.
c) Only displays patients whose Age is at most 50 and whose ID number contains a ‘2’.
d) Displays the following column headers: ‘Patient ID Number’, ‘Age’, ‘Height (inches)’,
Weight (pounds)’, and ‘Gender’
*/

proc print data=data1.diabetes N label;
var ID Age Height Weight Sex;
where Age <= 50 and ID like '%2%';
label ID = 'Patient ID Number'
	  Age = 'Age'
	  Height = 'Height (inches)'
	  Weight = 'Weight (pounds)'
	  Sex = 'Gender'
	  ;
run;

/*3. Create a data set named actors in the hw library that contains the following variables:
lname, fname, age, height, gender, country, and networth.*/

data actors;
input lname $ fname $ age height gender $ country $  networth;
datalines;
Wei Zhao 49 65 Female China 1000
Schwarzenegger Arnold 78 74 Male USA 750
Khan ShahRukh 60 68 Male India 600
Witherspoon Reese 49 61.75 Female USA 400
Chan Jackie 71 68 Male HongKong 400
Lopez Jennifer 56 65 Female USA 400
Cruise Tom 63 67 Male USA 600
Chawla Juhi 58 64 Female India 580
Clooney George 64 71 Male USA 500 
;
run;

*Create report;
proc print data=actors noobs label;
label lname = 'Last Name'
	  fname = 'First Name'
	  age = 'Age (January 2026)'
	  height = 'Height (inches)'
	  gender = 'Gender'
	  country = 'Home Country'
	  networth = 'Approximate Networth (millions of USD)';
sum networth;
run;
	  