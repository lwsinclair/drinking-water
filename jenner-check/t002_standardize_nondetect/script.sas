/* From "create water quality table GH.sas": standardize sample concentrations.
   For non-detects, substitute half the detection limit; build a wholesaler-aware
   SamplePointID; apply the analyte-specific floors for Radium (4010) and
   Atrazine (2050). Logic is unchanged from the upstream program. */
proc sort data=sample_results
	out=prestandard; by PWSIDNumber analytecode SamplePointID wholesaler DateSampled; run;

data standard;
format SamplePointID $25.;
set prestandard;
if wholesaler='Y' then SamplePointID=catx('-',SourceFacSellerPWSId,SamplePointID);
else SamplePointID=catx('-',PWSIDnumber,SamplePointID);
/*the lines below may be redundantif the sample table was preparted correclty*/
if (NonDetectFlag=1 or concentration=0) and/*if sample has no detectable concentration of the analyte*/
	not missing(DetectionLimit) and detectionlimit>0 /*has detection limit*/ then concentration=DetectionLimit/2;
/*for Radium and Atrazine, half LDL is rounded, so should be 0.02 not 0.015.  Fix May 2016*/
if analytecode=4010 and concentration<0.02  then concentration=0.02;
if analytecode=2050 and concentration<0.002 then concentration=0.002;
run;

proc print data=standard (obs=20);
  var PWSIDNumber analytecode SamplePointID DateSampled NonDetectFlag DetectionLimit concentration;
run;
