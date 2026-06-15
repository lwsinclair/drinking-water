/* From "create water quality table GH.sas": the USEPA analyte-code value map.
   Applied here to label each measured analyte. */
proc format; /*USEPA Analyte code*/
value $ code
/*codes in data dictionary, for 10 analytes*/
"1005"="Arsenic*"
"2050"="Atrazine*"
"2456"="HAA5 (total Haloacetic acids)*"
"2950"="TTHM (total trihalomethanes?)*"
"2039"="DEHP (DI(2-ETHYLHEXYL) PHTHALATE)*"
"1040"="Nitrate*"
"2987"="PCE(TETRACHLOROETHYLENE)*"
"2984"="TCE (TRICHLOROETHYLENE)*"
"4010"="Combined Radium 226 & 228*"
"4006"="Uranium*"
/*other codes, from ohio epa*/
"1038"="NITRATE-NITRITE combined"
"2450"=	"MONOCHLOROACETIC ACID"
"2451"=	"DICHLOROACETIC ACID"
"2452"=	"TRICHLOROACETIC ACID"
"2453"=	"MONOBROMOACETIC ACID"
"2454"=	"DIBROMOACETIC ACID"
"2941"=	"CHLOROFORM"
"2942"=	"BROMOFORM"
"2943"=	"BROMODICHLOROMETHANE"
"2944"=	"DIBROMOCHLOROMETHANE";
quit;

data labelled;
  set sample_results;
  length AnalyteName $40;
  AnalyteName = put(put(AnalyteCode, 4.), $code.);
run;

proc freq data=labelled;
  tables AnalyteName / nocum;
run;
