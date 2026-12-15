/* 
Manipulating / Transforming data

Source: SAS® 9.4 Cert Prep: Part 04 Preparing Data
More detail: Look for SAS Programming 2 course.

Manipulaitng data is mosty Date step. So SAS statements will being DATA keyword.

Data step consists of 2 phases: Compilation and Execution.

Compilation: SAS checks for syntax errors; if no errors it looks for columns, data type to be created for  new dataset.

Execution: Read data => Perform data manipulation, calculations etc and write to new dataset. (happens row by row basis)

*/


data work.Class;
	set Sashelp.class;	
run;

data work.ClassFemale;
	set Sashelp.class;
	Where Sex = "F";		/*Use Where to specify condition to filter data*/
run;

data work.ClassMale;
	set Sashelp.class;
	Where Sex = "M";	
run;

data work.ClassFemale;
	set Sashelp.class;
	Where Sex = "F";	
	Drop Height Weight;		/*Use drop to remove columns*/
run;

data work.ClassFemale;
	set Sashelp.class;
	Where Sex = "F";	
	Keep Name Age;			/*Use keep to keep only selected columns*/
run;


/*Deriving new columns, using static values, existing columns, SAS builtin functions*/
data work.ClassNew;
	set Sashelp.class;
	L_Name = "Blah";		*new column with all static value i.e. "Blah";
	Height_cm = Height*2.54;	
	Weight_kg = Weight/2.2;
	format Height_cm 6.2 Weight_kg 4.1;	*Height_cm : 2 decimal places | Weight_kg: 1 decimal place;
run;

data work.ClassNew1;
	set Sashelp.class;
	F_Name = upcase(Name);	*Converts to uppercase;
	L_Name = upcase("Blah");
	Full_Name1 = cats(F_Name, L_Name); *Strips beginning and ending white spaces from values and combines them together. Notice no space between first and last name;
	Full_Name2 = catx(" ", F_Name, L_Name); *first argument, which is " ", is used to concat columns. Notice space between first and last name;
	Full_Name3 = propcase(Full_Name2);	*Converts to proper case automatically;
run;

/*
upper() is a function. more about SAS functions

substr( var_name, start_index, end_index)

*/

*TO-DO: PUT MORE EXAMPLES OF DIFFERENT FUNCTIONS LATER;


/*
SAS Dates: 

SAS DATE RAW FORM EXAMPLE: 21056. It actually represents # of days from January 1st, 1960. 

*/





/*
conditional if - else if - else

*/

DATA work.Cars;
	SET Sashelp.Cars;
	LENGTH Cost $ 10;	*this is the way to specify length of characters to display. LENGTH col_name $ <length>. Other by default the length will be length of whatever value that is assigned first for first entry. i.e. if "Low" was first value to be evaluated from if conditions then length of Cost column will be 3.;
	IF MSRP > 50000 THEN Cost = "High";	*Need to specify length of variable before any assignment operator happens.;
	ELSE IF MSRP > 30000 THEN Cost = "Medium";
	ELSE Cost = "Low";
	keep Make Model Type Origin MSRP Cost;
run;


/*
When executing multiple statements inside if else statements.

IF ... THEN DO;
	...
	...
	...
END;
ELSE IF ... THEN DO;
	...
	...
	...
END;
ELSE DO;
	...	
	...
	...
END:
*/
DATA work.CarsLuxury work.CarsCheap;	*Creates 2 datasets: Cheap cars and Luxury cars;
	SET Sashelp.Cars;
	LENGTH Style $ 10;	
	IF MSRP > 50000 THEN DO;		
		Style= "Luxury";	
		output work.CarsLuxury;	*Specifying which dataset to put these values to;
	END;
	ELSE DO; 
		Style = "Cheap";
		output work.CarsCheap;
	END;
	keep Make Model Type Origin MSRP Style;
run;

