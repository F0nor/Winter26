libname hw7 '/home/u64421178/homework/Homework 7';

/*
a) Create a report that displays the descriptor portion of the data set. How many variables are
in this data set?
*/

proc contents data=hw7.kickstarter;
run;
/*
b) Using ONE data step, separate the kickstarter data set into three individual data sets
(saved in the work library), each of which only contains observations for the corresponding
value of Status (i.e. ‘Successful’, ‘In progress’, ‘Failed’). Name the data sets as follows (each
data set should only contain the variables specified in parentheses):
i. Successful (KID, Goal, Backers)
ii. InProgress (KID, Type, Launch, End, Goal, Pledged, Backers, Status, Location)
iii. Failed (KID, Type, Launch, Goal, Pledged, Backers)
*/

data work.Successful(keep=KID Goal Backers) 
	 work.InProgress(keep=KID Type Launch End Goal Pledged Backers Status Location) 
	 work.Failed(keep=KID Launch Goal Pledged Backers);
set hw7.kickstarter;

if Status = 'Successful' then output Successful;
else if Status = 'In progress' then output InProgress;
else if Status = 'Failed' then output Failed;
run;

/*
c) How many observations are in the kickstarter data set? How many observations are in
each of the data sets created in part B?
*/

/*
d) The variable Pledged contains the amounts pledged for each Kickstarter campaign. Use the
kickstarter data set to create two new data sets (K1, K2) each with a running total of
the amounts pledged (PledgedRT).
i. In the K1 data set, use the sum statement. Print out the data set, but only display the
variables Pledged and PledgedRT. What is the total of the amounts pledged?
ii. In the K2 data set, use the sum() function. Print out the data set, but only display the
variables Pledged and PledgedRT. What is the total of the amounts pledged?
*/

data work.K1 work.K2;
set hw7.kickstarter;
PledgedRT + Pledged;
output work.K1;

PledgedRT = sum(PledgedRT,Pledged);
output work.K2;
run;

proc print data=K1;
title 'K1';
var Pledged PledgedRT;
run;

proc print data=K2;
title 'K2';
var Pledged PledgedRT;
run;

/*
e) Use the kickstarter data set to create a new data set (K3) with one accumulated total
amount pledged (TotalPledged) for each group of Type. The K3 data set should only
contain the variables Type and TotalPledged. Print out the data set. Display ‘Campaign
Type’ as the column header for Type and ‘Total Amount Pledged’ as the column header for
TotalPledged. Display the values of TotalPledged with dollar signs, commas, and no
decimal places.
*/

proc sort data=hw7.kickstarter out=work.sorted_kickstarter;
by Type;
run;

data work.K3;
set work.sorted_kickstarter;
by Type;
if First.Type then TotalPledged = 0;
TotalPledged + Pledged;

if Last.Type; *If we are at the last Type value then we move on;
keep Type TotalPledged;
run;

proc print data=work.K3 label;
label Type = 'Campaign Type'
	  TotalPledged = 'Total Amount Pledged'
	  ;
format TotalPledged dollar12.;
run;

/*
f) Use the InProgress data set to create a new data set named Projections in the
work library. This new data set contains the projected number of Backers for each
Kickstarter campaign in the next two months (without using a DO loop). Assume a 4.5%
increase in the Backers each month. Hint: Create new variables called Month and
ProjBackers. Create a report using Projections that looks like the partial output seen
below. Place a longer screenshot in your solutions. How many observations are in this new
data set?
*/


proc sort data=work.Inprogress out=work.sorted_InProgress;
by KID;
run;

data work.Projections;
set work.sorted_INPROGRESS;
by KID;

Month = 1;
ProjBackers = round(1.045**Month * Backers) ;
output;

Month = 2;
ProjBackers = round(1.045**Month * Backers) ;
output;
run;

proc print data=work.Projections label;
var KID Type launch Month ProjBackers;
format launch end mmddyy10.;
label KID = 'Kickstarter ID'
	  Type = 'Campaign Type'
	  launch = 'Launch Date'
	  Month = 'Month'
	  ProjBackers = 'Projected Backers'
	  ;
run;

/*
g) Use the kickstarter data set to create a vertical bar chart for the variable Type. What
is the most common Type of campaign?
*/

proc gchart data=hw7.kickstarter;
vbar Type;
run;

/*
h) Use the kickstarter data set to create a pie chart of the total number of Backers for
the different values of Type. Additionally,
i. Use a solid pattern.
ii. Emphasize the slice for ‘Games’.
iii. Format the total number of Backers with commas and no decimal places.
*/

proc gchart data=hw7.kickstarter;
pie Type / sumvar=Backers
		   Type=sum
		   fill=solid
		   explode='Games';
format Backers comma12.;
run;

/*
i) Use the kickstarter data set to create a scatterplot of Pledged by Backers for the
‘Games’ or ‘Technology’ campaign Type. Additionally,
i. Add a title of ‘Amount Pledged vs. Number of Backers’.
ii. Add a second title line of ‘[Games and Technology Campaigns]’.
iii. Use blue square symbols.
iv. Define the scale of the vertical axis (label tick marks for every $50000).
v. Label the axes as ‘Amount Pledged’ and ‘Number of Backers’.
vi. Display Pledged with dollar signs, commas, and no decimal places.
vii. Display Backers with commas and no decimal places
viii. Add a regression line.
ix. Add a regressio	n equation.
*/

*Find the min and max of Pledged;
proc means data=hw7.kickstarter;
var pledged;
run;

*Create the scatter plot;
proc gplot data=hw7.kickstarter;

where Type in ('Games', 'Technology');

title 'Amount Pledged vs. Number of Backers';
title2 '[Games and Technology Campaigns]';

plot Pledged * Backers / vaxis=3500 to 650000 by 50000 regeqn;

symbol value = square color = blue i = rl;

label Pledged = 'Amount Pledged' 
	  Backers = 'Number of Backers';
	  
format Pledged dollar12.
	   Backers comma12.;
run;





