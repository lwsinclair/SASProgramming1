data class_copy1;
	set sashelp.class;
run;

proc print data=class_copy1;
run;

proc contents data=class_copy1;
run;
