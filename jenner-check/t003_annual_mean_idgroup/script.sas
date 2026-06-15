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
/* From "create water quality table GH.sas": annual mean concentration first by
   sampling station and year, capturing the latest sample date via IDGROUP.
   Excludes TTHM (2950) and HAA5 (2456), which the program averages by day. */
proc sort data=standard; by PWSIDnumber analytecode SamplePointID; run;
proc means data=standard (where=(not missing(concentration) and analytecode not in (2950 2456))) noprint nway;
by PWSIDNumber analytecode SamplePointID;
class DateSampled;
output out=byss  mean(concentration)=meanconc sum(NonDetectFlag)=NonDetectFlag IDGROUP(Max(datesampled) out(DateSampled)=Maxdate);
format DateSampled year4.;
run;
proc print data=byss;
  var PWSIDNumber analytecode SamplePointID meanconc NonDetectFlag Maxdate;
  format Maxdate date9.;
run;
