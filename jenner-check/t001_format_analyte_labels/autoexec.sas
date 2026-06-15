options obs=100;
/* jenner-check: the upstream program reads staging.sample_results, a staging
   table produced by another NYS EPHT program. We synthesize a small,
   schema-faithful sample_results table (names/types/lengths follow the
   PROC CONTENTS block in the program header) so the logic runs as written. */
data sample_results;
  length PWSIDNumber $9 SamplePointID $11 ConcentrationUnits $5
         wholesaler $1 SourceFacSellerPWSId $9;
  informat DateSampled date9.;
  format DateSampled date9. DetectionLimit 8.3 concentration 8.3;
  input PWSIDNumber $ SamplePointID $ wholesaler $ SourceFacSellerPWSId $
        AnalyteCode DateSampled DetectionLimit NonDetectFlag concentration
        ConcentrationUnits $;
datalines;
NY0100001 SP01 N . 1005 02JAN2022 0.500 0 1.800 ug/L
NY0100001 SP01 N . 1005 14APR2022 0.500 1 . ug/L
NY0100001 SP01 N . 1005 11JUL2022 0.500 0 2.400 ug/L
NY0100001 SP02 N . 1005 03JAN2022 0.500 0 0.900 ug/L
NY0100001 SP01 N . 1040 06JAN2022 1.000 0 3.400 mg/L
NY0100001 SP01 N . 1040 09APR2022 1.000 0 4.100 mg/L
NY0100001 SP01 N . 1040 12JUL2022 1.000 0 2.700 mg/L
NY0100001 SP01 N . 1040 04OCT2022 1.000 1 . mg/L
NY0100001 SP01 N . 2050 06JAN2022 0.004 1 . ug/L
NY0100001 SP01 N . 2050 09APR2022 0.004 0 0.050 ug/L
NY0100001 SP01 N . 2950 18JAN2022 1.000 0 42.000 ug/L
NY0100001 SP02 N . 2950 18JAN2022 1.000 0 38.000 ug/L
NY0100001 SP01 N . 2950 17JUL2022 1.000 0 55.000 ug/L
NY0100001 SP01 N . 2456 18JAN2022 1.000 0 21.000 ug/L
NY0100001 SP02 N . 2456 18JAN2022 1.000 0 19.000 ug/L
NY0100001 SP01 N . 4010 22FEB2022 0.500 1 . pCi/L
NY0100001 SP01 N . 4010 25AUG2022 0.500 0 1.300 pCi/L
NY0200002 SP10 Y NY0300003 1005 15MAR2022 0.500 0 3.100 ug/L
NY0200002 SP10 Y NY0300003 1005 19SEP2022 0.500 0 2.200 ug/L
NY0200002 SP11 N . 1040 15MAR2022 1.000 0 5.600 mg/L
NY0200002 SP11 N . 1040 19SEP2022 1.000 0 6.300 mg/L
NY0200002 SP11 N . 2987 15MAR2022 0.500 0 1.100 ug/L
NY0200002 SP11 N . 2984 15MAR2022 0.500 1 . ug/L
NY0200002 SP11 N . 2456 20MAR2022 1.000 0 33.000 ug/L
NY0200002 SP11 N . 2950 20MAR2022 1.000 0 47.000 ug/L
;
run;
