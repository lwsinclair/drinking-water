/* From "create water quality table GH.sas": the QC step that flags duplicate
   sample rows. PROC SORT with NOUNIQUEKEY keeps only records whose BY key is
   not unique; in a clean table the result has no observations. Here we sort the
   raw samples by their natural key to surface any same-key collisions. */
proc sort data=sample_results out=check nouniquekey;
  by PWSIDNumber AnalyteCode SamplePointID DateSampled;
run;
proc print data=check;
  var PWSIDNumber AnalyteCode SamplePointID DateSampled concentration;
run;
