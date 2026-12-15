
/* Filtering data */

/*
operators:
	= or EQ
	< or LT
	<= or LE
	> or GT
	>= or GE
	^= or ~= or NE
	AND
	OR
	LIKE ( ... )
	IN ( ... )
	NOT IN ( ... )
	BETWEEN xx AND yy.   (It is inclusive)
	IS MISSING
	IS NOT MISSING
	IS NULL

comapring date:
	- "ddmmmyyy"d  : Example "01Jan2021"d
*/

proc print data=Sashelp.Class;
	WHERE Age > 13;
run;


proc print data=Sashelp.Class;
	WHERE Age BETWEEN 11 AND 15 ;
run;

proc print data=Sashelp.Class;
	WHERE 11 < Age < 15;
run;


proc print data=Sashelp.Class;
	WHERE Name LIKE  "J%";		* % match any number of character;
run;

proc print data=Sashelp.Class;
	WHERE Name LIKE  "Ja___";		* _ match any single character;
run;

proc print data=Sashelp.Class;
	WHERE Name LIKE  "Ja__";		* _ match any single character;
run;


proc print data=Sashelp.Class;
	WHERE Name IN ("Janet", "Henry");		
run;




/* MACROS */
/*
	- Macros begin with % symbol.
	- %LET is like variable declaration. Note: String values are not enclosed in "".
			%LET carMake = Acura;
	- *Use "&<variable_name>", enclosed in "", to access this variable in proc step
*/

%LET carMake = Acura;		

proc print data=Sashelp.cars;
	WHERE Make = "&carMake";	*use of macro variable;
run;




%LET carMake = Volvo;	* Only need to change this value and same proc print can be used.;

proc print data=Sashelp.cars;
	WHERE Make = "&carMake";
run;




%LET carMake = Volvo;
%LET carType = SUV;
%LET carmsrp = 40000;

proc print data=Sashelp.cars;
	WHERE Make = "&carMake" AND Type = "&carType" AND MSRP > &carmsrp;
run;




