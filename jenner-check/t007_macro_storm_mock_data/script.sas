/* Mock storm summary data matching the column structure from p103d03.sas */
data pg1_storm_summary;
    infile datalines delimiter=',' dsd;
    input Basin $ Name $ StartDate :date9. MaxWindMPH MinPressure;
    format StartDate date9.;
    datalines;
NA,KATRINA,29AUG2005,175,902
NA,RITA,24SEP2005,180,895
NA,WILMA,24OCT2005,185,882
NA,IRMA,06SEP2017,180,914
NA,MARIA,20SEP2017,175,908
WP,TIP,12OCT1979,190,870
WP,JOAN,22OCT1988,175,898
WP,MEGI,18OCT2010,185,885
SI,GAFILO,06MAR2004,185,895
NI,GONU,02JUN2007,175,920
;

%let WindSpeed=156;
%let BasinCode=NA;
%let Date=01jan2000;

proc print data=pg1_storm_summary;
	where MaxWindMPH>=&WindSpeed and Basin="&BasinCode" 
          and StartDate>="&Date"d;
	var Basin Name StartDate MaxWindMPH;
run;

proc means data=pg1_storm_summary;
	where MaxWindMPH>=&WindSpeed and Basin="&BasinCode" 
          and StartDate>="&Date"d;
	var MaxWindMPH MinPressure;
run; 
