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
/* From "create water quality table GH.sas": quarterly mean for Nitrate (1040)
   and Atrazine (2050), first by sampling station, with the quarter label built
   from the yyqd6. format. */
proc sort data=standard; by PWSIDNumber analytecode SamplePointID; run;
proc means data=standard (where=(AnalyteCode in (1040 2050 /*Nitrate and Atrazine*/))) noprint nway;
by PWSIDNumber analytecode SamplePointID;
class DateSampled;
output out=byqss mean(concentration)=meanconc sum(NonDetectFlag)=NonDetectFlag
	IDGROUP(Max(datesampled) out(DateSampled)=Maxdate);
format DateSampled yyqd6.;
run;
data byqss; set byqss; quarter=put(DateSampled, yyqd6.); run;
proc print data=byqss;
  var PWSIDNumber analytecode SamplePointID meanconc quarter;
run;
