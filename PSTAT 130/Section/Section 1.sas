*0. Introduction: Syllabus, Canvas, Attendance, SAS profile;


*1. Preliminaries ;
* Open new SAS program and save it in 'Files (Home)' in a folder named 'Section 1' ;
* Comments (single line): useful to explain your code! ;
/* Comments (multiple lines): this
comment has multiple
lines */ 


*1. Create a simple dataset named 'dataset1' ;
DATA dataset1;
INPUT name $ age;
DATALINES;
John 20 
Jane 23 
Sam 19
;
RUN;


*2. Print dataset1 ;
PROC PRINT DATA=dataset1;
RUN;

PROC PRINT DATA=dataset1 NOOBS;
RUN;

PROC PRINT DATA=dataset1 N;
RUN;

PROC PRINT DATA=dataset1;
VAR age;
RUN;

PROC PRINT DATA=dataset1 LABEL;
VAR age;
LABEL age="Age (years)";
RUN;

PROC PRINT DATA=dataset1 NOOBS N="Observations = " LABEL;
VAR age;
LABEL age = "Age (years)";
RUN;


/* In-class exercise: 10 mins
1. Create your own dataset with the names and ages of nearby students 
2. Print a listing report with labels, number of observations and without obs column*/



*3. Upload the folder data1 with SAS files (follow instructions in Canvas) ;

* Try printing the dataset 'admit' in data1. What happened? Check the log;
PROC PRINT DATA=data1.admit;
RUN;


* Create a library to the uploaded folder ;
LIBNAME data1 '/home/u63367253/data1'; * Check log ;


* Try again ;
PROC PRINT DATA=data1.admit;
RUN;






