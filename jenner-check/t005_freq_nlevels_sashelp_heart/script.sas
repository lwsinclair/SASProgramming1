ods graphics on;

proc freq data=sashelp.heart order=freq nlevels;
	tables Chol_Status / nocum plots=freqplot(orient=horizontal scale=freq);
run;   
