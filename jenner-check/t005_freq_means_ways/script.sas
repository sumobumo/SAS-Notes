proc freq data = Sashelp.heart;
	tables Chol_Status;
run;


proc freq data = Sashelp.heart;
	tables Chol_Status Sex;
run;


proc freq data = Sashelp.heart order = freq;	*Notice for Chol_Status, Code block before sorted based in name values (Borderline->Desirable->High). This statement sorts based on frequency counts (Borderline->High->Desirable);
	tables Chol_Status Sex;
run;



proc freq data = Sashelp.heart order = freq nlevels; *nlevels adds a table showing how many levels are in each variables we are printing. Null / Missing values are also considered as 1 level;
	tables Chol_Status Sex;
run;


proc freq data = Sashelp.heart order = freq nlevels;	
	tables Chol_Status Sex / nocum;						*NOCUM removes cummulative frequency columns;
run;



proc freq data = Sashelp.Air order = freq nlevels;	
	tables Date / nocum;						*Horrible results right? ;
run;


proc freq data = Sashelp.Air order = freq nlevels;	
	tables Date / nocum;						
	format Date monname.;						*Formats data values to be represented by month names and then groups the data based on month. Don't forget . after monname, otherwise month is changed to some numbers;
run;



ODS GRAPHICS ON;
proc freq data = Sashelp.Air order = freq nlevels;	
	tables Date / nocum plots=freqplot;						
	format Date monname.;						
run;
ODS GRAPHICS OFF; *turn off graphics;

	
ODS GRAPHICS ON;	*once on, will be on for SAS session;
ods noproctitle;
proc freq data = Sashelp.Air order = freq nlevels;	
	tables Date / nocum plots=freqplot(orient = horizontal scale=percent);						
	format Date monname.;						
run;
ods proctitle;


proc freq data=Sashelp.Heart;
	tables BP_Status * Chol_Status;
run;


/*
Cross tabs

PROC  FREQ DATA = input_table
	TABLES col_name * col_name / options;
RUN;


PROC FREQ statement options:
	NOPRINT
TABLES statement options:
	NOROW, NOCOL, NOPERCENT
	CROSSLIST, LIST
	OUT = output-table

*/

proc freq data=Sashelp.Heart;
	tables BP_Status * Chol_Status / NOROW NOCOL NOPERCENT;		*Removed row, col and percentage counts;
run;


proc freq data=Sashelp.Heart;
	tables BP_Status * Chol_Status / CROSSLIST;		*Row by row cross tab;
run;


proc freq data=Sashelp.Heart;
	tables BP_Status * Chol_Status / LIST;				*Everything in one line at a time;
run;


proc freq data=Sashelp.Heart;
	tables BP_Status * Chol_Status / OUT = work.counts;	*To save the crosstabs generated as dataset;
run;

proc freq data=Sashelp.Heart noprint;	*To supress printing resilts in ResultViewer;
	tables BP_Status * Chol_Status / OUT = work.counts;
run;



/*
PROC MEANS DATA = input-table <Statistics-list>;
	VAR col-names;
	CLASS col-names;	*variables to group the data by;
	WAYS n;				*When more than 1 CLASS columns defined, we can use WAYS to control combination of values of the class columns;
RUN;

*/


PROC MEANS data = Sashelp.Heart;
	var Height;
run;

PROC MEANS data = Sashelp.Heart mean median min max maxdec = 0;		*We can specify what statistics to calculate manually. msxdec = 0 will round numbers to whole number. 1 = round to tenth place;
	var Height;
run;


PROC MEANS data = Sashelp.Heart mean median min max maxdec = 0;	
	var Height;
	CLASS Chol_Status;	*group data by Chol_Status and find means for each category;
run;


PROC MEANS data = Sashelp.Heart mean median min max maxdec = 0;	
	var Height;
	CLASS Chol_Status Weight_Status;	*group data by Chol_Status then by Weight_Status and find means for each category;
run;


PROC MEANS data = Sashelp.Heart mean median min max maxdec = 0;	
	var Height;
	CLASS Chol_Status Weight_Status;	*group data by Chol_Status and find means for each category. Next group data by Weight_Status and find means for each category.;
	WAYS 1;
run;

PROC MEANS data = Sashelp.Heart mean median min max maxdec = 0;	
	var Height;
	CLASS Chol_Status Weight_Status;
	WAYS 0 1 2;			*0: calculate mean for all data, 1 : group data by column and calculate mean each columns separately, 2: group data by col1 then col2 then find means;
run;


PROC MEANS data = Sashelp.Heart mean median min max maxdec = 0;	
	var Height;
	CLASS Chol_Status Weight_Status;	
	WAYS 1;
	OUTPUT out= work.Heart_Stats mean = AverageCholestrol;
run;

