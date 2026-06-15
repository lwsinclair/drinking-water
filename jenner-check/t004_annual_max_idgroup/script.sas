/* Standardize first (upstream non-detect substitution), then aggregate. */
proc sort data=sample_results
	out=prestandard; by PWSIDNumber analytecode SamplePointID wholesaler DateSampled; run;
data standard;
format SamplePointID $25.;
set prestandard;
if wholesaler='Y' then SamplePointID=catx('-',SourceFacSellerPWSId,SamplePointID);
else SamplePointID=catx('-',PWSIDnumber,SamplePointID);
if (NonDetectFlag=1 or concentration=0) and
	not missing(DetectionLimit) and detectionlimit>0 then concentration=DetectionLimit/2;
if analytecode=4010 and concentration<0.02  then concentration=0.02;
if analytecode=2050 and concentration<0.002 then concentration=0.002;
run;
/* From "create water quality table GH.sas": annual maximum concentration per
   public water system and analyte, with the sample count and number of
   non-detects, capturing the latest sample date via IDGROUP. */
proc means data=standard (where=(not missing(concentration))) noprint nway;
by PWSIDNumber  analytecode;
class DateSampled;
output out=byyearmax(drop=_:)  max(concentration)=maxconc n(concentration)=NumSamples sum(NonDetectFlag)=NumNonDetects
	IDGROUP(Max(datesampled) out(DateSampled)=Maxdate);
format DateSampled year4.;
run;
proc print data=byyearmax;
  var PWSIDNumber analytecode maxconc NumSamples NumNonDetects Maxdate;
  format Maxdate date9.;
run;
