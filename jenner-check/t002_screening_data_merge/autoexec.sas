options obs=100; /* cap input rows for the captured run */

/* stand-in rows for the four files the script reads with PROC IMPORT
   (InterviewerData, BaselineData, ScreeningData1, ScreeningData2) */
libname epi './';

data int;
infile datalines dsd;
length Interviewer $20 Gender $10 race $10;
input Interviewer $ Gender $ race $ Age;
datalines;
Amina,Female,African,34
Brian,Male,African,41
Carol,Female,White,29
David,Male,White,52
;
run;

data base;
infile datalines dsd;
length clinic $5;
input study_id clinic $ base_age;
datalines;
1201,C2,51
1202,C2,43
1203,C1,29
1204,C1,39
1205,C2,60
1206,C1,42
1207,C1,38
1208,C1,29
1301,C2,51
1302,C2,40
4005,C1,27
4011,C1,43
4012,C2,58
4019,C1,30
4019,C2,33
4020,C2,46
4021,C1,27
;
run;

data sd1;
infile datalines dsd truncover;
length ScreeningID $10 sf_a2 $20 sf_a3 $5 sf_a4 $20 sf_c3_4 $10 sf_c5_2 $10 sf_c6_2 $10 sf_e14 $5;
input record_id ScreeningID $ sf_a1 sf_a2 $ sf_a3 $ sf_a4 $ sf_a5_1 sf_a6 sf_b1 sf_c2 sf_c3 sf_c3_4 $ sf_c4 sf_c4a sf_c5 sf_c5_2 $ sf_c6 sf_c6_2 $ sf_c7 sf_c8 sf_c9 sf_c10 sf_c11 sf_d12 sf_e13 sf_e14 $ screeningtdatacollectionform_com;
datalines;
1,S100,20000,David,C1,ent,,3,1,2,2,,57,1,2,,1,,1,1,-7,1,0,-7,1201,AB,2
2,S101,20001,Brian,C1,ent,,1,1,2,2,,34,1,1,,1,,0,0,-7,1,0,0,1202,AB,2
3,S102,20002,David,C1,ent,,3,1,1,3,,25,1,2,,1,,1,1,1,1,1,-7,1203,AB,2
4,S103,20003,Amina,C1,ent,,2,1,2,2,,37,1,2,,1,,1,0,2,1,1,-7,1204,AB,2
5,S104,20004,Amina,C1,ent,,2,1,2,2,,60,1,1,,1,,0,1,2,1,0,0,1205,AB,2
6,S110,20005,Amina,C1,ent,,1,1,1,2,,31,1,1,,1,,1,1,1,0,1,1,1206,AB,2
7,S110,20006,Brian,C1,ent,,1,1,2,2,,50,1,1,,1,,1,0,-7,1,0,0,1207,AB,2
8,S107,20007,Carol,C1,ent,,1,1,2,2,,25,1,1,,1,,1,1,1,0,1,1,1208,AB,2
9,S108,,,,,,,,,,,,,,,,,,,,,,1301,,
10,S109,,,,,,,,,,,,,,,,,,,,,,1302,,
11,S110,,,,,,,,,,,,,,,,,,,,,,4005,,
12,S111,20011,Amina,C1,ent,,2,1,2,1,,60,1,1,,1,,1,0,1,0,1,0,4010,AB,2
;
run;

data sd2;
infile datalines dsd truncover;
length ScreeningID $10 sq_interviewer $20 sq_clinic $5 sq_enterer $20;
input Study_ID ScreeningID $ sq_date sq_interviewer $ sq_clinic $ sq_enterer $ sq_language sq_b1 sq_c2 sq_c3 sq_c4 sq_c4a sq_c5 sq_c6 sq_c7 sq_c8 sq_c9 sq_c10 sq_c11 sq_C12 screening_questionnaire_complete;
datalines;
4011,S200,20100,Amina,C2,ent,2,1,2,1,49,1,1,1,0,0,1,1,1,1,2
4012,S201,20101,David,C2,ent,3,1,1,1,36,1,1,1,1,0,2,1,1,1,2
4019,S202,20102,Carol,C2,ent,2,1,2,1,42,1,1,1,1,1,-7,1,1,1,2
4019,S203,20103,Carol,C2,ent,2,1,2,1,25,1,2,1,0,1,2,1,1,1,2
4020,S204,20104,Carol,C2,ent,1,1,1,3,34,1,1,1,1,1,-7,1,1,0,2
4021,S205,20105,Amina,C2,ent,2,1,1,1,55,1,1,1,1,0,1,1,1,0,2
;
run;
