data cars_new; 
	set sashelp.cars;
	where Origin ne "USA";
	Profit=MSRP-invoice;
	Source="Non-US Cars";
	format Profit dollar10.;
	keep Make Model MSRP Invoice Profit Source;
run;

proc print data=cars_new(obs=10);
run;

proc means data=cars_new;
	var MSRP Invoice Profit;
run;
