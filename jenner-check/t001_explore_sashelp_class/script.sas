/*
02 SAS notes - Exploring data

*/


/* 
proc contents:
	- print data summary ( creation date, location, columns names-type-size, etc )

proc print:
	- print all rows and columns of data

proc means:
	- print simple descriptive statistics -  count, mean, standard deviation, minimum and maximum for columns in data 	

proc univariate:
	- print more detailed descreptive statistics.

proc freq:
	- prints frequency, cummulative frequency etc for each column in data

 */

proc contents data=Sashelp.Class;
run;

proc print data=Sashelp.Class;
run;

proc print data=Sashelp.Class (obs = 10);	* limit to top 10 obervation;
run;

proc print data=Sashelp.Class;	
	var Name Age;					* print selected columns. Note to no comma to separate column names;
run;

proc means data=Sashelp.Class;	
	var Age Height;					* mean of age and height;
run;								

proc means data=Sashelp.Class;		* mean of all numerical variables;
run;


proc univariate data=Sashelp.Class;	* more detailed descriptive statistics;	
run;


proc freq data=Sashelp.Class;	* frequency;	
run;

proc freq data=Sashelp.Class;	* frequency of selected columns only; 	
	tables age height;			* Note use of tables instead of vars to select variables;
run;



