/* FORMATTING VALUES*/
/*
	<$>format_name<w>.<d>
		- <$> : character format
		- format_name : name of format
			- can be nothing
			- COMMA
			- DOLLAR
			- YEN
			- EURO 
			- DATE
			- MMDDYY
			- DDMMYY
			- MONYY
			- MONNAME
			- WEEKDATE

		- <w> :	width of values. Example $4,000.0 is 8 width including $ , . and numbers
		- . : required
		- <d> : number of digits in decimal values 
*/

%LET carMake = Volvo;
%LET carType = SUV;
%LET carmsrp = 40000;
proc print data=Sashelp.cars;
	WHERE Make = "&carMake" AND Type = "&carType" AND MSRP > &carmsrp;
run;

proc print data=Sashelp.cars;
	format MSRP 6.2      Invoice 7.1 ;		* See what happends when width amount is not enough. data format changes;
	WHERE Make = "&carMake" AND Type = "&carType" AND MSRP > &carmsrp;
run;


/* SORTING */
/*
	- Specify OUT=data_name to create a copy of data and sort otherwise it will sort the main data, changing order of data in original data.
	- Ascending is default. To sort column in descending order use descending keyword then column name.
*/

proc sort data=Sashelp.Class OUT=work.temp;
	by descending Name;
run;

proc print data = work.temp;
run;



proc sort data=Sashelp.Class OUT=work.temp;
	by Sex descending Name;			* Sort by sex, then descendingn order name
run;

proc print data = work.temp;
run;



/* Checking for duplicates */

proc sort data=Sashelp.Cars OUT=work.temp NODUPRECS DUPOUT = work.dupes;
	by _ALL_;		*_ALL_ is helpful in checking duplicate rows because it sorts by all columns;
run;

proc print data = work.temp;	* OUT = work.temp. So this contains data with duplicates removed;
run;

proc print data = work.dupes;  	* DUPOUT = work.dupes. So, any duplicates are stored here.;
run;



proc sort data=Sashelp.Cars OUT=work.temp NODUPKEY DUPOUT = work.dupes;	*NODUPKEY : no duplicate entries in specified column name. If duplicates only keeps first encounter.;
	by Make;															*filters unique car make only. ;
run;

proc print data = work.temp;	
run;

proc print data = work.dupes;
run;


