* NGSPICE file created from top4.ext - technology: scmos

.subckt L_top4 a0 a1 a2 a3 b0 b1 b2 b3 c0 clk s0 s1 s2 s3 c4 vdd gnd
M1000 tb0 ia0 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1001 gnd ib0 tb0 Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.567p ps=2.16u
M1002 vdd ib0 Xnr0/a_15_108# vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=2.268p ps=4.86u
M1003 Xnr0/a_15_108# ia0 tb0 vdd CMOSP w=3.6u l=0.18u
+  ad=2.268p pd=4.86u as=2.916p ps=8.820001u
M1004 XLc4/y c4 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=1.458p ps=5.22u
M1005 XLc4/y c4 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
M1006 tb2 ia2 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=1.134p pd=4.32u as=0.156411n ps=0.50292m
M1007 gnd ib2 tb2 Gnd CMOSN w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1008 vdd ib2 Xnr2/a_15_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0.299862n pd=0.90414m as=4.536p ps=9.72u
M1009 Xnr2/a_15_108# ia2 tb2 vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=2.916p ps=8.820001u
M1010 tb1 ia1 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=1.134p pd=4.32u as=0 ps=0
M1011 gnd ib1 tb1 Gnd CMOSN w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1012 vdd ib1 Xnr1/a_15_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=4.536p ps=9.72u
M1013 Xnr1/a_15_108# ia1 tb1 vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=2.916p ps=8.820001u
M1014 vdd tb0 t0 vdd CMOSP w=2.7u l=0.18u
+  ad=2.187p pd=7.02u as=1.701p ps=3.96u
M1015 t0 tb0 gnd Gnd CMOSN w=1.35u l=0.18u
+  ad=0.8505p pd=2.61u as=1.0935p ps=4.32u
M1016 t0 tb0 vdd vdd CMOSP w=2.7u l=0.18u
+  ad=1.701p pd=3.96u as=2.187p ps=7.02u
M1017 gnd tb0 t0 Gnd CMOSN w=1.35u l=0.18u
+  ad=1.0935p pd=4.32u as=0.8505p ps=2.61u
M1018 s0 XO0/qb gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=1.134p ps=3.06u
M1019 gnd clk XO0/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1020 vdd XO0/a_52_9# XO0/qb vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=2.916p ps=8.820001u
M1021 XO0/a_95_9# clk gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1022 XO0/a_52_9# XO0/a_15_9# XO0/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=1.134p ps=3.06u
M1023 XO0/a_52_9# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=1.458p ps=5.22u
M1024 XO0/a_15_9# ss0 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
M1025 XO0/a_15_9# clk XO0/a_15_108# vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=2.268p ps=4.86u
M1026 s0 XO0/qb vdd vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=2.916p ps=8.820001u
M1027 XO0/a_143_9# XO0/a_52_9# XO0/qb Gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1028 gnd clk XO0/a_143_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1029 XO0/a_15_108# ss0 vdd vdd CMOSP w=3.6u l=0.18u
+  ad=2.268p pd=4.86u as=2.916p ps=8.820001u
M1030 XO0/a_63_9# XO0/a_15_9# XO0/a_52_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1031 gnd p0 Xs0/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1032 Xs0/a_52_108# p0 ss0 vdd CMOSP w=3.6u l=0.18u
+  ad=2.268p pd=4.86u as=2.268p ps=4.86u
M1033 Xs0/a_31_9# p0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=1.134p ps=3.06u
M1034 Xs0/a_95_9# Xs0/a_31_9# gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1035 ss0 ic0 Xs0/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=2.268p pd=4.86u as=2.916p ps=8.820001u
M1036 vdd ic0 Xs0/a_4_9# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1037 ss0 Xs0/a_4_9# Xs0/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=1.134p ps=3.06u
M1038 gnd ic0 Xs0/a_4_9# Gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1039 Xs0/a_52_108# Xs0/a_4_9# vdd vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=2.268p ps=4.86u
M1040 Xs0/a_31_9# p0 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.567p ps=2.16u
M1041 vdd Xs0/a_31_9# Xs0/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=2.268p pd=4.86u as=2.268p ps=4.86u
M1042 Xs0/a_63_9# ic0 ss0 Gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1043 tb3 ia3 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=1.134p pd=4.32u as=0 ps=0
M1044 gnd ib3 tb3 Gnd CMOSN w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1045 vdd ib3 Xnr3/a_15_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=4.536p ps=9.72u
M1046 Xnr3/a_15_108# ia3 tb3 vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=2.916p ps=8.820001u
M1047 vdd tb1 t1 vdd CMOSP w=2.7u l=0.18u
+  ad=0 pd=0 as=3.402p ps=7.92u
M1048 t1 tb1 gnd Gnd CMOSN w=1.35u l=0.18u
+  ad=1.701p pd=5.22u as=0 ps=0
M1049 t1 tb1 vdd vdd CMOSP w=2.7u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1050 gnd tb1 t1 Gnd CMOSN w=1.35u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1051 s2 XO2/qb gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1052 gnd clk XO2/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=2.268p ps=6.12u
M1053 vdd XO2/a_52_9# XO2/qb vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=2.916p ps=8.820001u
M1054 XO2/a_95_9# clk gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1055 XO2/a_52_9# XO2/a_15_9# XO2/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1056 XO2/a_52_9# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1057 XO2/a_15_9# ss2 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1058 XO2/a_15_9# clk XO2/a_15_108# vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=4.536p ps=9.72u
M1059 s2 XO2/qb vdd vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=0 ps=0
M1060 XO2/a_143_9# XO2/a_52_9# XO2/qb Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1061 gnd clk XO2/a_143_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1062 XO2/a_15_108# ss2 vdd vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1063 XO2/a_63_9# XO2/a_15_9# XO2/a_52_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1064 gnd p1 Xs1/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=2.268p ps=6.12u
M1065 Xs1/a_52_108# p1 ss1 vdd CMOSP w=3.6u l=0.18u
+  ad=10.368001p pd=27.360003u as=4.536p ps=9.72u
M1066 Xs1/a_31_9# p1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1067 Xs1/a_95_9# Xs1/a_31_9# gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1068 ss1 c1 Xs1/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1069 vdd c1 Xs1/a_4_9# vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=1.458p ps=5.22u
M1070 ss1 Xs1/a_4_9# Xs1/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1071 gnd c1 Xs1/a_4_9# Gnd CMOSN w=0.9u l=0.18u
+  ad=0 pd=0 as=0.729p ps=3.42u
M1072 Xs1/a_52_108# Xs1/a_4_9# vdd vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1073 Xs1/a_31_9# p1 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1074 vdd Xs1/a_31_9# Xs1/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1075 Xs1/a_63_9# c1 ss1 Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1076 s1 XO1/qb gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1077 gnd clk XO1/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=2.268p ps=6.12u
M1078 vdd XO1/a_52_9# XO1/qb vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=2.916p ps=8.820001u
M1079 XO1/a_95_9# clk gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1080 XO1/a_52_9# XO1/a_15_9# XO1/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1081 XO1/a_52_9# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1082 XO1/a_15_9# ss1 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1083 XO1/a_15_9# clk XO1/a_15_108# vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=4.536p ps=9.72u
M1084 s1 XO1/qb vdd vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=0 ps=0
M1085 XO1/a_143_9# XO1/a_52_9# XO1/qb Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1086 gnd clk XO1/a_143_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1087 XO1/a_15_108# ss1 vdd vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1088 XO1/a_63_9# XO1/a_15_9# XO1/a_52_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1089 vdd tb2 t2 vdd CMOSP w=2.7u l=0.18u
+  ad=0 pd=0 as=3.402p ps=7.92u
M1090 t2 tb2 gnd Gnd CMOSN w=1.35u l=0.18u
+  ad=1.701p pd=5.22u as=0 ps=0
M1091 t2 tb2 vdd vdd CMOSP w=2.7u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1092 gnd tb2 t2 Gnd CMOSN w=1.35u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1093 s3 XO3/qb gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1094 gnd clk XO3/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=2.268p ps=6.12u
M1095 vdd XO3/a_52_9# XO3/qb vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=2.916p ps=8.820001u
M1096 XO3/a_95_9# clk gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1097 XO3/a_52_9# XO3/a_15_9# XO3/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1098 XO3/a_52_9# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1099 XO3/a_15_9# ss3 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1100 XO3/a_15_9# clk XO3/a_15_108# vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=4.536p ps=9.72u
M1101 s3 XO3/qb vdd vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=0 ps=0
M1102 XO3/a_143_9# XO3/a_52_9# XO3/qb Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1103 gnd clk XO3/a_143_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1104 XO3/a_15_108# ss3 vdd vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1105 XO3/a_63_9# XO3/a_15_9# XO3/a_52_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1106 gnd p3 Xs3/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=2.268p ps=6.12u
M1107 Xs3/a_52_108# p3 ss3 vdd CMOSP w=3.6u l=0.18u
+  ad=10.368001p pd=27.360003u as=4.536p ps=9.72u
M1108 Xs3/a_31_9# p3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1109 Xs3/a_95_9# Xs3/a_31_9# gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1110 ss3 c3 Xs3/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1111 vdd c3 Xs3/a_4_9# vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=1.458p ps=5.22u
M1112 ss3 Xs3/a_4_9# Xs3/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1113 gnd c3 Xs3/a_4_9# Gnd CMOSN w=0.9u l=0.18u
+  ad=0 pd=0 as=0.729p ps=3.42u
M1114 Xs3/a_52_108# Xs3/a_4_9# vdd vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1115 Xs3/a_31_9# p3 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1116 vdd Xs3/a_31_9# Xs3/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1117 Xs3/a_63_9# c3 ss3 Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1118 gnd p2 Xs2/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=2.268p ps=6.12u
M1119 Xs2/a_52_108# p2 ss2 vdd CMOSP w=3.6u l=0.18u
+  ad=10.368001p pd=27.360003u as=4.536p ps=9.72u
M1120 Xs2/a_31_9# p2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1121 Xs2/a_95_9# Xs2/a_31_9# gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1122 ss2 c2 Xs2/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1123 vdd c2 Xs2/a_4_9# vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=1.458p ps=5.22u
M1124 ss2 Xs2/a_4_9# Xs2/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1125 gnd c2 Xs2/a_4_9# Gnd CMOSN w=0.9u l=0.18u
+  ad=0 pd=0 as=0.729p ps=3.42u
M1126 Xs2/a_52_108# Xs2/a_4_9# vdd vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1127 Xs2/a_31_9# p2 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1128 vdd Xs2/a_31_9# Xs2/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1129 Xs2/a_63_9# c2 ss2 Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1130 XL0/y s0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1131 XL0/y s0 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1132 vdd tb3 t3 vdd CMOSP w=2.7u l=0.18u
+  ad=0 pd=0 as=3.402p ps=7.92u
M1133 t3 tb3 gnd Gnd CMOSN w=1.35u l=0.18u
+  ad=1.701p pd=5.22u as=0 ps=0
M1134 t3 tb3 vdd vdd CMOSP w=2.7u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1135 gnd tb3 t3 Gnd CMOSN w=1.35u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1136 gnd ib0 Xp0/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=2.268p ps=6.12u
M1137 Xp0/a_52_108# ib0 p0 vdd CMOSP w=3.6u l=0.18u
+  ad=10.368001p pd=27.360003u as=4.536p ps=9.72u
M1138 Xp0/a_31_9# ib0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1139 Xp0/a_95_9# Xp0/a_31_9# gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1140 p0 ia0 Xp0/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1141 vdd ia0 Xp0/a_4_9# vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=1.458p ps=5.22u
M1142 p0 Xp0/a_4_9# Xp0/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1143 gnd ia0 Xp0/a_4_9# Gnd CMOSN w=0.9u l=0.18u
+  ad=0 pd=0 as=0.729p ps=3.42u
M1144 Xp0/a_52_108# Xp0/a_4_9# vdd vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1145 Xp0/a_31_9# ib0 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1146 vdd Xp0/a_31_9# Xp0/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1147 Xp0/a_63_9# ia0 p0 Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1148 vdd t0 n4a vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1149 n4a t0 vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.567p ps=2.16u
M1150 gnd ic0 X4a/a_63_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=1.4175p pd=3.51u as=1.4175p ps=3.51u
M1151 vdd ic0 n4a vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.567p ps=2.16u
M1152 X4a/a_95_9# ic0 gnd Gnd CMOSN w=2.25u l=0.18u
+  ad=1.4175p pd=3.51u as=1.4175p ps=3.51u
M1153 vdd t1 n4a vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.567p ps=2.16u
M1154 n4a t3 vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.567p ps=2.16u
M1155 X4a/a_111_9# t3 X4a/a_95_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=1.4175p pd=3.51u as=1.4175p ps=3.51u
M1156 n4a t2 vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.567p ps=2.16u
M1157 X4a/a_15_9# t0 n4a Gnd CMOSN w=2.25u l=0.18u
+  ad=1.4175p pd=3.51u as=1.8225p ps=6.12u
M1158 X4a/a_127_9# t2 X4a/a_111_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=1.4175p pd=3.51u as=1.4175p ps=3.51u
M1159 vdd t2 n4a vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.567p ps=2.16u
M1160 X4a/a_31_9# t1 X4a/a_15_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=1.4175p pd=3.51u as=1.4175p ps=3.51u
M1161 vdd t3 n4a vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.567p ps=2.16u
M1162 X4a/a_143_9# t1 X4a/a_127_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=1.4175p pd=3.51u as=1.4175p ps=3.51u
M1163 X4a/a_47_9# t2 X4a/a_31_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=1.4175p pd=3.51u as=1.4175p ps=3.51u
M1164 n4a t1 vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.567p ps=2.16u
M1165 n4a t0 X4a/a_143_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=1.8225p pd=6.12u as=1.4175p ps=3.51u
M1166 X4a/a_63_9# t3 X4a/a_47_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=1.4175p pd=3.51u as=1.4175p ps=3.51u
M1167 n4a ic0 vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.567p ps=2.16u
M1168 XL1/y s1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1169 XL1/y s1 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1170 gnd ib1 Xp1/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=2.268p ps=6.12u
M1171 Xp1/a_52_108# ib1 p1 vdd CMOSP w=3.6u l=0.18u
+  ad=10.368001p pd=27.360003u as=4.536p ps=9.72u
M1172 Xp1/a_31_9# ib1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1173 Xp1/a_95_9# Xp1/a_31_9# gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1174 p1 ia1 Xp1/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1175 vdd ia1 Xp1/a_4_9# vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=1.458p ps=5.22u
M1176 p1 Xp1/a_4_9# Xp1/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1177 gnd ia1 Xp1/a_4_9# Gnd CMOSN w=0.9u l=0.18u
+  ad=0 pd=0 as=0.729p ps=3.42u
M1178 Xp1/a_52_108# Xp1/a_4_9# vdd vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1179 Xp1/a_31_9# ib1 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1180 vdd Xp1/a_31_9# Xp1/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1181 Xp1/a_63_9# ia1 p1 Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1182 vdd t3 n4b vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1183 X4b/a_79_9# g0 gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1184 vdd g0 n4b vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.567p ps=2.16u
M1185 X4b/a_95_9# t1 X4b/a_79_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1186 n4b g0 vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.567p ps=2.16u
M1187 X4b/a_111_9# t2 X4b/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1188 n4b t3 vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.567p ps=2.16u
M1189 X4b/a_15_9# t3 n4b Gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1190 n4b t3 X4b/a_111_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=1.134p ps=3.06u
M1191 vdd t1 n4b vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.567p ps=2.16u
M1192 X4b/a_31_9# t2 X4b/a_15_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1193 vdd t2 n4b vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.567p ps=2.16u
M1194 X4b/a_47_9# t1 X4b/a_31_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1195 n4b t2 vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.567p ps=2.16u
M1196 gnd g0 X4b/a_47_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1197 n4b t1 vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.567p ps=2.16u
M1198 XL2/y s2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1199 XL2/y s2 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1200 vdd t0 n3a vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=4.860001p ps=19.800001u
M1201 X3a/a_79_9# ic0 gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1202 vdd ic0 n3a vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1203 X3a/a_95_9# t2 X3a/a_79_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1204 n3a ic0 vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1205 X3a/a_111_9# t1 X3a/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1206 n3a t0 vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1207 X3a/a_15_9# t0 n3a Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=2.916p ps=10.440001u
M1208 n3a t0 X3a/a_111_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1209 vdd t2 n3a vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1210 X3a/a_31_9# t1 X3a/a_15_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1211 vdd t1 n3a vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1212 X3a/a_47_9# t2 X3a/a_31_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1213 n3a t1 vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1214 gnd ic0 X3a/a_47_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1215 n3a t2 vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1216 gnd ib2 Xp2/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=2.268p ps=6.12u
M1217 Xp2/a_52_108# ib2 p2 vdd CMOSP w=3.6u l=0.18u
+  ad=10.368001p pd=27.360003u as=4.536p ps=9.72u
M1218 Xp2/a_31_9# ib2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1219 Xp2/a_95_9# Xp2/a_31_9# gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1220 p2 ia2 Xp2/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1221 vdd ia2 Xp2/a_4_9# vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=1.458p ps=5.22u
M1222 p2 Xp2/a_4_9# Xp2/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1223 gnd ia2 Xp2/a_4_9# Gnd CMOSN w=0.9u l=0.18u
+  ad=0 pd=0 as=0.729p ps=3.42u
M1224 Xp2/a_52_108# Xp2/a_4_9# vdd vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1225 Xp2/a_31_9# ib2 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1226 vdd Xp2/a_31_9# Xp2/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1227 Xp2/a_63_9# ia2 p2 Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1228 n4c t2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1229 vdd t3 n4c vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1230 X4c/a_15_9# t3 n4c Gnd CMOSN w=2.7u l=0.18u
+  ad=1.701p pd=3.96u as=2.187p ps=7.02u
M1231 X4c/a_31_9# t2 X4c/a_15_9# Gnd CMOSN w=2.7u l=0.18u
+  ad=1.701p pd=3.96u as=1.701p ps=3.96u
M1232 gnd g1 X4c/a_31_9# Gnd CMOSN w=2.7u l=0.18u
+  ad=2.187p pd=7.02u as=1.701p ps=3.96u
M1233 vdd g1 n4c vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=1.134p ps=3.06u
M1234 XL3/y s3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1235 XL3/y s3 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1236 n3b t1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=3.726p pd=11.34u as=0 ps=0
M1237 vdd t2 n3b vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1238 X3b/a_15_9# t2 n3b Gnd CMOSN w=2.7u l=0.18u
+  ad=3.402p pd=7.92u as=2.187p ps=7.02u
M1239 X3b/a_31_9# t1 X3b/a_15_9# Gnd CMOSN w=2.7u l=0.18u
+  ad=3.402p pd=7.92u as=0 ps=0
M1240 gnd g0 X3b/a_31_9# Gnd CMOSN w=2.7u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1241 vdd g0 n3b vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1242 n2a t1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=3.726p pd=11.34u as=0 ps=0
M1243 vdd t0 n2a vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1244 X2a/a_15_9# t0 n2a Gnd CMOSN w=2.7u l=0.18u
+  ad=3.402p pd=7.92u as=2.187p ps=7.02u
M1245 X2a/a_31_9# t1 X2a/a_15_9# Gnd CMOSN w=2.7u l=0.18u
+  ad=3.402p pd=7.92u as=0 ps=0
M1246 gnd ic0 X2a/a_31_9# Gnd CMOSN w=2.7u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1247 vdd ic0 n2a vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1248 gnd ib3 Xp3/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=2.268p ps=6.12u
M1249 Xp3/a_52_108# ib3 p3 vdd CMOSP w=3.6u l=0.18u
+  ad=10.368001p pd=27.360003u as=4.536p ps=9.72u
M1250 Xp3/a_31_9# ib3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1251 Xp3/a_95_9# Xp3/a_31_9# gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1252 p3 ia3 Xp3/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1253 vdd ia3 Xp3/a_4_9# vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=1.458p ps=5.22u
M1254 p3 Xp3/a_4_9# Xp3/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1255 gnd ia3 Xp3/a_4_9# Gnd CMOSN w=0.9u l=0.18u
+  ad=0 pd=0 as=0.729p ps=3.42u
M1256 Xp3/a_52_108# Xp3/a_4_9# vdd vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1257 Xp3/a_31_9# ib3 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1258 vdd Xp3/a_31_9# Xp3/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1259 Xp3/a_63_9# ia3 p3 Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1260 n4d g2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=1.134p ps=3.06u
M1261 vdd t3 n4d vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1262 X4d/a_15_9# t3 n4d Gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1263 gnd g2 X4d/a_15_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=1.134p ps=3.06u
M1264 n3c g1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1265 vdd t2 n3c vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1266 X3c/a_15_9# t2 n3c Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1267 gnd g1 X3c/a_15_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1268 n2b g0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1269 vdd t1 n2b vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1270 X2b/a_15_9# t1 n2b Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1271 gnd g0 X2b/a_15_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1272 n1a ic0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1273 vdd t0 n1a vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1274 X1a/a_15_9# t0 n1a Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1275 gnd ic0 X1a/a_15_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1276 gb0 ib0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1277 vdd ia0 gb0 vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1278 Xgb0/a_15_9# ia0 gb0 Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1279 gnd ib0 Xgb0/a_15_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1280 gb1 ib1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1281 vdd ia1 gb1 vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1282 Xgb1/a_15_9# ia1 gb1 Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1283 gnd ib1 Xgb1/a_15_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1284 gb3 ib3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1285 vdd ia3 gb3 vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1286 Xgb3/a_15_9# ia3 gb3 Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1287 gnd ib3 Xgb3/a_15_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1288 gb2 ib2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1289 vdd ia2 gb2 vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1290 Xgb2/a_15_9# ia2 gb2 Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1291 gnd ib2 Xgb2/a_15_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1292 c4 XOc4/qb gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1293 gnd clk XOc4/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=2.268p ps=6.12u
M1294 vdd XOc4/a_52_9# XOc4/qb vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=2.916p ps=8.820001u
M1295 XOc4/a_95_9# clk gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1296 XOc4/a_52_9# XOc4/a_15_9# XOc4/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1297 XOc4/a_52_9# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1298 XOc4/a_15_9# sc4 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1299 XOc4/a_15_9# clk XOc4/a_15_108# vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=4.536p ps=9.72u
M1300 c4 XOc4/qb vdd vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=0 ps=0
M1301 XOc4/a_143_9# XOc4/a_52_9# XOc4/qb Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1302 gnd clk XOc4/a_143_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1303 XOc4/a_15_108# sc4 vdd vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1304 XOc4/a_63_9# XOc4/a_15_9# XOc4/a_52_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1305 g0 gb0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1306 g0 gb0 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1307 g1 gb1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1308 g1 gb1 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1309 g2 gb2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1310 g2 gb2 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1311 Xg3/y gb3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1312 Xg3/y gb3 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1313 vdd n4a sc4 vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=5.994p ps=24.12u
M1314 sc4 n4a vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1315 gnd gb3 X4o/a_63_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=0 pd=0 as=2.835p ps=7.02u
M1316 vdd gb3 sc4 vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1317 X4o/a_95_9# gb3 gnd Gnd CMOSN w=2.25u l=0.18u
+  ad=2.835p pd=7.02u as=0 ps=0
M1318 vdd n4b sc4 vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1319 sc4 n4d vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1320 X4o/a_111_9# n4d X4o/a_95_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=2.835p pd=7.02u as=0 ps=0
M1321 sc4 n4c vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1322 X4o/a_15_9# n4a sc4 Gnd CMOSN w=2.25u l=0.18u
+  ad=2.835p pd=7.02u as=3.645p ps=12.240001u
M1323 X4o/a_127_9# n4c X4o/a_111_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=2.835p pd=7.02u as=0 ps=0
M1324 vdd n4c sc4 vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1325 X4o/a_31_9# n4b X4o/a_15_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=2.835p pd=7.02u as=0 ps=0
M1326 vdd n4d sc4 vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1327 X4o/a_143_9# n4b X4o/a_127_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=2.835p pd=7.02u as=0 ps=0
M1328 X4o/a_47_9# n4c X4o/a_31_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=2.835p pd=7.02u as=0 ps=0
M1329 sc4 n4b vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1330 sc4 n4a X4o/a_143_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1331 X4o/a_63_9# n4d X4o/a_47_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1332 sc4 gb3 vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1333 vdd n3a c3 vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=4.860001p ps=19.800001u
M1334 X3o/a_79_9# gb2 gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1335 vdd gb2 c3 vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1336 X3o/a_95_9# n3c X3o/a_79_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1337 c3 gb2 vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1338 X3o/a_111_9# n3b X3o/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1339 c3 n3a vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1340 X3o/a_15_9# n3a c3 Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=2.916p ps=10.440001u
M1341 c3 n3a X3o/a_111_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1342 vdd n3c c3 vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1343 X3o/a_31_9# n3b X3o/a_15_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1344 vdd n3b c3 vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1345 X3o/a_47_9# n3c X3o/a_31_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1346 c3 n3b vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1347 gnd gb2 X3o/a_47_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1348 c3 n3c vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1349 ib0 XIb0/qb gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1350 gnd clk XIb0/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=2.268p ps=6.12u
M1351 vdd XIb0/a_52_9# XIb0/qb vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=2.916p ps=8.820001u
M1352 XIb0/a_95_9# clk gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1353 XIb0/a_52_9# XIb0/a_15_9# XIb0/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1354 XIb0/a_52_9# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1355 XIb0/a_15_9# b0 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1356 XIb0/a_15_9# clk XIb0/a_15_108# vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=4.536p ps=9.72u
M1357 ib0 XIb0/qb vdd vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=0 ps=0
M1358 XIb0/a_143_9# XIb0/a_52_9# XIb0/qb Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1359 gnd clk XIb0/a_143_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1360 XIb0/a_15_108# b0 vdd vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1361 XIb0/a_63_9# XIb0/a_15_9# XIb0/a_52_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1362 c2 n2b vdd vdd CMOSP w=1.8u l=0.18u
+  ad=3.726p pd=11.34u as=0 ps=0
M1363 vdd n2a c2 vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1364 X2o/a_15_9# n2a c2 Gnd CMOSN w=2.7u l=0.18u
+  ad=3.402p pd=7.92u as=2.187p ps=7.02u
M1365 X2o/a_31_9# n2b X2o/a_15_9# Gnd CMOSN w=2.7u l=0.18u
+  ad=3.402p pd=7.92u as=0 ps=0
M1366 gnd gb1 X2o/a_31_9# Gnd CMOSN w=2.7u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1367 vdd gb1 c2 vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1368 ib1 XIb1/qb gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1369 gnd clk XIb1/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=2.268p ps=6.12u
M1370 vdd XIb1/a_52_9# XIb1/qb vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=2.916p ps=8.820001u
M1371 XIb1/a_95_9# clk gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1372 XIb1/a_52_9# XIb1/a_15_9# XIb1/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1373 XIb1/a_52_9# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1374 XIb1/a_15_9# b1 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1375 XIb1/a_15_9# clk XIb1/a_15_108# vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=4.536p ps=9.72u
M1376 ib1 XIb1/qb vdd vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=0 ps=0
M1377 XIb1/a_143_9# XIb1/a_52_9# XIb1/qb Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1378 gnd clk XIb1/a_143_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1379 XIb1/a_15_108# b1 vdd vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1380 XIb1/a_63_9# XIb1/a_15_9# XIb1/a_52_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1381 ia0 XIa0/qb gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1382 gnd clk XIa0/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=2.268p ps=6.12u
M1383 vdd XIa0/a_52_9# XIa0/qb vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=2.916p ps=8.820001u
M1384 XIa0/a_95_9# clk gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1385 XIa0/a_52_9# XIa0/a_15_9# XIa0/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1386 XIa0/a_52_9# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1387 XIa0/a_15_9# a0 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1388 XIa0/a_15_9# clk XIa0/a_15_108# vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=4.536p ps=9.72u
M1389 ia0 XIa0/qb vdd vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=0 ps=0
M1390 XIa0/a_143_9# XIa0/a_52_9# XIa0/qb Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1391 gnd clk XIa0/a_143_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1392 XIa0/a_15_108# a0 vdd vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1393 XIa0/a_63_9# XIa0/a_15_9# XIa0/a_52_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1394 c1 gb0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1395 vdd n1a c1 vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1396 X1o/a_15_9# n1a c1 Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1397 gnd gb0 X1o/a_15_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1398 ic0 XIc/qb gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1399 gnd clk XIc/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=2.268p ps=6.12u
M1400 vdd XIc/a_52_9# XIc/qb vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=2.916p ps=8.820001u
M1401 XIc/a_95_9# clk gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1402 XIc/a_52_9# XIc/a_15_9# XIc/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1403 XIc/a_52_9# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1404 XIc/a_15_9# c0 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1405 XIc/a_15_9# clk XIc/a_15_108# vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=4.536p ps=9.72u
M1406 ic0 XIc/qb vdd vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=0 ps=0
M1407 XIc/a_143_9# XIc/a_52_9# XIc/qb Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1408 gnd clk XIc/a_143_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1409 XIc/a_15_108# c0 vdd vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1410 XIc/a_63_9# XIc/a_15_9# XIc/a_52_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1411 ib2 XIb2/qb gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1412 gnd clk XIb2/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=2.268p ps=6.12u
M1413 vdd XIb2/a_52_9# XIb2/qb vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=2.916p ps=8.820001u
M1414 XIb2/a_95_9# clk gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1415 XIb2/a_52_9# XIb2/a_15_9# XIb2/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1416 XIb2/a_52_9# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1417 XIb2/a_15_9# b2 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1418 XIb2/a_15_9# clk XIb2/a_15_108# vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=4.536p ps=9.72u
M1419 ib2 XIb2/qb vdd vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=0 ps=0
M1420 XIb2/a_143_9# XIb2/a_52_9# XIb2/qb Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1421 gnd clk XIb2/a_143_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1422 XIb2/a_15_108# b2 vdd vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1423 XIb2/a_63_9# XIb2/a_15_9# XIb2/a_52_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1424 ia1 XIa1/qb gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1425 gnd clk XIa1/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=2.268p ps=6.12u
M1426 vdd XIa1/a_52_9# XIa1/qb vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=2.916p ps=8.820001u
M1427 XIa1/a_95_9# clk gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1428 XIa1/a_52_9# XIa1/a_15_9# XIa1/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1429 XIa1/a_52_9# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1430 XIa1/a_15_9# a1 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1431 XIa1/a_15_9# clk XIa1/a_15_108# vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=4.536p ps=9.72u
M1432 ia1 XIa1/qb vdd vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=0 ps=0
M1433 XIa1/a_143_9# XIa1/a_52_9# XIa1/qb Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1434 gnd clk XIa1/a_143_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1435 XIa1/a_15_108# a1 vdd vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1436 XIa1/a_63_9# XIa1/a_15_9# XIa1/a_52_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1437 ib3 XIb3/qb gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1438 gnd clk XIb3/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=2.268p ps=6.12u
M1439 vdd XIb3/a_52_9# XIb3/qb vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=2.916p ps=8.820001u
M1440 XIb3/a_95_9# clk gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1441 XIb3/a_52_9# XIb3/a_15_9# XIb3/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1442 XIb3/a_52_9# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1443 XIb3/a_15_9# b3 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1444 XIb3/a_15_9# clk XIb3/a_15_108# vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=4.536p ps=9.72u
M1445 ib3 XIb3/qb vdd vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=0 ps=0
M1446 XIb3/a_143_9# XIb3/a_52_9# XIb3/qb Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1447 gnd clk XIb3/a_143_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1448 XIb3/a_15_108# b3 vdd vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1449 XIb3/a_63_9# XIb3/a_15_9# XIb3/a_52_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1450 ia2 XIa2/qb gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1451 gnd clk XIa2/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=2.268p ps=6.12u
M1452 vdd XIa2/a_52_9# XIa2/qb vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=2.916p ps=8.820001u
M1453 XIa2/a_95_9# clk gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1454 XIa2/a_52_9# XIa2/a_15_9# XIa2/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1455 XIa2/a_52_9# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1456 XIa2/a_15_9# a2 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1457 XIa2/a_15_9# clk XIa2/a_15_108# vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=4.536p ps=9.72u
M1458 ia2 XIa2/qb vdd vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=0 ps=0
M1459 XIa2/a_143_9# XIa2/a_52_9# XIa2/qb Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1460 gnd clk XIa2/a_143_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1461 XIa2/a_15_108# a2 vdd vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1462 XIa2/a_63_9# XIa2/a_15_9# XIa2/a_52_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1463 ia3 XIa3/qb gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1464 gnd clk XIa3/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=2.268p ps=6.12u
M1465 vdd XIa3/a_52_9# XIa3/qb vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=2.916p ps=8.820001u
M1466 XIa3/a_95_9# clk gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1467 XIa3/a_52_9# XIa3/a_15_9# XIa3/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1468 XIa3/a_52_9# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1469 XIa3/a_15_9# a3 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1470 XIa3/a_15_9# clk XIa3/a_15_108# vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=4.536p ps=9.72u
M1471 ia3 XIa3/qb vdd vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=0 ps=0
M1472 XIa3/a_143_9# XIa3/a_52_9# XIa3/qb Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1473 gnd clk XIa3/a_143_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1474 XIa3/a_15_108# a3 vdd vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1475 XIa3/a_63_9# XIa3/a_15_9# XIa3/a_52_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
C0 p1 c0 3.38e-19
C1 XL2/y clk 2.65e-20
C2 n2b g1 0.002795f
C3 tb3 p1 0.002162f
C4 Xs3/a_52_108# ss3 0.291639f
C5 t3 XIc/a_52_9# 0.021839f
C6 p0 clk 4.30569f
C7 c2 ic0 0.004146f
C8 a1 ia1 0.516298f
C9 clk XIa1/a_95_9# 2.29e-20
C10 vdd XIa3/a_15_9# 0.164234f
C11 Xp3/a_31_9# p3 0.178669f
C12 X4b/a_47_9# gb3 0.010894f
C13 g1 XIa3/a_52_9# 0.002076f
C14 XIa0/a_52_9# a0 0.009373f
C15 tb2 t2 0.297132f
C16 t0 ia0 0.007949f
C17 Xs3/a_4_9# g0 0.001503f
C18 XO3/qb g1 0.002084f
C19 XO2/a_15_9# vdd 0.164234f
C20 XO0/a_52_9# clk 0.60326f
C21 g1 XIb2/a_15_108# 2.13e-20
C22 g2 XIc/qb 0.004267f
C23 gb2 ic0 3.204758f
C24 XO0/a_52_9# XO0/qb 0.237231f
C25 gb0 XIa1/a_63_9# 1.15e-20
C26 gb1 XIb2/qb 0.08579f
C27 t3 Xp3/a_31_9# 0.009657f
C28 XO1/a_95_9# gb3 0.010894f
C29 XL1/y p2 0.001503f
C30 ss2 p3 0.005713f
C31 XO2/a_52_9# g1 0.002074f
C32 gb0 ib1 0.003776f
C33 X1a/a_15_9# clk 2.9e-20
C34 g0 n3c 0.114505f
C35 gb3 X4o/a_15_9# 0.010935f
C36 n4c gnd 0.061091f
C37 p1 XIb2/a_143_9# 0.006264f
C38 ss0 p2 0.022276f
C39 ss2 t3 0.042107f
C40 t1 n3a 0.065976f
C41 clk XIa3/a_15_9# 0.445174f
C42 t3 X2o/a_31_9# 0.010904f
C43 Xp0/a_4_9# ib0 0.303477f
C44 clk XIb2/a_63_9# 2.29e-20
C45 t0 Xs2/a_31_9# 6.24e-19
C46 Xnr3/a_15_108# t2 2.29e-20
C47 gnd XIb2/a_52_9# 0.111381f
C48 p2 Xp3/a_4_9# 0.049245f
C49 vdd XIa1/a_15_108# 3.17e-19
C50 XO2/a_15_9# clk 0.446295f
C51 Xs0/a_52_108# ic0 0.017417f
C52 t0 Xs1/a_4_9# 0.001555f
C53 Xs0/a_4_9# t1 9.52e-19
C54 gb1 a2 0.005028f
C55 X3o/a_95_9# gnd 3.97e-19
C56 p1 p2 0.007803f
C57 t2 gb3 0.011113f
C58 g0 ib1 0.005933f
C59 gb0 XIb2/a_15_9# 0.002641f
C60 gb3 XIc/a_15_9# 0.012178f
C61 XO1/qb p3 4.28e-19
C62 n4a X4b/a_111_9# 0.003767f
C63 Xp1/a_4_9# p1 0.352851f
C64 p1 XIa2/a_63_9# 0.006264f
C65 XO1/a_52_9# p2 4.24e-19
C66 t3 n4a 0.092854f
C67 p0 ia1 0.987468f
C68 p1 XIc/a_95_9# 0.003744f
C69 n4c vdd 0.788761f
C70 XO1/qb t3 0.01152f
C71 XIa1/a_95_9# ia1 0.006264f
C72 p3 gb1 0.006256f
C73 Xs0/a_95_9# t3 0.008665f
C74 XO1/a_15_9# t2 1.51e-20
C75 t1 Xs2/a_52_108# 0.013381f
C76 gnd ib2 0.062059f
C77 t0 XIb3/a_52_9# 0.043412f
C78 XO2/a_63_9# s2 0.003784f
C79 g1 XIa2/qb 0.002084f
C80 vdd XIb2/a_52_9# 0.356937f
C81 XIb1/a_143_9# gnd 3.97e-19
C82 Xp0/a_95_9# gb0 3.44e-20
C83 p1 Xp3/a_95_9# 0.003744f
C84 t3 gb1 0.01294f
C85 s3 g0 0.025045f
C86 t2 Xg3/y 1.51e-20
C87 XO3/a_15_9# g2 0.003728f
C88 Xp2/a_52_108# p2 0.291639f
C89 g0 XIb2/a_15_9# 0.007596f
C90 gb2 c0 5.53e-19
C91 g1 ic0 0.070104f
C92 X4o/a_143_9# gnd 3.97e-19
C93 gb0 XIa1/a_52_9# 0.003588f
C94 tb1 g1 0.032242f
C95 tb3 gb2 0.00482f
C96 gb0 b1 5.65e-19
C97 p2 XIb3/qb 0.002246f
C98 g2 sc4 1.92e-19
C99 XOc4/a_15_108# vdd 3.17e-19
C100 X2b/a_15_9# gnd 3.97e-19
C101 XL0/y p1 9.07e-19
C102 s1 p2 0.010814f
C103 p2 c1 0.011979f
C104 n4c clk 0.01375f
C105 t0 ia3 0.03523f
C106 t1 XIb3/a_15_9# 0.003713f
C107 t2 XIc/a_52_9# 3.55e-19
C108 n4b g0 0.046851f
C109 Xp0/a_52_108# vdd 0.224852f
C110 XO3/a_143_9# gnd 3.97e-19
C111 clk XIb2/a_52_9# 0.60326f
C112 XIc/a_52_9# XIc/a_15_9# 0.416503f
C113 gnd XIc/qb 0.056859f
C114 p2 n2a 0.010285f
C115 n3a p3 0.062616f
C116 vdd ib2 1.092652f
C117 t0 s2 0.02651f
C118 s0 t1 0.00428f
C119 g0 XIa1/a_52_9# 0.004124f
C120 gb0 ia2 0.003774f
C121 X3o/a_95_9# clk 2.29e-20
C122 X3o/a_31_9# gnd 3.97e-19
C123 gb3 ib3 0.622281f
C124 g0 b1 0.001115f
C125 t3 n3a 0.043399f
C126 n4a X4b/a_47_9# 0.003767f
C127 tb2 g2 0.034394f
C128 t2 Xp3/a_31_9# 3.55e-19
C129 t1 gb0 0.002074f
C130 c2 p2 0.343211f
C131 p1 XIa2/a_52_9# 0.007972f
C132 Xs0/a_4_9# p3 5.11e-19
C133 XIa3/a_52_9# ia3 0.011748f
C134 p0 a1 0.013603f
C135 Xgb3/a_15_9# gb3 0.011185f
C136 ss0 p1 0.228934f
C137 t2 ss2 3.6e-19
C138 t3 X1o/a_15_9# 0.008665f
C139 p2 gb2 0.007085f
C140 Xs2/a_31_9# ic0 0.002064f
C141 XIa1/a_15_9# XIa1/qb 0.007763f
C142 Xp0/a_31_9# ia0 0.017638f
C143 Xs0/a_4_9# t3 0.009655f
C144 XO1/a_63_9# s1 0.003784f
C145 XIb1/qb XIa1/qb 0.01305f
C146 Xs1/a_4_9# ic0 0.002064f
C147 gnd b2 0.001733f
C148 clk ib2 0.019888f
C149 Xp3/a_31_9# Xp3/a_52_108# 0.004045f
C150 t0 XIa1/qb 0.001831f
C151 t1 Xs1/a_31_9# 0.00206f
C152 Xs3/a_4_9# c3 0.18953f
C153 XO2/a_52_9# s2 0.014498f
C154 XIb1/a_143_9# clk 2.29e-20
C155 g0 ia2 0.015582f
C156 Xg3/y ib3 0.006613f
C157 vdd XIc/qb 0.393711f
C158 XIb1/a_15_9# gnd 0.057385f
C159 Xp0/a_4_9# gb0 9.56e-19
C160 p1 Xp3/a_4_9# 0.001223f
C161 X4o/a_143_9# clk 2.29e-20
C162 g1 c0 1.37e-20
C163 X4o/a_95_9# gnd 3.97e-19
C164 gb0 XIb2/qb 0.002078f
C165 ss1 gb3 0.066407f
C166 Xs2/a_52_108# p3 0.03279f
C167 Xnr3/a_15_108# g2 0.006276f
C168 tb3 g1 0.001543f
C169 n3c c3 0.097695f
C170 t1 g0 0.823451f
C171 gb0 XIb1/a_95_9# 1.15e-20
C172 X2b/a_15_9# clk 2.29e-20
C173 gb3 X2o/a_15_9# 0.010894f
C174 t2 Xp2/a_4_9# 7.39e-19
C175 p0 XIa3/a_143_9# 0.006276f
C176 XOc4/a_95_9# c4 4.58e-20
C177 gb3 g2 0.009178f
C178 X4c/a_15_9# gnd 3.97e-19
C179 s1 XL1/y 0.172737f
C180 t2 n4a 0.057952f
C181 Xp1/a_63_9# gnd 3.97e-19
C182 Xs1/a_63_9# t3 0.008665f
C183 XO1/qb t2 3.55e-19
C184 gnd XIa2/a_143_9# 3.97e-19
C185 t0 a3 0.001518f
C186 XO3/a_143_9# clk 2.29e-20
C187 XO3/a_15_9# gnd 0.057385f
C188 ss1 XO1/a_15_9# 0.12664f
C189 clk XIc/qb 0.505831f
C190 Xp0/a_4_9# g0 0.001494f
C191 XL0/y gb2 0.003709f
C192 vdd b2 0.283672f
C193 gb0 a2 5.65e-19
C194 g0 XIb2/qb 0.002624f
C195 gb3 b3 3.84e-19
C196 XL1/y n2a 0.042506f
C197 X3o/a_31_9# clk 3.64e-20
C198 XO1/a_15_9# g2 0.003713f
C199 vdd XIb1/a_15_9# 0.164234f
C200 sc4 gnd 0.120091f
C201 t2 gb1 0.001854f
C202 gb1 XIc/a_15_9# 3.07e-19
C203 Xp3/a_31_9# ib3 0.259896f
C204 Xs0/a_63_9# gb3 0.010894f
C205 g2 Xg3/y 0.003713f
C206 p1 XIb3/qb 0.004262f
C207 s0 p3 0.090543f
C208 XIa3/a_52_9# a3 0.009373f
C209 Xp0/a_52_108# ia1 0.01044f
C210 p0 XIa1/a_95_9# 0.006276f
C211 X4b/a_79_9# gnd 3.97e-19
C212 p1 c1 0.499519f
C213 Xs3/a_31_9# Xs3/a_4_9# 0.175543f
C214 p3 gb0 0.003116f
C215 t1 XIa3/qb 0.004267f
C216 p2 g1 0.002656f
C217 s0 t3 0.031338f
C218 XO1/a_52_9# s1 0.014498f
C219 XIb1/a_143_9# ia1 0.006264f
C220 Xp1/a_4_9# g1 0.002081f
C221 XL1/y gb2 0.003709f
C222 s2 ic0 0.00428f
C223 clk b2 0.018471f
C224 XO1/a_143_9# gnd 3.97e-19
C225 t1 XO2/qb 0.004267f
C226 XO3/a_15_9# vdd 0.164234f
C227 g0 a2 0.001115f
C228 XIb1/a_15_9# clk 0.445174f
C229 t3 gb0 0.039163f
C230 Xs2/a_95_9# gb3 0.010894f
C231 XO3/a_52_9# g1 0.002076f
C232 tb2 gnd 0.058734f
C233 t0 XO0/a_15_9# 0.00305f
C234 X4o/a_95_9# clk 2.29e-20
C235 gb2 XIc/a_15_108# 0.006276f
C236 g2 XIc/a_52_9# 0.004267f
C237 X4o/a_31_9# gnd 3.97e-19
C238 ss0 gb2 0.006508f
C239 sc4 vdd 1.128301f
C240 Xs1/a_31_9# p3 0.001624f
C241 g1 n4d 3.84e-19
C242 X3c/a_15_9# gnd 3.97e-19
C243 t2 n3a 0.080921f
C244 p0 XIa3/a_15_9# 0.004814f
C245 X4c/a_15_9# clk 2.29e-20
C246 XOc4/a_15_9# XOc4/qb 0.007763f
C247 Xp1/a_63_9# clk 2.29e-20
C248 p0 XIb2/a_63_9# 0.006276f
C249 p3 g0 0.005447f
C250 Xp3/a_31_9# g2 0.004267f
C251 Xp3/a_4_9# gb2 0.004266f
C252 Xp1/a_31_9# gnd 0.056859f
C253 Xs1/a_31_9# t3 0.009657f
C254 clk XIa2/a_143_9# 2.29e-20
C255 gnd XIa2/a_15_9# 0.057385f
C256 p1 gb2 0.005383f
C257 XO3/a_15_9# clk 0.446295f
C258 t0 Xs3/a_4_9# 0.003358f
C259 Xs0/a_4_9# t2 3.55e-19
C260 gnd XIc/a_63_9# 3.97e-19
C261 XL0/y g1 0.001773f
C262 ss2 g2 0.006508f
C263 t3 g0 0.08547f
C264 Xs0/a_52_108# ss0 0.291639f
C265 gb0 XIa2/a_95_9# 1.15e-20
C266 gb1 ib3 0.012201f
C267 XO1/a_52_9# gb2 0.004263f
C268 sc4 clk 0.423822f
C269 t0 n3c 0.025332f
C270 tb2 vdd 0.478818f
C271 gb3 gnd 0.590667f
C272 Xs0/a_31_9# gb3 0.010984f
C273 s1 n2a 1.92e-19
C274 t3 X3a/a_111_9# 0.008665f
C275 t1 n1a 0.003569f
C276 s3 XL3/y 0.172737f
C277 Xs2/a_31_9# p2 0.259896f
C278 Xp3/a_63_9# gnd 3.97e-19
C279 Xs1/a_4_9# p2 0.048534f
C280 t3 X4a/a_111_9# 0.010863f
C281 gb0 Xgb2/a_15_9# 1.15e-20
C282 X4b/a_79_9# clk 2.29e-20
C283 X4b/a_15_9# gnd 3.97e-19
C284 t2 Xs2/a_52_108# 5.35e-20
C285 XO3/a_15_9# ss3 0.12664f
C286 X2a/a_31_9# gb3 0.010894f
C287 Xp2/a_52_108# gb2 0.013435f
C288 Xp2/a_4_9# g2 0.004267f
C289 Xp1/a_31_9# vdd 0.328787f
C290 tb3 ia3 0.211194f
C291 ss1 XO1/qb 0.507232f
C292 XIb1/a_15_9# ia1 0.002615f
C293 XO1/a_143_9# clk 2.29e-20
C294 XL1/y g1 0.001773f
C295 n4a g2 0.031557f
C296 vdd XIa2/a_15_9# 0.164234f
C297 XO1/a_15_9# gnd 0.057385f
C298 g1 XIa2/a_52_9# 0.002076f
C299 gb2 XIb3/qb 0.004267f
C300 XIb1/qb ib1 0.452736f
C301 t0 ib1 0.7632f
C302 tb2 clk 7.03e-19
C303 Xs2/a_4_9# gb3 0.010984f
C304 s1 gb2 0.004267f
C305 XO1/qb g2 0.004267f
C306 t1 c3 0.008637f
C307 Xp2/a_31_9# Xp2/a_4_9# 0.175543f
C308 Xnr3/a_15_108# vdd 3.17e-19
C309 X4o/a_31_9# clk 4.09e-20
C310 g1 XIc/a_15_108# 2.13e-20
C311 gb2 c1 0.008525f
C312 Xg3/y gnd 0.055126f
C313 ss1 gb1 0.032315f
C314 X3o/a_79_9# c3 0.003784f
C315 ss0 g1 0.002093f
C316 c2 n2a 0.169594f
C317 p2 XIb3/a_52_9# 4.24e-19
C318 XO2/qb p3 4.28e-19
C319 X3c/a_15_9# clk 2.29e-20
C320 gb3 vdd 0.991748f
C321 gb1 g2 0.002063f
C322 Xp2/a_95_9# gnd 3.97e-19
C323 Xs2/a_95_9# ss2 0.003784f
C324 Xp1/a_31_9# clk 3.55e-19
C325 p0 XIb2/a_52_9# 0.00798f
C326 XIb3/a_143_9# ib3 0.006551f
C327 Xp3/a_4_9# g1 9.67e-19
C328 n2a gb2 0.010209f
C329 XO2/qb t3 0.01152f
C330 t2 XIb3/a_15_9# 1.51e-20
C331 clk XIa2/a_15_9# 0.445174f
C332 Xp2/a_31_9# gb1 0.028627f
C333 n3b X3c/a_15_9# 0.003744f
C334 p1 g1 0.002656f
C335 clk XIc/a_63_9# 2.29e-20
C336 t0 s3 0.02651f
C337 s0 t2 3.55e-19
C338 gnd XIc/a_52_9# 0.111381f
C339 t0 XIb2/a_15_9# 0.00312f
C340 X4a/a_143_9# gb3 0.010894f
C341 XO0/a_15_9# ic0 0.003713f
C342 c2 gb2 0.010762f
C343 XO1/a_15_9# vdd 0.164234f
C344 XO0/a_15_108# t1 0.006276f
C345 gb1 b3 0.005028f
C346 XO1/a_52_9# g1 0.002074f
C347 t2 gb0 0.001847f
C348 p2 ia3 0.032398f
C349 gb0 XIc/a_15_9# 0.002633f
C350 gb3 clk 0.08138f
C351 Xg3/y vdd 0.161946f
C352 XO0/qb gb3 0.011924f
C353 t3 X3a/a_47_9# 0.008665f
C354 Xp3/a_63_9# clk 2.29e-20
C355 Xp3/a_31_9# gnd 0.056859f
C356 p1 XIb3/a_63_9# 0.006264f
C357 t3 X4a/a_47_9# 0.010863f
C358 t1 XL3/y 0.00189f
C359 Xp0/a_52_108# p0 0.291639f
C360 p0 ib2 0.005927f
C361 X4b/a_15_9# clk 2.29e-20
C362 t0 n4b 1.92e-19
C363 XO3/qb s3 0.449967f
C364 p0 XIb1/a_143_9# 0.006276f
C365 p3 n1a 0.021829f
C366 n3b gb3 0.015796f
C367 Xp2/a_52_108# g1 0.006283f
C368 n3a g2 0.02635f
C369 Xs3/a_4_9# ic0 0.002081f
C370 XIa1/a_52_9# XIa1/a_15_9# 0.416503f
C371 ss2 gnd 0.119397f
C372 XO0/a_95_9# t3 0.008665f
C373 Xs1/a_31_9# t2 3.55e-19
C374 t1 Xs3/a_31_9# 0.00206f
C375 XO1/a_15_9# clk 0.446295f
C376 t0 XIa1/a_52_9# 0.043412f
C377 g1 XIb3/qb 0.002084f
C378 n3c ic0 0.00305f
C379 vdd XIc/a_52_9# 0.356937f
C380 b1 XIb1/qb 0.497799f
C381 X2o/a_31_9# gnd 3.97e-19
C382 t0 b1 0.001518f
C383 t3 n1a 0.031647f
C384 ss3 gb3 0.066407f
C385 s1 g1 0.004523f
C386 t2 g0 0.097533f
C387 XLc4/y gnd 0.055126f
C388 Xg3/y clk 3.78e-21
C389 g0 XIc/a_15_9# 0.007596f
C390 g1 c1 0.004495f
C391 t3 X3b/a_31_9# 0.010904f
C392 Xs0/a_52_108# gb2 0.013381f
C393 Xs0/a_4_9# g2 0.004267f
C394 c4 sc4 0.512386f
C395 Xp2/a_95_9# clk 2.29e-20
C396 Xp3/a_31_9# vdd 0.328787f
C397 Xp2/a_4_9# gnd 0.056255f
C398 Xp1/a_31_9# ia1 0.017638f
C399 p3 c3 0.403055f
C400 Xs3/a_63_9# t3 0.008665f
C401 Xs2/a_4_9# ss2 0.352631f
C402 Xs1/a_4_9# p1 0.303187f
C403 p0 XIc/qb 0.002561f
C404 n2a g1 0.004004f
C405 XIb3/a_15_9# ib3 0.019214f
C406 n4a gnd 0.124384f
C407 Xp2/a_63_9# gb0 1.15e-20
C408 t0 ia2 1.016481f
C409 Xs1/a_63_9# ss1 0.003784f
C410 X3a/a_95_9# gb3 0.010894f
C411 t3 c3 0.043626f
C412 XO1/qb gnd 0.056859f
C413 ss2 vdd 0.554427f
C414 clk XIc/a_52_9# 0.60326f
C415 X4a/a_95_9# gb3 0.010894f
C416 Xs2/a_52_108# g2 0.013381f
C417 c2 g1 0.004719f
C418 Xs0/a_95_9# gnd 3.97e-19
C419 tb1 ib1 0.241844f
C420 t0 t1 1.217702f
C421 gb0 ib3 0.043964f
C422 XIb0/qb ib0 0.451664f
C423 XLc4/y vdd 0.161601f
C424 tb0 ib0 0.242843f
C425 p2 a3 0.013362f
C426 gb1 gnd 0.058592f
C427 Xs0/a_31_9# gb1 0.028627f
C428 t1 n2b 0.180281f
C429 Xp3/a_31_9# clk 3.55e-19
C430 g1 gb2 0.036124f
C431 p1 XIb3/a_52_9# 0.007972f
C432 p0 b2 5.53e-19
C433 gb0 Xgb3/a_15_9# 6.54e-21
C434 t2 XIa3/qb 3.55e-19
C435 Xp2/a_4_9# vdd 0.354395f
C436 p0 XIb1/a_15_9# 0.004814f
C437 t1 XIa3/a_52_9# 0.00206f
C438 s3 ic0 0.004297f
C439 n4a vdd 1.270678f
C440 ss2 clk 0.383828f
C441 t0 Xp0/a_4_9# 0.003888f
C442 XO2/qb t2 3.55e-19
C443 t1 XO3/qb 0.004267f
C444 X2a/a_15_9# n2a 3.21e-20
C445 t1 XIb2/a_15_108# 0.005828f
C446 XO2/a_15_108# ic0 0.006276f
C447 Xs1/a_4_9# c1 0.18953f
C448 t0 XIb2/qb 0.001831f
C449 t1 XO2/a_52_9# 0.00206f
C450 XO1/qb vdd 0.393813f
C451 g0 ib3 0.047685f
C452 X2o/a_31_9# clk 2.29e-20
C453 g2 XIb3/a_15_9# 0.003713f
C454 ib0 gnd 0.080636f
C455 Xs2/a_4_9# gb1 0.0087f
C456 Xp3/a_4_9# ia3 0.176801f
C457 t3 XL3/y 0.008838f
C458 Xs0/a_52_108# g1 0.00531f
C459 s0 g2 0.004267f
C460 Xs3/a_31_9# p3 0.259896f
C461 p0 Xp1/a_63_9# 0.006276f
C462 p1 ia3 0.004057f
C463 X4a/a_143_9# n4a 0.003784f
C464 XOc4/qb n4d 0.01305f
C465 gb1 vdd 0.90162f
C466 p0 XIa2/a_143_9# 0.006276f
C467 Xp2/a_4_9# clk 3.57e-19
C468 n4b ic0 3.84e-19
C469 gb0 g2 0.00206f
C470 XOc4/a_52_9# XOc4/a_15_9# 0.416503f
C471 n3a gnd 0.120705f
C472 XO0/a_15_9# p2 3.07e-19
C473 Xs3/a_31_9# t3 0.009657f
C474 Xs2/a_31_9# c2 0.017638f
C475 n4a clk 0.694441f
C476 XIb3/a_52_9# XIb3/qb 0.237231f
C477 XIb3/a_15_9# b3 0.12664f
C478 XO2/a_63_9# t3 0.008665f
C479 gnd XIb3/a_143_9# 3.97e-19
C480 XIb2/a_52_9# ib2 0.011765f
C481 t0 a2 0.001518f
C482 Xp2/a_31_9# gb0 0.002077f
C483 X3a/a_31_9# gb3 0.010894f
C484 XO1/qb clk 0.505831f
C485 Xs1/a_31_9# ss1 0.17961f
C486 gnd X1o/a_15_9# 3.97e-19
C487 Xs0/a_95_9# clk 2.29e-20
C488 X4a/a_31_9# gb3 0.010894f
C489 n4b X4d/a_15_9# 0.006247f
C490 Xs2/a_31_9# gb2 0.004263f
C491 Xs0/a_4_9# gnd 0.056255f
C492 Xs0/a_31_9# Xs0/a_4_9# 0.175543f
C493 gb0 b3 8.4e-21
C494 ss1 g0 0.024276f
C495 Xs1/a_4_9# gb2 0.004263f
C496 Xs1/a_31_9# g2 0.004267f
C497 b0 XIb0/qb 0.497799f
C498 vdd ib0 1.001332f
C499 t2 n1a 3.71e-19
C500 Xp2/a_52_108# ia3 0.01044f
C501 gb1 clk 0.004379f
C502 g0 X2o/a_15_9# 3.72e-20
C503 XO0/a_63_9# gb3 0.010894f
C504 XO0/qb gb1 0.081235f
C505 g0 g2 0.003716f
C506 t0 p3 0.06103f
C507 XIb3/qb ia3 0.005135f
C508 XIa2/qb ia2 0.449555f
C509 n3a vdd 1.138393f
C510 XO0/a_143_9# p1 0.003744f
C511 XO3/a_63_9# s3 0.003784f
C512 Xp2/a_31_9# g0 0.002608f
C513 p3 n2b 0.021608f
C514 X3b/a_15_9# gb3 0.010894f
C515 t1 XIa2/qb 0.004283f
C516 tb2 p0 0.007049f
C517 t0 t3 0.061175f
C518 t1 ic0 4.51057f
C519 Xs1/a_63_9# gnd 3.97e-19
C520 t2 c3 9.7e-19
C521 tb1 t1 0.292529f
C522 XIb0/qb XIa0/qb 0.01305f
C523 g0 b3 3.36e-21
C524 gb2 XIb3/a_52_9# 0.004263f
C525 XIb1/a_52_9# ib1 0.010109f
C526 b0 gnd 0.001733f
C527 ib0 clk 0.147024f
C528 t3 n2b 0.036556f
C529 n4b X4c/a_31_9# 0.003749f
C530 Xs0/a_4_9# vdd 0.354374f
C531 XO2/a_143_9# gb3 0.010894f
C532 gb0 XIb0/qb 3.84e-19
C533 p0 Xp1/a_31_9# 0.00426f
C534 p1 a3 5.65e-19
C535 XO2/a_52_9# p3 4.28e-19
C536 X4a/a_95_9# n4a 0.003784f
C537 tb0 gb0 0.002632f
C538 p0 XIa2/a_15_9# 0.004814f
C539 n3a clk 0.386331f
C540 XO3/qb t3 0.01152f
C541 Xs2/a_4_9# Xs2/a_52_108# 0.003846f
C542 XIb2/qb XIa2/qb 0.01305f
C543 p0 XIc/a_63_9# 0.003767f
C544 Xp1/a_4_9# ib1 0.314341f
C545 XO2/a_52_9# t3 0.021839f
C546 clk XIb3/a_143_9# 5.73e-21
C547 gnd XIb3/a_15_9# 0.057385f
C548 XIb2/a_52_9# b2 0.009373f
C549 XL2/y gb3 0.009791f
C550 t3 X3o/a_111_9# 0.008665f
C551 Xs2/a_52_108# vdd 0.224852f
C552 clk X1o/a_15_9# 2.9e-20
C553 g2 XIa3/qb 0.004267f
C554 gb2 ia3 0.98747f
C555 XO0/a_15_108# t2 2.29e-20
C556 XIa0/qb gnd 0.056859f
C557 p0 gb3 0.133169f
C558 Xs0/a_4_9# clk 0.009057f
C559 X4c/a_15_9# n4c 7.41e-21
C560 Xs2/a_31_9# g1 0.002074f
C561 n3a n3b 0.667924f
C562 s0 gnd 0.065103f
C563 XO0/a_15_9# ss0 0.12664f
C564 XIb0/a_63_9# ib0 0.006264f
C565 gb0 XIb3/a_95_9# 1.15e-20
C566 p0 Xp3/a_63_9# 0.003767f
C567 Xs1/a_4_9# g1 0.002074f
C568 XO2/qb g2 0.004267f
C569 s2 gb2 0.004267f
C570 vdd b0 0.283672f
C571 gb1 ia1 0.178997f
C572 X4b/a_95_9# n4b 0.003744f
C573 gb0 gnd 0.05882f
C574 tb0 g0 0.035724f
C575 Xs0/a_31_9# gb0 0.00207f
C576 XO0/a_52_9# gb3 0.022654f
C577 t2 XL3/y 3.99e-19
C578 XLc4/y c4 0.172737f
C579 Xp0/a_31_9# Xp0/a_4_9# 0.175543f
C580 a2 XIa2/qb 0.497799f
C581 gb0 Xgb1/a_15_9# 1.15e-20
C582 X1a/a_15_9# gb3 0.010894f
C583 n4c sc4 0.048311f
C584 XO0/a_15_9# p1 6.79e-19
C585 t2 Xs3/a_31_9# 3.55e-19
C586 XO3/a_52_9# s3 0.014498f
C587 b2 ib2 0.493018f
C588 p0 Xg3/y 0.002215f
C589 Xs1/a_63_9# clk 2.29e-20
C590 vdd XIb3/a_15_9# 0.164234f
C591 Xs1/a_31_9# gnd 0.056859f
C592 tb3 t1 0.003743f
C593 XIb0/a_143_9# ia0 0.006276f
C594 g1 XIb3/a_52_9# 0.002076f
C595 vdd XIa0/qb 0.393558f
C596 XIb1/a_52_9# b1 0.009373f
C597 XIb0/a_95_9# gnd 3.97e-19
C598 b0 clk 0.018126f
C599 X3a/a_95_9# n3a 0.003784f
C600 s0 vdd 0.441246f
C601 g0 gnd 0.06215f
C602 p0 Xp2/a_95_9# 0.006276f
C603 Xs0/a_31_9# g0 0.002608f
C604 XO2/a_15_9# gb3 0.012178f
C605 p3 ic0 0.135421f
C606 Xgb0/a_15_9# ib0 0.006557f
C607 p1 XIa3/a_95_9# 0.006264f
C608 X4a/a_31_9# n4a 1.48e-20
C609 gb0 vdd 0.646883f
C610 n1a g2 0.00798f
C611 X3a/a_111_9# gnd 3.97e-19
C612 p0 XIc/a_52_9# 0.004789f
C613 X2a/a_31_9# g0 3.15e-20
C614 t3 ic0 0.477257f
C615 X4a/a_111_9# gnd 3.97e-19
C616 n4b n4d 0.045588f
C617 clk XIb3/a_15_9# 0.444706f
C618 t3 X3o/a_47_9# 0.008665f
C619 Xs1/a_31_9# Xs1/a_52_108# 0.004045f
C620 gb2 a3 5.53e-19
C621 g1 ia3 0.051266f
C622 a0 ia0 0.517574f
C623 clk XIa0/qb 0.505831f
C624 t0 t2 0.081513f
C625 t0 XIc/a_15_9# 0.00312f
C626 Xs2/a_4_9# g0 0.001503f
C627 Xs1/a_31_9# vdd 0.328787f
C628 s0 clk 0.489506f
C629 XO0/qb s0 0.449954f
C630 p0 Xp3/a_31_9# 0.002559f
C631 s2 g1 0.004523f
C632 XIb0/a_52_9# ib0 0.017672f
C633 X4b/a_31_9# n4b 9.45e-19
C634 t2 n2b 3.71e-19
C635 gb0 clk 0.095501f
C636 X4o/a_143_9# sc4 0.006299f
C637 g2 c3 0.026379f
C638 p2 ia2 0.14647f
C639 g0 vdd 1.103256f
C640 XO0/qb gb0 0.002067f
C641 t1 p2 0.027757f
C642 t1 Xp1/a_4_9# 0.002452f
C643 t2 XIa3/a_52_9# 3.55e-19
C644 p1 ib1 0.069382f
C645 t2 XO3/qb 3.55e-19
C646 gnd XIa3/qb 0.056859f
C647 XO3/a_15_108# ic0 0.006299f
C648 n4c gb3 0.039091f
C649 XO2/a_52_9# t2 3.55e-19
C650 t1 XO3/a_52_9# 0.00206f
C651 Xs1/a_31_9# clk 3.55e-19
C652 X4a/a_143_9# g0 1.15e-20
C653 XO2/qb gnd 0.056859f
C654 tb2 ib2 0.24703f
C655 XIb0/a_95_9# clk 2.29e-20
C656 XIb0/a_15_9# ia0 0.004814f
C657 X3a/a_31_9# n3a 0.002215f
C658 g0 clk 0.152276f
C659 p0 Xp2/a_4_9# 0.00426f
C660 XO0/qb g0 0.002624f
C661 t3 X4c/a_31_9# 0.010904f
C662 XO0/a_15_108# g2 0.006276f
C663 XO0/a_15_9# gb2 0.003713f
C664 p3 c0 0.015636f
C665 gb3 X3o/a_95_9# 0.010894f
C666 p1 XIb2/a_15_9# 0.002615f
C667 X3a/a_111_9# clk 2.29e-20
C668 X3a/a_47_9# gnd 3.97e-19
C669 XO3/a_63_9# t3 0.008665f
C670 t3 c0 0.001231f
C671 X4a/a_111_9# clk 2.29e-20
C672 XL3/y g2 0.003728f
C673 n3b g0 0.124167f
C674 X4a/a_47_9# gnd 3.97e-19
C675 t1 XL0/y 0.001507f
C676 tb3 t3 0.410976f
C677 XO2/a_15_9# ss2 0.12664f
C678 vdd XIa3/qb 0.393609f
C679 t0 ib3 0.110566f
C680 XIa0/a_95_9# ia0 0.006299f
C681 g1 a3 1.37e-20
C682 XIa0/a_63_9# gnd 3.97e-19
C683 p0 gb1 0.004945f
C684 n3a X3b/a_15_9# 0.003784f
C685 Xs3/a_4_9# gb2 3.84e-19
C686 ss3 g0 0.024667f
C687 Xs3/a_31_9# g2 0.004283f
C688 XO2/qb vdd 0.393813f
C689 XO0/a_95_9# gnd 3.97e-19
C690 gb0 ia1 1.025891f
C691 XIb0/a_52_9# b0 0.009373f
C692 XIb0/a_15_108# vdd 3.17e-19
C693 X4o/a_95_9# sc4 0.006299f
C694 gb2 n3c 0.380125f
C695 n1a gnd 0.058564f
C696 XO0/a_52_9# gb1 4.24e-19
C697 t3 X4b/a_95_9# 0.008665f
C698 X3b/a_31_9# gnd 3.97e-19
C699 XIb3/a_52_9# ia3 0.002064f
C700 XIa2/a_52_9# ia2 0.010109f
C701 Xgb0/a_15_9# gb0 3.27e-21
C702 X2b/a_15_9# gb3 0.010894f
C703 t1 XL1/y 0.00189f
C704 clk XIa3/qb 0.505831f
C705 t1 XIa2/a_52_9# 0.002069f
C706 t2 ic0 0.579743f
C707 p0 ib0 0.129007f
C708 Xs3/a_63_9# gnd 3.97e-19
C709 XIc/a_15_9# ic0 0.011783f
C710 p2 p3 0.002486f
C711 X4a/a_95_9# g0 1.15e-20
C712 t1 XIc/a_15_108# 0.005828f
C713 XO2/qb clk 0.505831f
C714 t0 ss1 0.021215f
C715 ss0 t1 0.006508f
C716 g0 ia1 0.056019f
C717 gb1 XIa3/a_15_9# 3.07e-19
C718 c3 gnd 0.116776f
C719 XL2/y n3a 0.027778f
C720 XO3/a_143_9# gb3 0.010894f
C721 gb3 XIc/qb 0.011924f
C722 t3 p2 0.013782f
C723 XO0/a_15_9# g1 0.001511f
C724 t0 g2 0.004827f
C725 Xp3/a_52_108# ic0 0.01044f
C726 p1 ia2 0.00595f
C727 n2b X2o/a_15_9# 0.001282f
C728 gb3 X3o/a_31_9# 0.010894f
C729 t1 Xp3/a_4_9# 9.55e-19
C730 n1a vdd 0.451734f
C731 p0 XIb3/a_143_9# 0.006259f
C732 X3a/a_47_9# clk 2.29e-20
C733 n2b g2 0.00798f
C734 t0 Xp2/a_31_9# 6.24e-19
C735 XO3/a_52_9# t3 0.021839f
C736 t1 p1 0.007098f
C737 t3 XIc/a_95_9# 0.008665f
C738 X4a/a_47_9# clk 2.29e-20
C739 Xs0/a_4_9# p0 0.305564f
C740 XO1/a_15_108# ic0 0.006276f
C741 gnd XIa1/a_143_9# 3.97e-19
C742 t0 b3 3.76e-20
C743 t1 XO1/a_52_9# 0.00206f
C744 t3 n4d 0.161984f
C745 XIa0/a_63_9# clk 2.29e-20
C746 gb2 XIa3/a_15_108# 0.006276f
C747 g2 XIa3/a_52_9# 0.004267f
C748 XIa0/a_15_9# XIa0/qb 0.007763f
C749 XIa0/a_52_9# gnd 0.111381f
C750 XO0/a_95_9# clk 2.29e-20
C751 Xs3/a_4_9# g1 0.002074f
C752 XO3/qb g2 0.004283f
C753 XO0/a_63_9# s0 0.003767f
C754 gb0 a1 8.4e-21
C755 t3 Xp3/a_95_9# 0.008665f
C756 XL0/y p3 0.011555f
C757 XO2/a_15_108# gb2 0.006276f
C758 XO2/a_52_9# g2 0.004267f
C759 n4a n4c 0.040657f
C760 c3 vdd 1.05007f
C761 n1a clk 0.057564f
C762 X4o/a_31_9# sc4 9.88e-21
C763 g1 n3c 0.138344f
C764 Xp2/a_52_108# ia2 0.004036f
C765 Xp1/a_4_9# Xp1/a_52_108# 0.003846f
C766 t3 X4b/a_31_9# 0.008665f
C767 X3b/a_31_9# clk 2.29e-20
C768 XL3/y gnd 0.055126f
C769 p1 XIb2/qb 0.004262f
C770 XL0/y t3 0.008454f
C771 t1 Xp2/a_52_108# 0.013435f
C772 XIa2/a_52_9# a2 0.009373f
C773 XO1/a_63_9# t3 0.008665f
C774 gnd XIa3/a_63_9# 3.97e-19
C775 Xs3/a_63_9# clk 2.29e-20
C776 X4c/a_15_9# gb3 0.010894f
C777 t1 XIb3/qb 0.004267f
C778 t2 c0 3.4e-19
C779 Xs3/a_31_9# gnd 0.056859f
C780 tb3 t2 6.96e-19
C781 t1 s1 0.00428f
C782 gnd XIb2/a_95_9# 3.97e-19
C783 XIc/a_52_9# XIc/qb 0.237231f
C784 XIc/a_15_9# c0 0.12664f
C785 X3b/a_31_9# n3b 0.006766f
C786 X4a/a_31_9# g0 9e-21
C787 t1 c1 0.004133f
C788 XO2/a_63_9# gnd 3.97e-19
C789 g0 a1 3.36e-21
C790 gb0 XIa3/a_143_9# 1.15e-20
C791 XL1/y p3 0.011555f
C792 c3 clk 0.194441f
C793 vdd XIa0/a_52_9# 0.356937f
C794 XO3/a_15_9# gb3 0.012178f
C795 XO0/a_15_108# vdd 3.17e-19
C796 gb1 XIb2/a_52_9# 4.24e-19
C797 g1 ib1 0.003597f
C798 XOc4/a_143_9# gnd 3.97e-19
C799 tb0 t0 0.316235f
C800 p1 a2 0.013615f
C801 ss0 p3 0.005575f
C802 t3 XL1/y 0.008454f
C803 gb3 sc4 0.682289f
C804 t1 n2a 0.063667f
C805 Xp2/a_4_9# ib2 0.315381f
C806 a3 ia3 0.493018f
C807 p0 XIb3/a_15_9# 0.004354f
C808 n3b c3 0.047388f
C809 XL3/y vdd 0.161843f
C810 Xs3/a_63_9# ss3 0.003784f
C811 X3b/a_15_9# g0 2.58e-20
C812 ss0 t3 0.041319f
C813 t1 c2 0.004325f
C814 clk XIa1/a_143_9# 2.29e-20
C815 ss1 ic0 0.006508f
C816 gnd XIa1/a_15_9# 0.057385f
C817 Xp3/a_4_9# p3 0.342688f
C818 X4b/a_79_9# gb3 0.010894f
C819 Xs3/a_31_9# vdd 0.328787f
C820 ss3 c3 0.157987f
C821 g1 XIa3/a_15_108# 2.13e-20
C822 XIa0/a_52_9# clk 0.60326f
C823 XIb1/qb gnd 0.056859f
C824 gb2 ia2 0.183697f
C825 p0 gb0 0.024271f
C826 p1 p3 0.005114f
C827 s3 g1 0.007329f
C828 t0 gnd 0.062045f
C829 t0 Xs0/a_31_9# 6.24e-19
C830 g1 XIb2/a_15_9# 0.001513f
C831 g2 ic0 0.008143f
C832 XO0/a_52_9# s0 0.014474f
C833 gb0 XIa1/a_95_9# 1.15e-20
C834 gb1 ib2 0.033469f
C835 t3 Xp3/a_4_9# 0.010039f
C836 XO1/a_143_9# gb3 0.010894f
C837 XO2/a_15_108# g1 2.29e-20
C838 t1 gb2 0.036875f
C839 XO1/a_52_9# p3 4.28e-19
C840 X4o/a_15_9# n4d 3.27e-21
C841 n2b gnd 0.058469f
C842 XO0/a_52_9# gb0 0.003568f
C843 t3 p1 0.200934f
C844 t2 p2 7.06e-19
C845 p2 XIc/a_15_9# 3.07e-19
C846 XL3/y clk 2.65e-20
C847 gb3 X4o/a_31_9# 0.016178f
C848 XO1/a_52_9# t3 0.021839f
C849 X3c/a_15_9# gb3 0.010894f
C850 clk XIa3/a_63_9# 2.29e-20
C851 t2 XO3/a_52_9# 3.55e-19
C852 gnd XIa3/a_52_9# 0.111381f
C853 XL2/y g0 0.001507f
C854 Xs3/a_31_9# clk 3.55e-19
C855 n4b g1 0.011418f
C856 Xp0/a_52_108# ib0 0.003838f
C857 XO3/qb gnd 0.056859f
C858 tb3 ib3 0.240064f
C859 clk XIb2/a_95_9# 2.29e-20
C860 t0 Xs2/a_4_9# 0.003227f
C861 p0 g0 0.025692f
C862 XO2/a_63_9# clk 2.29e-20
C863 vdd XIa1/a_15_9# 0.164234f
C864 XO2/a_52_9# gnd 0.111381f
C865 t2 n4d 1.92e-19
C866 Xs0/a_52_108# t1 0.013381f
C867 gb2 XIb2/qb 3.84e-19
C868 gb0 XIa3/a_15_9# 0.002641f
C869 vdd XIb1/qb 0.393609f
C870 X3o/a_111_9# gnd 3.97e-19
C871 Xs2/a_4_9# n2b 1.92e-19
C872 t0 vdd 1.761638f
C873 gb0 XIb2/a_63_9# 1.15e-20
C874 gb3 XIc/a_63_9# 0.010894f
C875 gb1 XIc/qb 0.08579f
C876 XOc4/a_15_9# gnd 0.057385f
C877 XO0/a_52_9# g0 0.004124f
C878 s1 p3 0.090543f
C879 Xp1/a_52_108# p1 0.291639f
C880 p3 c1 0.024786f
C881 p1 XIa2/a_95_9# 0.006264f
C882 n2b vdd 0.480832f
C883 p1 XIc/a_143_9# 0.003744f
C884 s1 t3 0.03211f
C885 t2 XL0/y 1.51e-20
C886 Xs3/a_31_9# ss3 0.17961f
C887 XIa1/a_143_9# ia1 0.006264f
C888 Xp3/a_63_9# gb3 0.010894f
C889 t3 c1 0.032539f
C890 Xp0/a_63_9# gnd 3.97e-19
C891 n2a p3 0.026922f
C892 vdd XIa3/a_52_9# 0.356937f
C893 clk XIa1/a_15_9# 0.445174f
C894 p1 Xgb2/a_15_9# 0.006264f
C895 XO2/a_95_9# s2 0.003784f
C896 X4b/a_15_9# gb3 0.010894f
C897 XO3/qb vdd 0.393813f
C898 g0 XIa3/a_15_9# 0.007596f
C899 g1 ia2 0.007355f
C900 vdd XIb2/a_15_108# 3.17e-19
C901 XIb1/qb clk 0.505831f
C902 t0 clk 0.181885f
C903 XO2/a_52_9# vdd 0.356937f
C904 t0 XO0/qb 0.001831f
C905 g2 c0 5.53e-19
C906 gb1 b2 0.005452f
C907 XO1/a_15_9# gb3 0.012178f
C908 t3 n2a 0.032008f
C909 c2 p3 0.032194f
C910 XO2/a_15_9# g0 0.006007f
C911 n4a X4c/a_15_9# 0.003767f
C912 tb3 g2 0.00482f
C913 t1 g1 7.222538f
C914 p2 ib3 0.012364f
C915 n2b clk 3.57e-19
C916 XOc4/a_15_9# vdd 0.164234f
C917 p0 XIa3/qb 0.004267f
C918 gb3 Xg3/y 0.182593f
C919 c2 t3 0.0335f
C920 t0 n3b 0.074373f
C921 t2 XL1/y 1.51e-20
C922 p3 gb2 0.016845f
C923 clk XIa3/a_52_9# 0.60326f
C924 gnd XIa2/qb 0.056859f
C925 t2 XIc/a_15_108# 2.29e-20
C926 n4a sc4 0.320592f
C927 XO3/qb clk 0.505831f
C928 t0 ss3 0.021924f
C929 ss0 t2 3.64e-19
C930 gnd ic0 0.068388f
C931 Xs0/a_4_9# XIc/qb 3.84e-19
C932 t3 gb2 0.00836f
C933 XO2/a_52_9# clk 0.60326f
C934 Xs0/a_31_9# ic0 0.019702f
C935 tb1 gnd 0.058734f
C936 X3o/a_111_9# clk 2.29e-20
C937 g1 XIb2/qb 0.002084f
C938 X3o/a_47_9# gnd 3.97e-19
C939 gb0 XIb2/a_52_9# 0.003588f
C940 gb3 XIc/a_52_9# 0.022654f
C941 XOc4/a_15_9# clk 0.445968f
C942 n4a X4b/a_79_9# 0.003767f
C943 t2 Xp3/a_4_9# 3.55e-19
C944 X4d/a_15_9# gnd 3.97e-19
C945 Xs0/a_52_108# p3 0.03279f
C946 ss1 p2 0.022276f
C947 XIa3/a_15_108# ia3 0.00775f
C948 t2 p1 0.003972f
C949 XIa3/a_15_9# XIa3/qb 0.007763f
C950 p1 XIc/a_15_9# 0.001561f
C951 tb2 Xp2/a_4_9# 1.92e-19
C952 XO3/qb ss3 0.507232f
C953 Xp0/a_63_9# clk 2.29e-20
C954 Xp3/a_31_9# gb3 0.010984f
C955 n4c g0 3.84e-19
C956 p2 g2 0.007061f
C957 Xs2/a_4_9# ic0 0.002064f
C958 XIa1/a_15_9# ia1 0.011781f
C959 Xp0/a_31_9# gnd 0.056859f
C960 Xp0/a_4_9# ia0 0.163292f
C961 XO1/a_95_9# s1 0.003784f
C962 XO1/a_52_9# t2 3.55e-19
C963 t1 Xs2/a_31_9# 0.00206f
C964 XIb1/qb ia1 0.004454f
C965 t1 Xs1/a_4_9# 0.00206f
C966 Xs1/a_52_108# ic0 0.013381f
C967 vdd XIa2/qb 0.393609f
C968 Xp3/a_4_9# Xp3/a_52_108# 0.003846f
C969 XO2/a_15_9# XO2/qb 0.007763f
C970 t0 ia1 0.015661f
C971 Xs3/a_52_108# c3 0.004036f
C972 Xnr0/a_15_108# vdd 3.17e-19
C973 g1 a2 5.71e-19
C974 XIa0/a_52_9# XIa0/a_15_9# 0.416503f
C975 XIb1/a_63_9# gnd 3.97e-19
C976 vdd ic0 2.501211f
C977 ss2 gb3 0.066398f
C978 XO3/a_52_9# g2 0.004283f
C979 Xp2/a_31_9# p2 0.17819f
C980 tb1 vdd 0.478818f
C981 g0 XIb2/a_52_9# 0.004124f
C982 X4o/a_111_9# gnd 3.97e-19
C983 gb0 ib2 0.00378f
C984 gb0 XIb1/a_143_9# 1.15e-20
C985 p2 b3 9.23e-21
C986 gb3 X2o/a_31_9# 0.010894f
C987 g2 n4d 0.143722f
C988 tb2 gb1 0.080582f
C989 t2 Xp2/a_52_108# 5.35e-20
C990 Xs2/a_63_9# t3 0.008665f
C991 XOc4/a_143_9# c4 4.58e-20
C992 X4c/a_31_9# gnd 3.97e-19
C993 Xs1/a_95_9# t3 0.008665f
C994 p3 g1 3.636283f
C995 Xp1/a_95_9# gnd 3.97e-19
C996 X1a/a_15_9# n1a 0.004762f
C997 t2 XIb3/qb 3.55e-19
C998 s1 t2 3.55e-19
C999 clk XIa2/qb 0.505831f
C1000 t1 XIb3/a_52_9# 0.00206f
C1001 t2 c1 7.13e-19
C1002 Xp0/a_31_9# vdd 0.328787f
C1003 XO3/a_63_9# gnd 3.97e-19
C1004 gnd c0 0.001733f
C1005 clk ic0 0.025562f
C1006 tb1 clk 7.03e-19
C1007 Xp1/a_31_9# gb1 0.028631f
C1008 XL0/y g2 0.003713f
C1009 XO0/qb ic0 0.004267f
C1010 n4a gb3 0.163001f
C1011 t3 g1 0.016421f
C1012 tb3 gnd 0.058734f
C1013 gb1 XIa2/a_15_9# 3.07e-19
C1014 g0 ib2 0.005937f
C1015 X3o/a_47_9# clk 2.29e-20
C1016 p1 Xp2/a_63_9# 0.006264f
C1017 XO1/qb gb3 0.011924f
C1018 gb0 XIc/qb 0.002067f
C1019 Xs0/a_95_9# gb3 0.010894f
C1020 n4a X4b/a_15_9# 0.003784f
C1021 Xnr1/a_15_108# g1 4.58e-20
C1022 t2 n2a 3.79e-19
C1023 Xp3/a_4_9# ib3 0.310387f
C1024 X4d/a_15_9# clk 2.29e-20
C1025 n3b ic0 0.00288f
C1026 p1 ib3 0.045683f
C1027 p0 XIa1/a_143_9# 0.006276f
C1028 gb1 gb3 0.012791f
C1029 t2 c2 7.21e-19
C1030 X4b/a_95_9# gnd 3.97e-19
C1031 Xs3/a_31_9# Xs3/a_52_108# 0.004045f
C1032 Xp0/a_31_9# clk 3.55e-19
C1033 t1 ia3 1.028467f
C1034 ss3 ic0 0.006533f
C1035 XIa1/a_52_9# XIa1/qb 0.237231f
C1036 XIa1/a_15_9# a1 0.12664f
C1037 XO1/a_15_9# XO1/qb 0.007763f
C1038 Xp1/a_52_108# g1 0.006283f
C1039 XL1/y g2 0.003713f
C1040 t1 s2 0.00428f
C1041 gnd XIb2/a_143_9# 3.97e-19
C1042 t0 a1 3.76e-20
C1043 p1 Xgb3/a_15_9# 0.003575f
C1044 n3a X3c/a_15_9# 0.003767f
C1045 Xs3/a_4_9# n3c 0.0087f
C1046 XIb1/a_63_9# clk 2.29e-20
C1047 t2 gb2 0.049394f
C1048 XO3/a_15_108# g1 2.29e-20
C1049 vdd c0 0.28357f
C1050 XIb1/a_52_9# gnd 0.111381f
C1051 tb3 vdd 0.478804f
C1052 g0 XIc/qb 0.002624f
C1053 XO1/a_15_9# gb1 3.07e-19
C1054 t3 X2a/a_15_9# 0.010904f
C1055 Xs2/a_31_9# p3 0.001624f
C1056 X4o/a_111_9# clk 2.29e-20
C1057 g2 XIc/a_15_108# 0.006276f
C1058 gb2 XIc/a_15_9# 0.003713f
C1059 ss0 g2 0.006508f
C1060 X4o/a_47_9# gnd 3.97e-19
C1061 gb0 b2 5.65e-19
C1062 Xs1/a_4_9# p3 0.001621f
C1063 gb0 XIb1/a_15_9# 0.002641f
C1064 p0 XIa3/a_63_9# 0.006276f
C1065 gb1 Xg3/y 0.001509f
C1066 Xs0/a_31_9# p2 0.001145f
C1067 Xs2/a_31_9# t3 0.009657f
C1068 X4c/a_31_9# clk 2.29e-20
C1069 XOc4/a_15_9# c4 0.034967f
C1070 p2 gnd 0.113718f
C1071 ss1 p1 0.12923f
C1072 Xp1/a_95_9# clk 2.29e-20
C1073 p0 XIb2/a_95_9# 0.006276f
C1074 Xs1/a_4_9# t3 0.009655f
C1075 Xp3/a_52_108# gb2 0.013435f
C1076 Xp3/a_4_9# g2 0.004267f
C1077 XIb3/qb ib3 0.455149f
C1078 Xp1/a_4_9# gnd 0.056255f
C1079 n3a gb3 0.092765f
C1080 XO3/a_63_9# clk 2.29e-20
C1081 p1 g2 0.002615f
C1082 gnd XIa2/a_63_9# 3.97e-19
C1083 XO3/a_52_9# gnd 0.111381f
C1084 ss1 XO1/a_52_9# 0.009373f
C1085 tb1 ia1 0.185076f
C1086 Xs0/a_52_108# t2 5.35e-20
C1087 Xp1/a_63_9# gb0 1.15e-20
C1088 tb3 clk 2.32e-19
C1089 gnd XIc/a_95_9# 3.97e-19
C1090 clk c0 0.018464f
C1091 Xs0/a_63_9# ss0 0.003767f
C1092 XO1/a_15_108# gb2 0.006276f
C1093 XO1/a_52_9# g2 0.004267f
C1094 gb0 XIa2/a_143_9# 1.15e-20
C1095 g0 b2 0.001115f
C1096 p1 Xp2/a_31_9# 0.002062f
C1097 vdd XIb1/a_52_9# 0.356937f
C1098 n4d gnd 0.057385f
C1099 g0 XIb1/a_15_9# 0.007596f
C1100 gb1 XIc/a_52_9# 4.24e-19
C1101 Xs0/a_4_9# gb3 0.010984f
C1102 gb3 X1o/a_15_9# 0.010894f
C1103 Xnr2/a_15_108# gb2 0.006276f
C1104 Xs2/a_4_9# p2 0.314348f
C1105 p1 b3 8.4e-21
C1106 t3 X4a/a_127_9# 0.010863f
C1107 Xp3/a_95_9# gnd 3.97e-19
C1108 p0 XIa1/a_15_9# 0.004814f
C1109 X4b/a_95_9# clk 2.29e-20
C1110 X4b/a_31_9# gnd 3.97e-19
C1111 p2 vdd 0.769233f
C1112 Xs0/a_63_9# p1 0.003744f
C1113 t0 XL2/y 0.001796f
C1114 p0 XIb1/qb 0.004267f
C1115 Xp3/a_31_9# gb1 0.028627f
C1116 Xp2/a_52_108# g2 0.013381f
C1117 Xp1/a_4_9# vdd 0.354395f
C1118 XL0/y gnd 0.055126f
C1119 t0 p0 0.067473f
C1120 ss1 s1 0.499334f
C1121 XO1/a_63_9# gnd 3.97e-19
C1122 ss1 c1 0.157151f
C1123 XIb1/a_63_9# ia1 0.006264f
C1124 clk XIb2/a_143_9# 2.29e-20
C1125 XO3/a_52_9# vdd 0.356937f
C1126 XO3/a_15_9# g0 0.006007f
C1127 g1 XIa2/a_15_108# 2.29e-20
C1128 g2 XIb3/qb 0.004267f
C1129 gb2 ib3 0.00593f
C1130 s1 g2 0.004267f
C1131 XIb1/a_52_9# clk 0.60326f
C1132 t2 g1 0.593084f
C1133 Xp2/a_31_9# Xp2/a_52_108# 0.004045f
C1134 t0 XO0/a_52_9# 0.043412f
C1135 Xs1/a_63_9# gb3 0.010894f
C1136 X3o/a_95_9# c3 0.003784f
C1137 X4o/a_47_9# clk 2.29e-20
C1138 g1 XIc/a_15_9# 0.001511f
C1139 g2 c1 0.008533f
C1140 n4d vdd 0.797353f
C1141 p3 ia3 0.156196f
C1142 s2 p3 0.090543f
C1143 tb2 gb0 0.002641f
C1144 p0 XIa3/a_52_9# 0.00798f
C1145 p2 clk 0.440513f
C1146 t3 ia3 0.009058f
C1147 XOc4/a_52_9# XOc4/qb 0.237231f
C1148 XO0/qb p2 0.002199f
C1149 Xp1/a_4_9# clk 3.57e-19
C1150 Xp3/a_52_108# g1 0.00531f
C1151 n2a g2 0.010221f
C1152 XL1/y gnd 0.055126f
C1153 s2 t3 0.03211f
C1154 b3 XIb3/qb 0.497799f
C1155 clk XIa2/a_63_9# 2.29e-20
C1156 Xp2/a_4_9# gb1 0.002566f
C1157 t0 XIa3/a_15_9# 0.00312f
C1158 c2 X2o/a_15_9# 3.21e-20
C1159 gnd XIa2/a_52_9# 0.111381f
C1160 XL0/y vdd 0.161843f
C1161 XO3/a_52_9# clk 0.60326f
C1162 clk XIc/a_95_9# 2.29e-20
C1163 Xp1/a_31_9# gb0 0.002077f
C1164 c2 g2 0.010775f
C1165 ss0 gnd 0.11938f
C1166 t0 XO2/a_15_9# 0.00305f
C1167 XO0/a_15_9# t1 0.003713f
C1168 Xs0/a_31_9# ss0 0.179604f
C1169 gb0 XIa2/a_15_9# 0.002641f
C1170 n4d clk 6.99e-19
C1171 ss1 gb2 0.006508f
C1172 XO1/a_15_108# g1 2.29e-20
C1173 XO1/qb gb1 0.081235f
C1174 tb2 g0 0.0056f
C1175 s0 gb3 0.071988f
C1176 t3 X3a/a_79_9# 0.008665f
C1177 Xnr2/a_15_108# g1 2.13e-20
C1178 Xp3/a_95_9# clk 2.29e-20
C1179 gb2 g2 5.149868f
C1180 Xp3/a_4_9# gnd 0.056255f
C1181 Xp0/a_63_9# p0 0.006299f
C1182 p1 XIb3/a_95_9# 0.006264f
C1183 t3 X4a/a_63_9# 0.010863f
C1184 gb0 gb3 0.02335f
C1185 X4b/a_31_9# clk 2.29e-20
C1186 XIa3/a_52_9# XIa3/a_15_9# 0.416503f
C1187 p1 gnd 0.212248f
C1188 Xs0/a_31_9# p1 0.00123f
C1189 t2 Xs2/a_31_9# 3.55e-19
C1190 XO3/a_52_9# ss3 0.009373f
C1191 XL0/y clk 2.65e-20
C1192 Xp2/a_31_9# gb2 0.004271f
C1193 Xs3/a_52_108# ic0 0.013435f
C1194 XL1/y vdd 0.161843f
C1195 XO0/a_143_9# t3 0.008665f
C1196 Xs1/a_4_9# t2 3.55e-19
C1197 t1 Xs3/a_4_9# 0.00206f
C1198 XIb1/a_52_9# ia1 0.007972f
C1199 Xp1/a_31_9# g0 0.002608f
C1200 XO1/a_63_9# clk 2.29e-20
C1201 vdd XIa2/a_52_9# 0.356937f
C1202 XO1/a_52_9# gnd 0.111381f
C1203 XO2/a_52_9# XO2/a_15_9# 0.416503f
C1204 g0 XIa2/a_15_9# 0.007596f
C1205 gb2 b3 5.53e-19
C1206 g1 ib3 0.009028f
C1207 vdd XIc/a_15_108# 3.17e-19
C1208 b1 ib1 0.502463f
C1209 t1 n3c 0.003231f
C1210 ss0 vdd 0.554223f
C1211 Xs1/a_31_9# gb3 0.010984f
C1212 X3o/a_31_9# c3 0.002215f
C1213 Xs0/a_52_108# g2 0.013381f
C1214 p0 XIa2/qb 0.004267f
C1215 gb0 Xg3/y 0.001507f
C1216 gb3 g0 0.02902f
C1217 XL2/y ic0 0.001895f
C1218 Xp3/a_4_9# vdd 0.354395f
C1219 Xp1/a_4_9# ia1 0.160172f
C1220 Xs3/a_95_9# t3 0.008665f
C1221 Xs2/a_52_108# ss2 0.291639f
C1222 Xs1/a_52_108# p1 0.003838f
C1223 XIb3/a_63_9# ib3 0.006551f
C1224 XL1/y clk 2.65e-20
C1225 p0 ic0 0.392489f
C1226 tb1 p0 0.007049f
C1227 t2 XIb3/a_52_9# 3.55e-19
C1228 p1 vdd 0.641558f
C1229 clk XIa2/a_52_9# 0.60326f
C1230 gnd XIb3/qb 0.056859f
C1231 Xp2/a_95_9# gb0 1.15e-20
C1232 Xs1/a_95_9# ss1 0.003784f
C1233 X3a/a_111_9# gb3 0.010894f
C1234 s1 gnd 0.065137f
C1235 gnd c1 0.060297f
C1236 t0 XIb2/a_52_9# 0.043412f
C1237 X4a/a_111_9# gb3 0.010894f
C1238 t1 ib1 0.00263f
C1239 XO0/a_52_9# ic0 0.002064f
C1240 XO1/a_52_9# vdd 0.356937f
C1241 ss0 clk 0.383842f
C1242 XO0/qb ss0 0.507232f
C1243 XO1/a_15_9# g0 0.006007f
C1244 ss1 g1 0.002093f
C1245 gb0 XIc/a_52_9# 0.003568f
C1246 Xs0/a_4_9# gb1 0.001424f
C1247 t3 X3a/a_15_9# 0.008665f
C1248 g0 Xg3/y 0.0015f
C1249 Xp3/a_4_9# clk 3.45e-19
C1250 g1 g2 0.013174f
C1251 n2a gnd 0.06082f
C1252 XO0/a_15_9# p3 3.11e-19
C1253 t3 X4a/a_15_9# 0.010872f
C1254 Xp0/a_31_9# p0 0.181315f
C1255 p1 clk 0.070982f
C1256 t2 ia3 0.00138f
C1257 Xp2/a_52_108# vdd 0.224852f
C1258 XIb2/a_15_9# ia2 3.07e-19
C1259 XO0/qb p1 0.002546f
C1260 p0 XIb1/a_63_9# 0.006276f
C1261 Xp3/a_31_9# gb0 0.00207f
C1262 Xp2/a_31_9# g1 0.002081f
C1263 t1 XIa3/a_15_108# 0.005828f
C1264 c2 gnd 0.060393f
C1265 XO0/a_15_9# t3 0.010856f
C1266 Xs1/a_52_108# s1 0.01044f
C1267 s2 t2 3.55e-19
C1268 t1 s3 0.00428f
C1269 X2a/a_31_9# n2a 0.008045f
C1270 t1 XIb2/a_15_9# 0.003713f
C1271 XO2/a_15_9# ic0 0.003713f
C1272 vdd XIb3/qb 0.393609f
C1273 XO1/a_52_9# clk 0.60326f
C1274 Xs1/a_52_108# c1 0.004036f
C1275 t0 ib2 0.107518f
C1276 t1 XO2/a_15_108# 0.006276f
C1277 s1 vdd 0.441246f
C1278 g1 b3 5.71e-19
C1279 vdd c1 0.604388f
C1280 g0 XIc/a_52_9# 0.004124f
C1281 gb2 gnd 0.060325f
C1282 Xp3/a_52_108# ia3 0.004036f
C1283 Xs2/a_4_9# n2a 1.92e-19
C1284 XO2/qb gb3 0.011924f
C1285 X3o/a_15_9# n3c 3.27e-21
C1286 Xs0/a_31_9# gb2 0.004263f
C1287 Xs3/a_4_9# p3 0.314497f
C1288 p0 Xp1/a_95_9# 0.006276f
C1289 p3 n3c 0.019409f
C1290 n2a vdd 0.464716f
C1291 Xs3/a_4_9# t3 0.009655f
C1292 t1 n4b 0.065993f
C1293 Xs2/a_4_9# c2 0.16017f
C1294 p0 c0 3.32e-19
C1295 Xp3/a_31_9# g0 0.002608f
C1296 XIb3/a_52_9# ib3 0.023994f
C1297 tb3 p0 0.003947f
C1298 X2b/a_15_9# n2b 0.002645f
C1299 XO2/a_95_9# t3 0.008665f
C1300 XIb2/a_15_108# ib2 0.007771f
C1301 clk XIb3/qb 0.505593f
C1302 XIb2/a_15_9# XIb2/qb 0.007763f
C1303 Xp2/a_4_9# gb0 0.002074f
C1304 X3a/a_47_9# gb3 0.010894f
C1305 t3 n3c 0.015031f
C1306 c2 vdd 0.611339f
C1307 s1 clk 0.48951f
C1308 Xs1/a_4_9# ss1 0.352969f
C1309 clk c1 0.0579f
C1310 t0 XIc/qb 0.001831f
C1311 ss2 g0 0.024665f
C1312 X4a/a_47_9# gb3 0.010894f
C1313 Xs2/a_31_9# g2 0.004267f
C1314 Xs2/a_4_9# gb2 0.004263f
C1315 Xs0/a_31_9# Xs0/a_52_108# 0.004045f
C1316 gb1 XIb3/a_15_9# 3.07e-19
C1317 Xs1/a_4_9# g2 0.004267f
C1318 Xs1/a_52_108# gb2 0.013381f
C1319 b0 ib0 0.516298f
C1320 g0 X2o/a_31_9# 3.15e-20
C1321 gb2 vdd 1.462307f
C1322 XO0/a_95_9# gb3 0.010894f
C1323 s0 gb1 0.01152f
C1324 n2a clk 0.151659f
C1325 p1 ia1 0.157154f
C1326 ib3 ia3 0.756429f
C1327 p0 XIb2/a_143_9# 0.006276f
C1328 gb0 gb1 0.001537f
C1329 n1a gb3 0.035475f
C1330 t2 a3 3.4e-19
C1331 XO3/a_95_9# s3 0.003784f
C1332 p0 XIb1/a_52_9# 0.00798f
C1333 Xp2/a_4_9# g0 0.002607f
C1334 c2 clk 0.070815f
C1335 X3b/a_31_9# gb3 0.010894f
C1336 t1 ia2 0.004301f
C1337 Xs2/a_63_9# gnd 3.97e-19
C1338 n4a g0 0.014896f
C1339 n4c X4d/a_15_9# 1.15e-20
C1340 Xs1/a_95_9# gnd 3.97e-19
C1341 t0 b2 0.001518f
C1342 XIb0/qb ia0 0.004459f
C1343 gb2 XIb3/a_15_108# 0.006276f
C1344 g2 XIb3/a_52_9# 0.004267f
C1345 XIb1/a_15_9# XIb1/qb 0.007763f
C1346 t0 XIb1/a_15_9# 0.00312f
C1347 XO1/qb g0 0.002633f
C1348 Xs3/a_63_9# gb3 0.010894f
C1349 Xs0/a_52_108# vdd 0.224852f
C1350 tb0 ia0 0.189645f
C1351 gb2 clk 0.008059f
C1352 g1 gnd 0.058592f
C1353 p0 p2 0.007783f
C1354 Xs1/a_31_9# gb1 0.028627f
C1355 Xs0/a_31_9# g1 0.002074f
C1356 XO0/qb gb2 0.004267f
C1357 p0 Xp1/a_4_9# 0.004262f
C1358 gb3 c3 0.066268f
C1359 X4a/a_111_9# n4a 0.003784f
C1360 gb0 ib0 0.456057f
C1361 p0 XIa2/a_63_9# 0.006276f
C1362 gb1 g0 0.004437f
C1363 XO0/a_52_9# p2 4.24e-19
C1364 s3 t3 0.03211f
C1365 XIb2/qb ia2 0.002485f
C1366 p0 XIc/a_95_9# 0.003767f
C1367 XIb3/a_52_9# b3 0.009373f
C1368 n3b gb2 0.034529f
C1369 Xp1/a_52_108# ib1 0.003838f
C1370 XO2/qb ss2 0.507232f
C1371 gnd XIb3/a_63_9# 3.97e-19
C1372 t1 XIb2/qb 0.004267f
C1373 t0 XO3/a_15_9# 0.00305f
C1374 g2 ia3 0.005927f
C1375 XO0/a_15_9# t2 1.51e-20
C1376 ia0 gnd 0.112065f
C1377 X4c/a_31_9# n4c 0.00744f
C1378 Xs2/a_4_9# g1 0.002074f
C1379 XIb0/a_95_9# ib0 0.006264f
C1380 gb0 XIb3/a_143_9# 1.15e-20
C1381 p0 Xp3/a_95_9# 0.003767f
C1382 Xs1/a_52_108# g1 0.00531f
C1383 s2 g2 0.004267f
C1384 X4b/a_111_9# n4b 0.003744f
C1385 g0 ib0 0.025302f
C1386 p2 XIa3/a_15_9# 3.07e-19
C1387 g1 vdd 1.353102f
C1388 Xs0/a_4_9# gb0 0.002056f
C1389 t3 n4b 0.394661f
C1390 X2a/a_15_9# gnd 3.97e-19
C1391 Xp0/a_31_9# Xp0/a_52_108# 0.004045f
C1392 b3 ia3 0.001422f
C1393 a2 ia2 0.502463f
C1394 XO0/a_63_9# p1 0.003744f
C1395 t2 Xs3/a_4_9# 3.55e-19
C1396 XO3/a_15_9# XO3/qb 0.007763f
C1397 Xs2/a_63_9# clk 2.29e-20
C1398 n3a g0 0.031198f
C1399 XL3/y gb3 0.009791f
C1400 t1 a2 5.55e-19
C1401 Xs2/a_31_9# gnd 0.056859f
C1402 XIc/qb ic0 0.442611f
C1403 Xs1/a_95_9# clk 2.29e-20
C1404 Xs1/a_4_9# gnd 0.056255f
C1405 t2 n3c 0.189462f
C1406 gb1 XIa3/qb 0.08579f
C1407 g1 XIb3/a_15_108# 2.29e-20
C1408 XIb0/a_143_9# gnd 3.97e-19
C1409 vdd ia0 0.914706f
C1410 X3a/a_111_9# n3a 0.003784f
C1411 Xs3/a_31_9# gb3 0.010984f
C1412 tb2 t0 0.012917f
C1413 g1 clk 0.014165f
C1414 Xs0/a_4_9# g0 0.002601f
C1415 XO2/a_63_9# gb3 0.010894f
C1416 XO0/qb g1 0.002082f
C1417 gb0 b0 3.84e-19
C1418 p1 XIa3/a_143_9# 0.006264f
C1419 X4a/a_47_9# n4a 0.008227f
C1420 t1 p3 0.048919f
C1421 XOc4/a_15_9# sc4 0.12664f
C1422 p0 XIa2/a_52_9# 0.00798f
C1423 Xs2/a_31_9# Xs2/a_4_9# 0.175543f
C1424 n3b g1 0.016329f
C1425 X4a/a_127_9# gnd 3.97e-19
C1426 t0 Xp1/a_31_9# 6.24e-19
C1427 t1 t3 0.076357f
C1428 ss0 p0 0.159918f
C1429 clk XIb3/a_63_9# 5.73e-21
C1430 gnd XIb3/a_52_9# 0.111381f
C1431 t0 XIa2/a_15_9# 0.00312f
C1432 t3 X3o/a_79_9# 0.008665f
C1433 Xs2/a_31_9# vdd 0.328787f
C1434 Xs1/a_4_9# Xs1/a_52_108# 0.003846f
C1435 g2 a3 5.53e-19
C1436 a0 gnd 0.001733f
C1437 clk ia0 1.163391f
C1438 ss3 g1 0.002095f
C1439 Xs1/a_4_9# vdd 0.354374f
C1440 XO0/a_52_9# ss0 0.009373f
C1441 gb0 XIb3/a_15_9# 0.002632f
C1442 p0 Xp3/a_4_9# 0.002013f
C1443 XIb0/a_15_9# XIb0/qb 0.007763f
C1444 X4b/a_47_9# n4b 0.003744f
C1445 p0 p1 3.021604f
C1446 s0 gb0 0.022154f
C1447 t0 gb3 0.018897f
C1448 Xp1/a_52_108# ia2 0.01044f
C1449 X2a/a_15_9# clk 4.01e-20
C1450 b3 a3 0.01305f
C1451 n1a gb1 0.01231f
C1452 n2b gb3 0.013171f
C1453 t1 Xp1/a_52_108# 0.013435f
C1454 t2 XIa3/a_15_108# 2.29e-20
C1455 n4c n4d 0.654016f
C1456 XO0/a_52_9# p1 0.004761f
C1457 t2 s3 3.55e-19
C1458 gnd ia3 0.060851f
C1459 Xs2/a_31_9# clk 3.55e-19
C1460 n4b X4o/a_15_9# 0.001274f
C1461 XO3/a_15_9# ic0 0.003728f
C1462 XO2/a_15_108# t2 2.29e-20
C1463 t1 XO3/a_15_108# 0.006276f
C1464 c0 XIc/qb 0.497799f
C1465 Xs1/a_4_9# clk 3.64e-19
C1466 vdd XIb3/a_52_9# 0.356937f
C1467 s2 gnd 0.065137f
C1468 p1 X1a/a_15_9# 0.002411f
C1469 t0 XO1/a_15_9# 0.00305f
C1470 XIb0/a_63_9# ia0 0.006276f
C1471 XIb0/a_143_9# clk 2.29e-20
C1472 g0 XIb3/a_15_9# 0.007592f
C1473 g1 ia1 0.003839f
C1474 vdd a0 0.283621f
C1475 XIb0/a_15_9# gnd 0.057385f
C1476 X3a/a_47_9# n3a 0.003794f
C1477 XO3/qb gb3 0.011924f
C1478 t0 Xg3/y 0.001504f
C1479 s0 g0 0.024256f
C1480 XO2/a_52_9# gb3 0.022654f
C1481 XO0/a_15_9# g2 0.003713f
C1482 p1 XIa3/a_15_9# 0.002615f
C1483 gb3 X3o/a_111_9# 0.010894f
C1484 p2 ib2 0.085633f
C1485 t2 n4b 0.06091f
C1486 p1 XIb2/a_63_9# 0.006264f
C1487 p0 XIb3/qb 0.004254f
C1488 gb0 g0 5.394798f
C1489 X3a/a_79_9# gnd 3.97e-19
C1490 XO3/a_95_9# t3 0.008665f
C1491 X4a/a_127_9# clk 2.29e-20
C1492 X4a/a_63_9# gnd 3.97e-19
C1493 clk XIb3/a_52_9# 0.603009f
C1494 gnd XIa1/qb 0.056859f
C1495 vdd ia3 1.045627f
C1496 t3 X3o/a_15_9# 0.008665f
C1497 XIa0/a_143_9# ia0 0.006299f
C1498 XIa0/a_95_9# gnd 3.97e-19
C1499 a0 clk 0.018122f
C1500 t0 XIc/a_52_9# 0.043412f
C1501 n3a X3b/a_31_9# 0.003767f
C1502 Xs3/a_4_9# g2 0.004283f
C1503 s2 vdd 0.441246f
C1504 XO0/a_143_9# gnd 3.97e-19
C1505 Xs1/a_31_9# g0 0.002617f
C1506 t3 p3 0.023071f
C1507 n4a XL3/y 0.042506f
C1508 XIb0/a_15_9# vdd 0.164234f
C1509 Xgb0/a_15_9# ia0 0.006276f
C1510 X4o/a_111_9# sc4 0.006299f
C1511 g2 n3c 0.007433f
C1512 t3 X4b/a_111_9# 0.008665f
C1513 p2 XIc/qb 0.002293f
C1514 t0 Xp3/a_31_9# 6.24e-19
C1515 XIb3/a_15_108# ia3 0.006276f
C1516 XIa2/a_15_9# XIa2/qb 0.007763f
C1517 t2 ia2 0.002189f
C1518 n3a c3 0.333408f
C1519 gnd a3 0.001733f
C1520 clk ia3 0.02208f
C1521 t1 XIa2/a_15_108# 0.006299f
C1522 XL2/y gb2 0.003709f
C1523 Xs3/a_95_9# gnd 3.97e-19
C1524 t0 ss2 0.02192f
C1525 t1 t2 2.006191f
C1526 X4a/a_111_9# g0 1.15e-20
C1527 t1 XIc/a_15_9# 0.003713f
C1528 p0 gb2 0.005373f
C1529 vdd XIa1/qb 0.393609f
C1530 s2 clk 0.48951f
C1531 XIb0/a_52_9# ia0 0.00798f
C1532 gb0 XIa3/qb 0.002078f
C1533 XIb1/a_52_9# XIb1/a_15_9# 0.416503f
C1534 XIb0/a_15_9# clk 0.445169f
C1535 gb3 ic0 0.020294f
C1536 XOc4/qb gnd 0.056859f
C1537 XO0/a_52_9# gb2 0.004263f
C1538 gb3 X3o/a_47_9# 0.010894f
C1539 t1 Xp3/a_52_108# 0.013435f
C1540 p1 XIb2/a_52_9# 0.007972f
C1541 X3a/a_79_9# clk 2.29e-20
C1542 X3a/a_15_9# gnd 3.97e-19
C1543 t0 Xp2/a_4_9# 0.001463f
C1544 t3 XIc/a_143_9# 0.008665f
C1545 X4a/a_63_9# clk 2.29e-20
C1546 X4d/a_15_9# gb3 0.010935f
C1547 X4a/a_15_9# gnd 3.97e-19
C1548 t0 n4a 0.311335f
C1549 XO2/a_52_9# ss2 0.009373f
C1550 Xs0/a_52_108# p0 0.003838f
C1551 XO1/a_15_9# ic0 0.003713f
C1552 vdd a3 0.28357f
C1553 clk XIa1/qb 0.505831f
C1554 t1 XO1/a_15_108# 0.006276f
C1555 XIa0/a_95_9# clk 2.29e-20
C1556 g0 XIa3/qb 0.002624f
C1557 t0 XO1/qb 0.001831f
C1558 gb2 XIa3/a_15_9# 0.003713f
C1559 g2 XIa3/a_15_108# 0.006276f
C1560 XIa0/a_15_9# ia0 0.014408f
C1561 XO0/a_143_9# clk 2.29e-20
C1562 Xs3/a_52_108# g1 0.006283f
C1563 s3 g2 0.004283f
C1564 XO0/a_15_9# gnd 0.057385f
C1565 XO0/a_95_9# s0 0.003767f
C1566 Xnr2/a_15_108# t1 0.005828f
C1567 XO2/qb g0 0.002633f
C1568 XO2/a_15_9# gb2 0.003713f
C1569 XO2/a_15_108# g2 0.006276f
C1570 gb1 XIb1/qb 3.84e-19
C1571 X4o/a_47_9# sc4 0.015114f
C1572 XOc4/qb vdd 0.393711f
C1573 s0 n1a 1.92e-19
C1574 t0 gb1 0.012814f
C1575 t3 X4b/a_47_9# 0.008665f
C1576 p1 ib2 0.005945f
C1577 XO1/a_95_9# t3 0.008665f
C1578 n1a gb0 0.201473f
C1579 n2b gb1 0.166625f
C1580 gnd XIa3/a_95_9# 3.97e-19
C1581 clk a3 0.018471f
C1582 XO3/a_52_9# XO3/a_15_9# 0.416503f
C1583 Xs3/a_95_9# clk 2.29e-20
C1584 X4c/a_31_9# gb3 0.010894f
C1585 t1 ib3 0.005957f
C1586 XL2/y g1 0.001773f
C1587 n4b g2 0.037984f
C1588 Xs3/a_4_9# gnd 0.056255f
C1589 XIc/a_52_9# ic0 0.011748f
C1590 X4a/a_47_9# g0 7.36e-21
C1591 p0 g1 0.004838f
C1592 XO2/a_95_9# gnd 3.97e-19
C1593 gb1 XIa3/a_52_9# 4.24e-19
C1594 vdd XIa0/a_15_108# 3.17e-19
C1595 n3c gnd 0.057385f
C1596 t0 ib0 0.061733f
C1597 XO3/a_63_9# gb3 0.010894f
C1598 XO0/a_15_9# vdd 0.164234f
C1599 gb3 c0 0.001208f
C1600 XOc4/qb clk 0.505476f
C1601 tb3 gb3 0.014559f
C1602 XO0/a_52_9# g1 0.002074f
C1603 t2 p3 0.031276f
C1604 n4d sc4 0.088832f
C1605 p3 XIc/a_15_9# 3.11e-19
C1606 Xp2/a_52_108# ib2 0.003838f
C1607 p0 XIb3/a_63_9# 0.006259f
C1608 p1 XIc/qb 0.002546f
C1609 n1a g0 0.023522f
C1610 X3a/a_15_9# clk 4.01e-20
C1611 Xs3/a_95_9# ss3 0.003784f
C1612 t0 n3a 0.326922f
C1613 t2 t3 1.0726f
C1614 t3 XIc/a_15_9# 0.010856f
C1615 X3b/a_31_9# g0 3.15e-20
C1616 X4a/a_15_9# clk 4.01e-20
C1617 ss2 ic0 0.006508f
C1618 XIa1/qb ia1 0.451656f
C1619 p0 ia0 0.156703f
C1620 gnd XIa1/a_63_9# 3.97e-19
C1621 Xp3/a_52_108# p3 0.324429f
C1622 X4b/a_95_9# gb3 0.010894f
C1623 t1 ss1 0.006508f
C1624 Xs3/a_4_9# vdd 0.354374f
C1625 g2 ia2 0.003617f
C1626 g1 XIa3/a_15_9# 0.001513f
C1627 XIa0/a_52_9# XIa0/qb 0.237231f
C1628 XIa0/a_15_9# a0 0.12664f
C1629 ib1 gnd 0.062059f
C1630 XO0/a_15_9# clk 0.446295f
C1631 t0 Xs0/a_4_9# 0.001316f
C1632 XO0/a_15_9# XO0/qb 0.007763f
C1633 gb0 XIa1/a_143_9# 1.15e-20
C1634 tb3 Xg3/y 0.030128f
C1635 XO2/a_15_9# g1 0.001511f
C1636 t1 g2 0.016336f
C1637 XIb0/a_52_9# XIb0/a_15_9# 0.416503f
C1638 n3c vdd 0.761482f
C1639 g0 c3 0.031059f
C1640 Xp2/a_31_9# ia2 0.017638f
C1641 Xp1/a_31_9# Xp1/a_4_9# 0.175543f
C1642 p1 b2 5.65e-19
C1643 t1 Xp2/a_31_9# 0.002069f
C1644 n4a ic0 0.535373f
C1645 clk XIa3/a_95_9# 2.29e-20
C1646 t2 XO3/a_15_108# 2.29e-20
C1647 n2a X2b/a_15_9# 0.003773f
C1648 p2 gb3 0.013606f
C1649 Xs3/a_4_9# clk 3.64e-19
C1650 t1 b3 5.53e-19
C1651 XO1/qb ic0 0.004267f
C1652 s3 gnd 0.065137f
C1653 gnd XIb2/a_15_9# 0.057385f
C1654 XIc/a_52_9# c0 0.009373f
C1655 XO2/a_95_9# clk 2.29e-20
C1656 gb1 XIa2/qb 0.083475f
C1657 gb0 XIa3/a_63_9# 1.15e-20
C1658 n3c clk 6.99e-19
C1659 n4a X4d/a_15_9# 0.003767f
C1660 gb2 ib2 0.462757f
C1661 vdd ib1 1.039098f
C1662 XO3/a_52_9# gb3 0.022654f
C1663 gb0 XIb2/a_95_9# 1.15e-20
C1664 gb3 XIc/a_95_9# 0.010894f
C1665 gb1 ic0 0.033926f
C1666 XOc4/a_63_9# gnd 3.97e-19
C1667 p3 ib3 0.023416f
C1668 tb1 gb1 0.082899f
C1669 Xp1/a_63_9# p1 0.006264f
C1670 Xs3/a_4_9# n3b 1.92e-19
C1671 p1 XIa2/a_143_9# 0.006264f
C1672 XO1/a_15_9# p2 3.07e-19
C1673 gb3 n4d 0.572593f
C1674 p0 XIb3/a_52_9# 0.007956f
C1675 t3 ib3 0.02105f
C1676 n3b n3c 0.556007f
C1677 n4b gnd 0.121973f
C1678 Xs3/a_4_9# ss3 0.352631f
C1679 p2 Xg3/y 0.001502f
C1680 Xp3/a_95_9# gb3 0.010894f
C1681 XL3/y g0 0.001507f
C1682 a1 XIa1/qb 0.497799f
C1683 n4c g1 0.114077f
C1684 Xp0/a_95_9# gnd 3.97e-19
C1685 clk XIa1/a_63_9# 2.29e-20
C1686 vdd XIa3/a_15_108# 3.17e-19
C1687 gnd XIa1/a_52_9# 0.111381f
C1688 t0 XIb3/a_15_9# 0.00312f
C1689 XO2/a_143_9# s2 0.003784f
C1690 X4b/a_31_9# gb3 0.010894f
C1691 s3 vdd 0.441246f
C1692 vdd XIb2/a_15_9# 0.164234f
C1693 b1 gnd 0.001733f
C1694 ib1 clk 0.113994f
C1695 XL0/y gb3 0.009791f
C1696 Xs3/a_31_9# g0 0.002617f
C1697 XO2/a_15_108# vdd 3.17e-19
C1698 t0 s0 0.026118f
C1699 g1 XIb2/a_52_9# 0.002076f
C1700 gb2 XIc/qb 0.004267f
C1701 gb0 XIa1/a_15_9# 0.002632f
C1702 XO1/a_63_9# gb3 0.010894f
C1703 n4a X4c/a_31_9# 0.003767f
C1704 gb0 XIb1/qb 0.002078f
C1705 ss1 p3 0.005715f
C1706 t0 gb0 0.023304f
C1707 p0 ia3 0.004045f
C1708 p2 XIc/a_52_9# 4.24e-19
C1709 XOc4/qb c4 0.447765f
C1710 n3a ic0 0.06626f
C1711 s2 XL2/y 0.172737f
C1712 p3 g2 0.007065f
C1713 XIa2/a_52_9# XIa2/a_15_9# 0.416503f
C1714 ss1 t3 0.041791f
C1715 n4b vdd 1.209733f
C1716 tb2 p1 0.002634f
C1717 gnd ia2 0.060851f
C1718 t3 X2o/a_15_9# 0.010904f
C1719 t2 XIc/a_15_9# 1.51e-20
C1720 Xp0/a_31_9# ib0 0.259896f
C1721 s3 clk 0.48951f
C1722 tb0 Xp0/a_4_9# 1.92e-19
C1723 clk XIb2/a_15_9# 0.445174f
C1724 p2 Xp3/a_31_9# 0.001145f
C1725 XL1/y gb3 0.009791f
C1726 vdd XIa1/a_52_9# 0.356937f
C1727 t3 g2 0.132551f
C1728 t1 gnd 0.065434f
C1729 Xs0/a_4_9# ic0 0.207487f
C1730 t0 Xs1/a_31_9# 6.24e-19
C1731 Xs0/a_31_9# t1 0.00206f
C1732 g0 XIa1/a_15_9# 0.007592f
C1733 gb2 b2 3.84e-19
C1734 gb0 XIa3/a_52_9# 0.003588f
C1735 g1 ib2 0.050867f
C1736 vdd b1 0.283672f
C1737 X3o/a_79_9# gnd 3.97e-19
C1738 g0 XIb1/qb 0.002624f
C1739 gb1 c0 0.005452f
C1740 XOc4/a_52_9# gnd 0.111381f
C1741 tb3 gb1 0.07942f
C1742 ss0 gb3 0.066204f
C1743 t0 g0 0.056462f
C1744 n4a X4b/a_95_9# 0.003767f
C1745 t2 Xp3/a_52_108# 5.35e-20
C1746 Xp1/a_31_9# p1 0.179107f
C1747 ss2 p2 0.069605f
C1748 p1 XIa2/a_15_9# 0.002615f
C1749 XIa3/a_15_9# ia3 0.011783f
C1750 p0 XIa1/qb 0.004651f
C1751 p1 XIc/a_63_9# 0.003744f
C1752 n4b clk 7.15e-19
C1753 n2b g0 0.11495f
C1754 s3 ss3 0.499334f
C1755 Xp0/a_95_9# clk 2.29e-20
C1756 XIa1/a_63_9# ia1 0.006264f
C1757 Xp3/a_4_9# gb3 0.010743f
C1758 Xs2/a_52_108# ic0 0.013381f
C1759 Xp0/a_4_9# gnd 0.056255f
C1760 Xp0/a_52_108# ia0 0.004036f
C1761 Xs0/a_63_9# t3 0.008665f
C1762 XO1/a_143_9# s1 0.003784f
C1763 XO1/a_15_108# t2 2.29e-20
C1764 t1 Xs2/a_4_9# 0.00206f
C1765 clk XIa1/a_52_9# 0.60326f
C1766 gnd XIb2/qb 0.056859f
C1767 ib1 ia1 0.581494f
C1768 vdd ia2 0.964844f
C1769 p1 gb3 0.050545f
C1770 t1 Xs1/a_52_108# 0.013381f
C1771 XO2/a_15_9# s2 0.028551f
C1772 g0 XIa3/a_52_9# 0.004124f
C1773 XIb1/a_95_9# gnd 3.97e-19
C1774 b1 clk 0.018471f
C1775 Xp0/a_63_9# gb0 3.44e-20
C1776 p1 Xp3/a_63_9# 0.003744f
C1777 XO3/qb g0 0.002633f
C1778 XO3/a_15_108# g2 0.006299f
C1779 Xp2/a_4_9# p2 0.390244f
C1780 t1 vdd 2.928673f
C1781 g1 XIc/qb 0.002082f
C1782 X4o/a_127_9# gnd 3.97e-19
C1783 XO1/a_52_9# gb3 0.022654f
C1784 XO2/a_52_9# g0 0.004139f
C1785 XOc4/a_52_9# vdd 0.356937f
C1786 XO1/qb p2 0.002199f
C1787 p0 a3 5.53e-19
C1788 Xs2/a_95_9# t3 0.008665f
C1789 t2 ib3 0.001378f
C1790 gnd a2 0.001733f
C1791 clk ia2 0.205389f
C1792 t0 XIa3/qb 0.001831f
C1793 p1 Xg3/y 0.001501f
C1794 p2 gb1 3.457577f
C1795 t1 XIb3/a_15_108# 0.006276f
C1796 n4a n4d 0.041535f
C1797 Xp0/a_4_9# vdd 0.354395f
C1798 XO3/a_95_9# gnd 3.97e-19
C1799 XO1/a_52_9# XO1/a_15_9# 0.416503f
C1800 Xp1/a_4_9# gb1 0.003826f
C1801 Xs0/a_4_9# c0 1.92e-19
C1802 s0 ic0 0.00428f
C1803 t1 clk 0.01318f
C1804 vdd XIb2/qb 0.393609f
C1805 t0 XO2/qb 0.001831f
C1806 XO0/qb t1 0.004267f
C1807 gb0 XIa2/qb 0.002078f
C1808 gb3 XIb3/qb 3.84e-19
C1809 X3o/a_79_9# clk 2.29e-20
C1810 g1 b2 1.37e-20
C1811 X3o/a_15_9# gnd 3.97e-19
C1812 p1 Xp2/a_95_9# 0.006264f
C1813 s1 gb3 0.071988f
C1814 gb3 c1 0.036683f
C1815 gb0 ic0 0.016252f
C1816 XOc4/a_52_9# clk 0.602888f
C1817 Xp3/a_52_108# ib3 0.003838f
C1818 tb1 gb0 0.002641f
C1819 n4a X4b/a_31_9# 0.00378f
C1820 tb2 gb2 0.004267f
C1821 p3 gnd 0.113718f
C1822 Xs0/a_31_9# p3 0.001624f
C1823 t1 n3b 0.047587f
C1824 XIa3/a_52_9# XIa3/qb 0.237231f
C1825 XIa3/a_15_9# a3 0.12664f
C1826 p1 XIc/a_52_9# 0.004761f
C1827 X4b/a_111_9# gnd 3.97e-19
C1828 Xs3/a_4_9# Xs3/a_52_108# 0.003846f
C1829 Xp0/a_4_9# clk 3.67e-19
C1830 n2a gb3 0.048473f
C1831 XIa1/a_52_9# ia1 0.017656f
C1832 t3 gnd 0.356034f
C1833 Xs0/a_31_9# t3 0.009657f
C1834 ss1 t2 3.64e-19
C1835 t1 ss3 0.006508f
C1836 XO1/a_15_9# s1 0.028551f
C1837 b1 ia1 7.57e-19
C1838 Xs1/a_31_9# ic0 0.002064f
C1839 vdd a2 0.28357f
C1840 clk XIb2/qb 0.505831f
C1841 Xp3/a_31_9# Xp3/a_4_9# 0.175543f
C1842 Xs3/a_31_9# c3 0.017638f
C1843 XO2/a_52_9# XO2/qb 0.237231f
C1844 XIb1/a_95_9# clk 2.29e-20
C1845 g0 XIa2/qb 0.002624f
C1846 Xp0/a_31_9# gb0 0.002085f
C1847 p1 Xp3/a_31_9# 0.00123f
C1848 XL0/y gb1 0.001513f
C1849 c2 gb3 0.038467f
C1850 XO3/a_15_9# g1 0.001513f
C1851 t2 g2 6.238417f
C1852 X4o/a_127_9# clk 2.29e-20
C1853 g2 XIc/a_15_9# 0.003713f
C1854 g0 ic0 0.015667f
C1855 X4o/a_63_9# gnd 3.97e-19
C1856 XO0/a_52_9# XO0/a_15_9# 0.416503f
C1857 tb1 g0 0.0056f
C1858 t3 X2a/a_31_9# 0.010904f
C1859 Xs2/a_4_9# p3 0.001621f
C1860 Xnr3/a_15_108# gb2 0.006276f
C1861 gb0 XIb1/a_63_9# 1.15e-20
C1862 Xs1/a_52_108# p3 0.03279f
C1863 t2 Xp2/a_31_9# 3.55e-19
C1864 t0 n1a 0.175947f
C1865 p0 XIa3/a_95_9# 0.006276f
C1866 XOc4/a_63_9# c4 4.58e-20
C1867 gb3 gb2 0.010359f
C1868 p3 vdd 0.759189f
C1869 Xs0/a_4_9# p2 0.04693f
C1870 Xs2/a_4_9# t3 0.009655f
C1871 Xp3/a_52_108# g2 0.013381f
C1872 t2 b3 3.4e-19
C1873 gnd XIa2/a_95_9# 3.97e-19
C1874 clk a2 0.018471f
C1875 XO3/a_95_9# clk 2.29e-20
C1876 t1 ia1 0.004413f
C1877 t3 vdd 1.486027f
C1878 gnd XIc/a_143_9# 3.97e-19
C1879 Xp0/a_31_9# g0 0.002608f
C1880 Xp1/a_95_9# gb0 1.15e-20
C1881 XL1/y gb1 0.001513f
C1882 Xs0/a_95_9# ss0 0.003767f
C1883 gb1 XIa2/a_52_9# 4.24e-19
C1884 Xgb3/a_15_9# ib3 0.008329f
C1885 X3o/a_15_9# clk 4.01e-20
C1886 XO1/a_15_108# g2 0.006276f
C1887 XO1/a_15_9# gb2 0.003713f
C1888 vdd XIb1/a_15_108# 3.17e-19
C1889 p1 Xp2/a_4_9# 0.002062f
C1890 t0 c3 0.013612f
C1891 Xnr1/a_15_108# vdd 3.17e-19
C1892 gb0 c0 5.64e-19
C1893 Xgb2/a_15_9# gnd 3.97e-19
C1894 tb3 gb0 0.002074f
C1895 ss0 gb1 0.032081f
C1896 Xnr2/a_15_108# g2 0.006276f
C1897 tb2 g1 0.002085f
C1898 Xs2/a_52_108# p2 0.003838f
C1899 p3 clk 0.003292f
C1900 gb2 Xg3/y 0.003709f
C1901 XO0/qb p3 4.28e-19
C1902 t3 X4a/a_143_9# 0.010863f
C1903 p0 XIa1/a_63_9# 0.006276f
C1904 n3b X3o/a_15_9# 3.15e-19
C1905 X4b/a_111_9# clk 2.29e-20
C1906 X4b/a_47_9# gnd 3.97e-19
C1907 Xs0/a_95_9# p1 0.003744f
C1908 s3 Xs3/a_52_108# 0.01044f
C1909 p0 ib1 0.005927f
C1910 Xp3/a_4_9# gb1 0.001498f
C1911 t3 clk 0.067705f
C1912 XIa1/a_52_9# a1 0.009373f
C1913 Xp1/a_52_108# vdd 0.224852f
C1914 XO0/qb t3 0.01152f
C1915 XO1/a_52_9# XO1/qb 0.237231f
C1916 b1 a1 0.01305f
C1917 XIb1/a_95_9# ia1 0.006264f
C1918 n3b p3 0.039754f
C1919 Xp1/a_31_9# g1 0.002081f
C1920 XO2/qb ic0 0.004267f
C1921 XO1/a_95_9# gnd 3.97e-19
C1922 p1 gb1 0.017593f
C1923 XO3/a_15_108# vdd 3.17e-19
C1924 g1 XIa2/a_15_9# 0.001513f
C1925 g2 ib3 0.005927f
C1926 Xs2/a_63_9# gb3 0.010894f
C1927 Xp2/a_4_9# Xp2/a_52_108# 0.003846f
C1928 g0 c0 0.001115f
C1929 X4o/a_63_9# clk 2.29e-20
C1930 gb2 XIc/a_52_9# 0.004263f
C1931 X4o/a_15_9# gnd 3.97e-19
C1932 gb0 XIb2/a_143_9# 1.15e-20
C1933 tb3 g0 0.004353f
C1934 Xs1/a_95_9# gb3 0.010894f
C1935 XO1/a_52_9# gb1 4.24e-19
C1936 X3o/a_111_9# c3 0.003784f
C1937 t3 n3b 0.051258f
C1938 Xnr3/a_15_108# g1 2.29e-20
C1939 ss3 p3 0.120467f
C1940 gb0 XIb1/a_52_9# 0.003588f
C1941 p2 XIb3/a_15_9# 3.07e-19
C1942 gb3 g1 0.005898f
C1943 XOc4/a_52_9# c4 0.010088f
C1944 s0 p2 0.010814f
C1945 ss3 t3 0.042129f
C1946 t0 XL3/y 0.001796f
C1947 c2 ss2 0.157608f
C1948 p0 XIb2/a_15_9# 0.004814f
C1949 Xp3/a_31_9# gb2 0.004271f
C1950 b3 ib3 0.518907f
C1951 clk XIa2/a_95_9# 2.29e-20
C1952 XO1/qb s1 0.449967f
C1953 p2 gb0 0.003934f
C1954 c2 X2o/a_31_9# 0.008045f
C1955 t2 gnd 0.065434f
C1956 clk XIc/a_143_9# 2.29e-20
C1957 t0 Xs3/a_31_9# 6.24e-19
C1958 Xs0/a_31_9# t2 3.55e-19
C1959 gnd XIc/a_15_9# 0.057385f
C1960 Xp1/a_4_9# gb0 9.67e-19
C1961 ss2 gb2 0.006508f
C1962 Xs0/a_4_9# ss0 0.352967f
C1963 gb0 XIa2/a_63_9# 1.15e-20
C1964 gb1 XIb3/qb 0.0834f
C1965 ss1 g2 0.006508f
C1966 XO1/a_15_9# g1 0.001511f
C1967 s1 gb1 0.01152f
C1968 g0 XIb1/a_52_9# 0.004124f
C1969 Xgb2/a_15_9# clk 2.29e-20
C1970 gb1 c1 0.012824f
C1971 n1a ic0 0.139957f
C1972 t3 X3a/a_95_9# 0.008665f
C1973 g1 Xg3/y 0.002107f
C1974 Xp0/a_95_9# p0 0.006299f
C1975 p1 XIb3/a_143_9# 0.006264f
C1976 Xs1/a_31_9# p2 0.001145f
C1977 t3 X4a/a_95_9# 0.010863f
C1978 p0 XIa1/a_52_9# 0.00798f
C1979 p1 X1o/a_15_9# 0.002411f
C1980 X4b/a_47_9# clk 2.29e-20
C1981 Xs0/a_4_9# p1 0.001223f
C1982 t2 Xs2/a_4_9# 3.55e-19
C1983 p0 b1 5.53e-19
C1984 X2a/a_15_9# gb3 0.010894f
C1985 p2 g0 0.006059f
C1986 Xp2/a_31_9# g2 0.004267f
C1987 Xp2/a_4_9# gb2 0.004264f
C1988 n2a gb1 0.021891f
C1989 Xs1/a_52_108# t2 5.35e-20
C1990 t1 Xs3/a_52_108# 0.013381f
C1991 s0 XL0/y 0.172737f
C1992 Xp1/a_4_9# g0 0.0015f
C1993 XO1/a_95_9# clk 2.29e-20
C1994 vdd XIa2/a_15_108# 3.17e-19
C1995 t0 XIa1/a_15_9# 0.00312f
C1996 t2 vdd 3.218169f
C1997 g2 b3 5.53e-19
C1998 c3 ic0 0.008668f
C1999 vdd XIc/a_15_9# 0.164234f
C2000 t0 XIb1/qb 0.001831f
C2001 XL0/y gb0 0.001501f
C2002 Xs2/a_31_9# gb3 0.010984f
C2003 XO3/a_52_9# g0 0.004139f
C2004 XO1/qb gb2 0.004267f
C2005 c2 gb1 0.063298f
C2006 X4o/a_15_9# clk 4.01e-20
C2007 g1 XIc/a_52_9# 0.002074f
C2008 Xs1/a_4_9# gb3 0.010984f
C2009 X3o/a_47_9# c3 0.003794f
C2010 t0 n2b 0.039146f
C2011 p0 ia2 0.005927f
C2012 gb1 gb2 0.013251f
C2013 Xp3/a_52_108# vdd 0.224852f
C2014 Xp2/a_63_9# gnd 3.97e-19
C2015 Xp1/a_52_108# ia1 0.004036f
C2016 Xs2/a_63_9# ss2 0.003784f
C2017 t1 XL2/y 0.00189f
C2018 XIb3/a_95_9# ib3 0.006551f
C2019 Xp3/a_31_9# g1 0.002074f
C2020 t2 XIb3/a_15_108# 2.29e-20
C2021 t1 p0 0.007075f
C2022 gnd ib3 0.213711f
C2023 t0 XIa3/a_52_9# 0.043412f
C2024 t2 clk 0.007873f
C2025 X1o/a_15_9# c1 0.004762f
C2026 t0 XO3/qb 0.001831f
C2027 XO0/qb t2 3.55e-19
C2028 clk XIc/a_15_9# 0.445174f
C2029 XL0/y g0 0.0015f
C2030 X4a/a_127_9# gb3 0.010894f
C2031 XO0/a_15_108# ic0 0.006276f
C2032 ss2 g1 0.002085f
C2033 XO1/a_15_108# vdd 3.17e-19
C2034 t0 XO2/a_52_9# 0.043412f
C2035 XO0/a_52_9# t1 0.00206f
C2036 s0 ss0 0.499334f
C2037 gb0 XIa2/a_52_9# 0.003588f
C2038 Xnr2/a_15_108# vdd 3.17e-19
C2039 p2 XIa3/qb 0.002677f
C2040 Xgb3/a_15_9# gnd 3.97e-19
C2041 ss0 gb0 0.022709f
C2042 t3 X3a/a_31_9# 0.008665f
C2043 t2 n3b 0.185835f
C2044 XL3/y ic0 0.00191f
C2045 p1 XIb3/a_15_9# 0.002606f
C2046 t3 X4a/a_31_9# 0.012115f
C2047 Xp0/a_4_9# p0 0.353191f
C2048 p0 XIb2/qb 0.004267f
C2049 s0 p1 0.345522f
C2050 t2 ss3 3.64e-19
C2051 p0 XIb1/a_95_9# 0.006276f
C2052 Xp3/a_4_9# gb0 0.002056f
C2053 Xp2/a_4_9# g1 0.00207f
C2054 t1 XIa3/a_15_9# 0.003713f
C2055 Xnr3/a_15_108# ia3 0.006276f
C2056 Xs3/a_31_9# ic0 0.002081f
C2057 n3a gb2 0.027258f
C2058 XO0/a_63_9# t3 0.008665f
C2059 XIb2/a_52_9# XIb2/a_15_9# 0.416503f
C2060 XL1/y g0 0.001507f
C2061 n4a g1 0.012695f
C2062 ss1 gnd 0.119397f
C2063 vdd ib3 1.00133f
C2064 p1 gb0 3.738779f
C2065 t1 XO2/a_15_9# 0.003713f
C2066 g0 XIa2/a_52_9# 0.004124f
C2067 X2o/a_15_9# gnd 3.97e-19
C2068 gb3 ia3 0.212987f
C2069 XO1/qb g1 0.002082f
C2070 n4b n4c 0.762598f
C2071 g2 gnd 0.056859f
C2072 ss0 g0 0.023482f
C2073 s2 gb3 0.071988f
C2074 t3 X3b/a_15_9# 0.010904f
C2075 Xs0/a_31_9# g2 0.004267f
C2076 Xs0/a_4_9# gb2 0.004263f
C2077 Xs3/a_52_108# p3 0.003838f
C2078 XOc4/qb sc4 0.50704f
C2079 p0 a2 5.53e-19
C2080 Xp2/a_63_9# clk 2.29e-20
C2081 gb1 g1 0.176226f
C2082 Xp2/a_31_9# gnd 0.056859f
C2083 Xs2/a_31_9# ss2 0.17961f
C2084 Xs2/a_52_108# c2 0.004036f
C2085 Xs1/a_31_9# p1 0.259896f
C2086 Xp3/a_4_9# g0 0.002601f
C2087 XIb3/a_15_9# XIb3/qb 0.007763f
C2088 XO2/a_143_9# t3 0.008665f
C2089 gnd b3 0.001733f
C2090 clk ib3 0.283355f
C2091 XIb2/a_15_9# ib2 0.011798f
C2092 t0 XIa2/qb 0.001831f
C2093 p2 n1a 0.011911f
C2094 p1 g0 0.026086f
C2095 X3a/a_79_9# gb3 0.010894f
C2096 Xs1/a_52_108# ss1 0.291639f
C2097 Xg3/y ia3 0.003506f
C2098 XL2/y p3 0.011555f
C2099 X4a/a_63_9# gb3 0.010894f
C2100 Xs2/a_52_108# gb2 0.013381f
C2101 Xs2/a_4_9# g2 0.004267f
C2102 t0 ic0 0.230425f
C2103 ss1 vdd 0.554428f
C2104 Xs0/a_63_9# gnd 3.97e-19
C2105 t0 tb1 0.012917f
C2106 Xs0/a_4_9# Xs0/a_52_108# 0.003846f
C2107 gb0 XIb3/qb 0.002078f
C2108 p0 p3 0.00514f
C2109 XO1/a_52_9# g0 0.004139f
C2110 Xs1/a_52_108# g2 0.013381f
C2111 Xgb3/a_15_9# clk 5.32e-21
C2112 n2b ic0 0.003972f
C2113 gb0 c1 0.101029f
C2114 g2 vdd 0.995592f
C2115 XO0/a_143_9# gb3 0.010894f
C2116 t3 XL2/y 0.008454f
C2117 t3 p0 0.015715f
C2118 XO0/a_52_9# p3 4.28e-19
C2119 t1 n4c 1.92e-19
C2120 Xp2/a_31_9# vdd 0.328787f
C2121 XIb2/a_52_9# ia2 4.24e-19
C2122 XO3/a_143_9# s3 0.003784f
C2123 n3a g1 0.01025f
C2124 XO3/qb ic0 0.004283f
C2125 Xs2/a_95_9# gnd 3.97e-19
C2126 t0 Xp0/a_31_9# 6.24e-19
C2127 XO0/a_52_9# t3 0.021839f
C2128 t1 XIb2/a_52_9# 0.00206f
C2129 XO2/a_52_9# ic0 0.002064f
C2130 vdd b3 0.283672f
C2131 ss1 clk 0.383842f
C2132 Xs1/a_31_9# c1 0.017638f
C2133 g0 XIb3/qb 0.002624f
C2134 X2o/a_15_9# clk 4.01e-20
C2135 g2 XIb3/a_15_108# 0.006276f
C2136 gb2 XIb3/a_15_9# 0.003713f
C2137 XIb1/a_15_9# ib1 0.008377f
C2138 XIb0/qb gnd 0.056859f
C2139 ib0 ia0 1.508944f
C2140 t3 X1a/a_15_9# 0.008665f
C2141 XL0/y n1a 0.042506f
C2142 s1 g0 0.025045f
C2143 Xs3/a_95_9# gb3 0.010894f
C2144 tb0 gnd 0.058734f
C2145 g0 c1 0.027534f
C2146 g2 clk 0.008105f
C2147 Xp3/a_31_9# ia3 0.017638f
C2148 Xs1/a_4_9# gb1 0.002534f
C2149 Xs0/a_4_9# g1 9.65e-19
C2150 s0 gb2 0.004267f
C2151 XO0/qb g2 0.004267f
C2152 p1 XIa3/qb 0.004262f
C2153 XO2/a_15_9# p3 3.11e-19
C2154 X4a/a_127_9# n4a 0.003784f
C2155 p0 XIa2/a_95_9# 0.006276f
C2156 Xp2/a_31_9# clk 3.55e-19
C2157 gb0 gb2 0.002631f
C2158 p0 XIc/a_143_9# 0.003767f
C2159 n2a g0 0.025406f
C2160 n3b g2 0.009672f
C2161 ib2 ia2 0.753604f
C2162 XO2/a_15_9# t3 0.010856f
C2163 s2 ss2 0.499334f
C2164 gnd XIb3/a_95_9# 3.97e-19
C2165 clk b3 0.017895f
C2166 XIb2/a_52_9# XIb2/qb 0.237231f
C2167 XIb2/a_15_9# b2 0.12664f
C2168 X3a/a_15_9# gb3 0.010894f
C2169 t1 ib2 0.697814f
C2170 p0 Xgb2/a_15_9# 0.006276f
C2171 t0 c0 0.001518f
C2172 Xs0/a_63_9# clk 2.29e-20
C2173 c2 g0 0.029762f
C2174 X4a/a_15_9# gb3 0.010894f
C2175 Xs2/a_52_108# g1 0.00531f
C2176 ss3 g2 0.006533f
C2177 Xs0/a_31_9# gnd 0.056859f
C2178 t0 tb3 0.011888f
C2179 s0 Xs0/a_52_108# 0.01044f
C2180 XIb0/a_143_9# ib0 0.006264f
C2181 gb1 XIb3/a_52_9# 4.24e-19
C2182 Xs1/a_31_9# gb2 0.004263f
C2183 vdd XIb0/qb 0.393609f
C2184 tb0 vdd 0.467704f
C2185 Xgb1/a_15_9# gnd 3.97e-19
C2186 XO0/a_15_9# gb3 0.012178f
C2187 g0 gb2 0.007193f
C2188 X2a/a_31_9# gnd 3.97e-19
C2189 Xp0/a_4_9# Xp0/a_52_108# 0.003846f
C2190 XIb3/qb XIa3/qb 0.01305f
C2191 XO0/a_95_9# p1 0.003744f
C2192 t2 Xs3/a_52_108# 5.35e-20
C2193 XO3/a_15_9# s3 0.028551f
C2194 Xs2/a_95_9# clk 2.29e-20
C2195 XIb2/qb ib2 0.441951f
C2196 Xs2/a_4_9# gnd 0.056255f
C2197 t1 XIc/qb 0.004267f
C2198 p1 n1a 0.080233f
C2199 b0 ia0 7.45e-19
C2200 gb1 ia3 0.033577f
C2201 g1 XIb3/a_15_9# 0.001513f
C2202 XIb1/a_52_9# XIb1/qb 0.237231f
C2203 XIb1/a_15_9# b1 0.12664f
C2204 XIb0/qb clk 0.505831f
C2205 tb0 clk 7.03e-19
C2206 t0 XIb1/a_52_9# 0.043412f
C2207 Xs3/a_4_9# gb3 0.010984f
C2208 n4b X4c/a_15_9# 0.003772f
C2209 Xs0/a_31_9# vdd 0.328787f
C2210 XO2/a_95_9# gb3 0.010894f
C2211 s0 g1 0.004523f
C2212 t3 n4c 0.177299f
C2213 gb3 n3c 0.013118f
C2214 X4a/a_63_9# n4a 0.003784f
C2215 t2 XL2/y 3.99e-19
C2216 gb0 g1 0.002069f
C2217 t0 p2 3.566026f
C2218 t2 p0 0.006637f
C2219 Xs2/a_31_9# Xs2/a_52_108# 0.004045f
C2220 b2 ia2 5.04e-19
C2221 p0 XIc/a_15_9# 0.002891f
C2222 Xp1/a_31_9# ib1 0.259896f
C2223 X4a/a_143_9# gnd 3.97e-19
C2224 t0 Xp1/a_4_9# 0.003231f
C2225 n4b sc4 0.050442f
C2226 clk XIb3/a_95_9# 5.73e-21
C2227 p2 n2b 0.023688f
C2228 t3 X3o/a_95_9# 0.008665f
C2229 Xs2/a_4_9# vdd 0.354395f
C2230 t0 XO3/a_52_9# 0.043412f
C2231 gb2 XIa3/qb 0.004267f
C2232 XO0/a_52_9# t2 3.55e-19
C2233 XIa0/qb ia0 0.451677f
C2234 clk gnd 1.01388f
C2235 Xs0/a_31_9# clk 3.55e-19
C2236 Xs1/a_52_108# vdd 0.224852f
C2237 XO0/qb gnd 0.056859f
C2238 gb0 XIb3/a_63_9# 1.15e-20
C2239 Xs1/a_31_9# g1 0.002074f
C2240 XO2/qb gb2 0.004267f
C2241 XIb0/a_15_9# ib0 0.011791f
C2242 X4b/a_79_9# n4b 0.003744f
C2243 Xgb1/a_15_9# clk 2.29e-20
C2244 p2 XIa3/a_52_9# 4.24e-19
C2245 n1a c1 0.213935f
C2246 gb0 ia0 0.211376f
C2247 X2a/a_31_9# clk 2.29e-20
C2248 g0 g1 0.004874f
C2249 n3b gnd 0.061831f
C2250 s2 n3a 1.92e-19
C2251 t2 XIa3/a_15_9# 1.51e-20
C2252 XO3/a_52_9# XO3/qb 0.237231f
C2253 Xs2/a_4_9# clk 3.64e-19
C2254 b2 XIb2/qb 0.497799f
C2255 ss3 gnd 0.119397f
C2256 t0 XL0/y 0.001789f
C2257 XO2/a_15_9# t2 1.51e-20
C2258 t1 XO3/a_15_9# 0.003713f
C2259 c0 ic0 0.493356f
C2260 vdd XIb3/a_15_108# 3.17e-19
C2261 b0 a0 0.01305f
C2262 XIb0/a_95_9# ia0 0.006276f
C2263 gb1 a3 0.005452f
C2264 XIb0/a_63_9# gnd 3.97e-19
C2265 vdd clk 6.119343f
C2266 t3 X2b/a_15_9# 0.008665f
C2267 X3a/a_79_9# n3a 0.003784f
C2268 s3 gb3 0.071988f
C2269 XO0/qb vdd 0.393813f
C2270 g0 ia0 0.032196f
C2271 p0 Xp2/a_63_9# 0.006276f
C2272 Xs1/a_4_9# gb0 1.92e-19
C2273 p3 XIc/qb 8.12e-19
C2274 p1 XIa3/a_63_9# 0.006264f
C2275 XOc4/a_52_9# sc4 0.009373f
C2276 p1 XIb2/a_95_9# 0.006264f
C2277 p0 ib3 0.056543f
C2278 n1a gb2 0.007972f
C2279 n3b vdd 0.750367f
C2280 X3a/a_95_9# gnd 3.97e-19
C2281 XO3/a_143_9# t3 0.008665f
C2282 b2 a2 0.01305f
C2283 t3 XIc/qb 0.01152f
C2284 X2a/a_15_9# g0 4.01e-20
C2285 X4a/a_143_9# clk 2.29e-20
C2286 n4c X4o/a_15_9# 0.002656f
C2287 XIb3/a_52_9# XIb3/a_15_9# 0.416503f
C2288 X4a/a_95_9# gnd 3.97e-19
C2289 t0 XL1/y 0.001789f
C2290 s2 Xs2/a_52_108# 0.01044f
C2291 gnd ia1 0.091318f
C2292 t0 XIa2/a_52_9# 0.043412f
C2293 t3 X3o/a_31_9# 0.008665f
C2294 n4b gb3 0.057599f
C2295 ss3 vdd 0.55432f
C2296 Xs1/a_31_9# Xs1/a_4_9# 0.175543f
C2297 tb2 ia2 0.196116f
C2298 g1 XIa3/qb 0.002084f
C2299 XIa0/a_143_9# gnd 3.97e-19
C2300 a0 XIa0/qb 0.497799f
C2301 p0 Xgb3/a_15_9# 0.004196f
C2302 Xs2/a_31_9# g0 0.002617f
C2303 Xs3/a_52_108# g2 0.013435f
C2304 XO0/qb clk 0.505831f
C2305 t0 ss0 0.021215f
C2306 tb2 t1 0.003394f
C2307 Xgb1/a_15_9# ia1 0.006264f
C2308 gb0 XIb3/a_52_9# 0.003588f
C2309 Xs1/a_4_9# g0 0.001498f
C2310 XO2/qb g1 0.002082f
C2311 XIb0/a_52_9# XIb0/qb 0.237231f
C2312 XIb0/a_15_9# b0 0.12664f
C2313 X4o/a_127_9# sc4 0.006299f
C2314 gb2 c3 0.059834f
C2315 Xgb0/a_15_9# gnd 3.97e-19
C2316 XO0/a_15_9# gb1 3.07e-19
C2317 t2 n4c 0.050607f
C2318 n3b clk 7e-19
C2319 p2 ic0 0.050514f
C2320 t0 Xp3/a_4_9# 0.001363f
C2321 XIb3/a_15_9# ia3 0.003713f
C2322 XIa2/a_15_9# ia2 0.008377f
C2323 tb1 Xp1/a_4_9# 1.92e-19
C2324 t1 Xp1/a_31_9# 0.002069f
C2325 t0 p1 0.069967f
C2326 t1 XIa2/a_15_9# 0.003728f
C2327 XL2/y g2 0.003713f
C2328 XO3/a_52_9# ic0 0.002081f
C2329 ss3 clk 0.383842f
C2330 X4a/a_127_9# g0 1.15e-20
C2331 p0 g2 0.004814f
C2332 vdd ia1 0.914706f
C2333 t0 XO1/a_52_9# 0.043412f
C2334 Xnr3/a_15_108# t1 0.006276f
C2335 XIb0/a_63_9# clk 2.29e-20
C2336 g0 XIb3/a_52_9# 0.004124f
C2337 gb0 ia3 0.0021f
C2338 XIb0/a_52_9# gnd 0.111381f
C2339 c4 gnd 0.090248f
C2340 p0 Xp2/a_31_9# 0.00426f
C2341 t3 X4c/a_15_9# 0.010904f
C2342 t1 gb3 0.013215f
C2343 XO0/a_15_108# gb2 0.006276f
C2344 XO0/a_52_9# g2 0.004267f
C2345 p1 XIa3/a_52_9# 0.007972f
C2346 gb3 X3o/a_79_9# 0.010894f
C2347 X3a/a_95_9# clk 2.29e-20
C2348 n1a g1 0.00385f
C2349 X3a/a_31_9# gnd 3.97e-19
C2350 XO3/a_15_9# t3 0.010856f
C2351 X4a/a_95_9# clk 2.29e-20
C2352 XL0/y ic0 0.001895f
C2353 X4a/a_31_9# gnd 3.97e-19
C2354 t2 ib2 0.016427f
C2355 gnd a1 0.001733f
C2356 clk ia1 0.159997f
C2357 t0 XIb3/qb 0.001831f
C2358 t3 sc4 1.92e-19
C2359 t1 XO1/a_15_9# 0.003713f
C2360 XIa0/a_63_9# ia0 0.006299f
C2361 XIa0/a_143_9# clk 2.29e-20
C2362 g0 ia3 0.011617f
C2363 t0 s1 0.026118f
C2364 g2 XIa3/a_15_9# 0.003713f
C2365 XIa0/a_15_9# gnd 0.057385f
C2366 t0 c1 0.012826f
C2367 XO0/a_63_9# gnd 3.97e-19
C2368 XO0/a_143_9# s0 0.003767f
C2369 gb0 XIa1/qb 0.002078f
C2370 s2 g0 0.025045f
C2371 t1 Xg3/y 0.001502f
C2372 XO2/a_15_9# g2 0.003713f
C2373 XIb0/a_52_9# vdd 0.356937f
C2374 Xgb0/a_15_9# clk 2.29e-20
C2375 X4o/a_63_9# sc4 0.006299f
C2376 g1 c3 0.010257f
C2377 gb1 ib1 0.360658f
C2378 c4 vdd 0.441226f
C2379 Xs3/a_4_9# n3a 1.92e-19
C2380 t3 X4b/a_79_9# 0.008665f
C2381 p2 c0 3.12e-19
C2382 X3b/a_15_9# gnd 3.97e-19
C2383 tb3 p2 0.012707f
C2384 s3 n4a 1.92e-19
C2385 t0 n2a 0.16131f
C2386 XL1/y ic0 0.001895f
C2387 XIa2/a_52_9# XIa2/qb 0.237231f
C2388 XIa2/a_15_9# a2 0.12664f
C2389 XO1/a_143_9# t3 0.008665f
C2390 n3a n3c 0.041002f
C2391 gnd XIa3/a_143_9# 3.97e-19
C2392 t2 XIc/qb 3.55e-19
C2393 n2a n2b 0.326728f
C2394 t0 c2 0.012905f
C2395 XIc/a_15_108# ic0 0.00775f
C2396 XIc/a_15_9# XIc/qb 0.007763f
C2397 X4a/a_63_9# g0 1.15e-20
C2398 t1 XIc/a_52_9# 0.00206f
C2399 vdd a1 0.28357f
C2400 XO2/a_143_9# gnd 3.97e-19
C2401 ss0 ic0 0.173575f
C2402 Xnr2/a_15_108# ib2 0.00775f
C2403 g0 XIa1/qb 0.002624f
C2404 gb0 a3 5.65e-19
C2405 vdd XIa0/a_15_9# 0.164234f
C2406 XIb0/a_52_9# clk 0.60326f
C2407 t3 X3c/a_15_9# 0.008665f
C2408 XO3/a_95_9# gb3 0.010894f
C2409 c2 n2b 0.066216f
C2410 gb1 XIb2/a_15_9# 3.07e-19
C2411 c4 clk 0.196993f
C2412 Xs1/a_4_9# n1a 1.92e-19
C2413 XO0/a_15_108# g1 2.29e-20
C2414 t0 gb2 0.014616f
C2415 n4a n4b 0.988695f
C2416 p1 XIa2/qb 0.004646f
C2417 gb3 X3o/a_15_9# 0.010894f
C2418 t1 Xp3/a_31_9# 0.002069f
C2419 XIa3/qb ia3 0.441935f
C2420 p0 XIb3/a_95_9# 0.006259f
C2421 X3a/a_31_9# clk 3.64e-20
C2422 p1 ic0 0.004002f
C2423 n2b gb2 0.007972f
C2424 XL2/y gnd 0.055126f
C2425 t3 XIc/a_63_9# 0.008665f
C2426 p3 gb3 0.023863f
C2427 X4a/a_31_9# clk 4.01e-20
C2428 XL3/y g1 0.002112f
C2429 n4c g2 0.009377f
C2430 p0 gnd 0.308719f
C2431 t1 ss2 0.006508f
C2432 Xs0/a_31_9# p0 0.259896f
C2433 XO1/a_52_9# ic0 0.002064f
C2434 gnd XIa1/a_95_9# 3.97e-19
C2435 clk a1 0.018126f
C2436 X4b/a_111_9# gb3 0.010894f
C2437 Xs3/a_52_108# vdd 0.224852f
C2438 XO2/qb s2 0.449967f
C2439 g0 a3 0.001115f
C2440 gb2 XIa3/a_52_9# 0.004263f
C2441 XIa0/a_15_9# clk 0.445174f
C2442 XIa0/a_52_9# ia0 0.017696f
C2443 p0 Xgb1/a_15_9# 0.006276f
C2444 XO0/a_63_9# clk 2.29e-20
C2445 t3 gb3 7.120728f
C2446 Xs3/a_31_9# g1 0.002081f
C2447 XO0/a_52_9# gnd 0.111381f
C2448 XO0/a_15_9# s0 0.028549f
C2449 t3 Xp3/a_63_9# 0.008665f
C2450 XO2/a_52_9# gb2 0.004263f
C2451 gb1 b1 3.84e-19
C2452 XO1/a_15_9# p3 3.11e-19
C2453 X1a/a_15_9# gnd 3.97e-19
C2454 Xp2/a_4_9# ia2 0.158843f
C2455 Xp1/a_31_9# Xp1/a_52_108# 0.004045f
C2456 XO0/a_15_9# gb0 0.001155f
C2457 t3 X4b/a_15_9# 0.008665f
C2458 X3b/a_15_9# clk 2.29e-20
C2459 t1 Xp2/a_4_9# 0.002051f
C2460 XO1/a_15_9# t3 0.010856f
C2461 XL2/y vdd 0.161843f
C2462 t1 n4a 0.065424f
C2463 clk XIa3/a_143_9# 2.29e-20
C2464 t2 XO3/a_15_9# 1.51e-20
C2465 gnd XIa3/a_15_9# 0.057385f
C2466 s1 ic0 0.00428f
C2467 p0 vdd 0.64166f
C2468 c1 ic0 0.004334f
C2469 t1 XO1/qb 0.004267f
C2470 gnd XIb2/a_63_9# 3.97e-19
C2471 ss0 c0 0.01305f
C2472 XO2/a_143_9# clk 2.29e-20
C2473 X3b/a_15_9# n3b 2.22e-20
C2474 X4a/a_15_9# g0 1.15e-20
C2475 XO2/a_15_9# gnd 0.057385f
C2476 gb1 ia2 0.992623f
C2477 gb0 XIa3/a_95_9# 1.15e-20
C2478 g2 ib2 0.013398f
C2479 XO0/a_52_9# vdd 0.356937f
C2480 gb3 XIc/a_143_9# 0.010894f
C2481 XOc4/a_95_9# gnd 3.97e-19
C2482 Xp1/a_95_9# p1 0.006264f
C2483 XO0/a_15_9# g0 0.006003f
C2484 XL0/y p2 0.001507f
C2485 t1 gb1 0.023529f
C2486 t0 g1 0.023428f
C2487 p3 XIc/a_52_9# 4.28e-19
C2488 n2a ic0 0.115647f
C2489 tb3 Xp3/a_4_9# 1.92e-19
C2490 Xp2/a_31_9# ib2 0.259896f
C2491 a3 XIa3/qb 0.497799f
C2492 ia3 0 4.56128f
C2493 XIa3/qb 0 0.77754f
C2494 a3 0 0.589368f
C2495 XIa3/a_15_9# 0 1.29987f $ **FLOATING
C2496 XIa3/a_52_9# 0 1.01297f $ **FLOATING
C2497 ia2 0 4.497354f
C2498 XIa2/qb 0 0.77754f
C2499 a2 0 0.589368f
C2500 XIa2/a_15_9# 0 1.29987f $ **FLOATING
C2501 XIa2/a_52_9# 0 1.01297f $ **FLOATING
C2502 ib3 0 6.141029f
C2503 XIb3/qb 0 0.77754f
C2504 b3 0 0.589368f
C2505 XIb3/a_15_9# 0 1.29987f $ **FLOATING
C2506 XIb3/a_52_9# 0 1.01297f $ **FLOATING
C2507 ia1 0 4.596386f
C2508 XIa1/qb 0 0.77754f
C2509 a1 0 0.589368f
C2510 XIa1/a_15_9# 0 1.29987f $ **FLOATING
C2511 XIa1/a_52_9# 0 1.01297f $ **FLOATING
C2512 ib2 0 4.071406f
C2513 XIb2/qb 0 0.77754f
C2514 b2 0 0.589215f
C2515 XIb2/a_15_9# 0 1.29987f $ **FLOATING
C2516 XIb2/a_52_9# 0 1.01297f $ **FLOATING
C2517 ic0 0 7.985439f
C2518 XIc/qb 0 0.77754f
C2519 c0 0 0.589368f
C2520 XIc/a_15_9# 0 1.29987f $ **FLOATING
C2521 XIc/a_52_9# 0 1.01297f $ **FLOATING
C2522 c1 0 2.549877f
C2523 gnd 0 24.696308f
C2524 ia0 0 4.617074f
C2525 XIa0/qb 0 0.77754f
C2526 clk 0 23.21212f
C2527 a0 0 0.589368f
C2528 XIa0/a_15_9# 0 1.29987f $ **FLOATING
C2529 XIa0/a_52_9# 0 1.01297f $ **FLOATING
C2530 ib1 0 4.107295f
C2531 XIb1/qb 0 0.77754f
C2532 b1 0 0.589368f
C2533 XIb1/a_15_9# 0 1.29987f $ **FLOATING
C2534 XIb1/a_52_9# 0 1.01297f $ **FLOATING
C2535 ib0 0 4.224544f
C2536 XIb0/qb 0 0.77754f
C2537 b0 0 0.589368f
C2538 vdd 0 0.663527p
C2539 XIb0/a_15_9# 0 1.29987f $ **FLOATING
C2540 XIb0/a_52_9# 0 1.01297f $ **FLOATING
C2541 c3 0 4.103461f
C2542 n3c 0 2.130898f
C2543 sc4 0 2.707689f
C2544 n4d 0 2.129335f
C2545 Xg3/y 0 0.603585f
C2546 g2 0 1.369561f
C2547 gb2 0 3.696238f
C2548 g1 0 2.240094f
C2549 g0 0 4.482275f
C2550 c4 0 2.350691f
C2551 XOc4/qb 0 0.77754f
C2552 XOc4/a_15_9# 0 1.29987f $ **FLOATING
C2553 XOc4/a_52_9# 0 1.01297f $ **FLOATING
C2554 gb3 0 4.59714f
C2555 gb1 0 2.523211f
C2556 gb0 0 2.496414f
C2557 n1a 0 1.593744f
C2558 n2b 0 1.455771f
C2559 p3 0 2.28391f
C2560 Xp3/a_52_108# 0 0.704858f $ **FLOATING
C2561 Xp3/a_4_9# 0 1.03622f $ **FLOATING
C2562 Xp3/a_31_9# 0 0.847236f $ **FLOATING
C2563 n2a 0 1.812387f
C2564 n3b 0 2.24865f
C2565 XL3/y 0 0.603585f
C2566 n4c 0 2.260989f
C2567 p2 0 2.205667f
C2568 Xp2/a_52_108# 0 0.704858f $ **FLOATING
C2569 Xp2/a_4_9# 0 1.03622f $ **FLOATING
C2570 Xp2/a_31_9# 0 0.847236f $ **FLOATING
C2571 n3a 0 4.262654f
C2572 XL2/y 0 0.603585f
C2573 n4b 0 3.582386f
C2574 p1 0 2.28683f
C2575 Xp1/a_52_108# 0 0.704858f $ **FLOATING
C2576 Xp1/a_4_9# 0 1.03622f $ **FLOATING
C2577 Xp1/a_31_9# 0 0.847236f $ **FLOATING
C2578 XL1/y 0 0.603585f
C2579 n4a 0 3.933289f
C2580 p0 0 2.278369f
C2581 Xp0/a_52_108# 0 0.704858f $ **FLOATING
C2582 Xp0/a_4_9# 0 1.03622f $ **FLOATING
C2583 Xp0/a_31_9# 0 0.847236f $ **FLOATING
C2584 t3 0 7.94415f
C2585 XL0/y 0 0.603585f
C2586 ss2 0 1.811237f
C2587 c2 0 2.744217f
C2588 Xs2/a_52_108# 0 0.704858f $ **FLOATING
C2589 Xs2/a_4_9# 0 1.03622f $ **FLOATING
C2590 Xs2/a_31_9# 0 0.847236f $ **FLOATING
C2591 ss3 0 1.83315f
C2592 Xs3/a_52_108# 0 0.704858f $ **FLOATING
C2593 Xs3/a_4_9# 0 1.03622f $ **FLOATING
C2594 Xs3/a_31_9# 0 0.847236f $ **FLOATING
C2595 s3 0 2.205136f
C2596 XO3/qb 0 0.77754f
C2597 XO3/a_15_9# 0 1.29987f $ **FLOATING
C2598 XO3/a_52_9# 0 1.01297f $ **FLOATING
C2599 t2 0 6.71128f
C2600 s1 0 2.231193f
C2601 XO1/qb 0 0.77754f
C2602 XO1/a_15_9# 0 1.29987f $ **FLOATING
C2603 XO1/a_52_9# 0 1.01297f $ **FLOATING
C2604 ss1 0 1.805515f
C2605 Xs1/a_52_108# 0 0.704858f $ **FLOATING
C2606 Xs1/a_4_9# 0 1.03622f $ **FLOATING
C2607 Xs1/a_31_9# 0 0.847236f $ **FLOATING
C2608 s2 0 2.257058f
C2609 XO2/qb 0 0.77754f
C2610 XO2/a_15_9# 0 1.29987f $ **FLOATING
C2611 XO2/a_52_9# 0 1.01297f $ **FLOATING
C2612 t1 0 6.447379f
C2613 tb1 0 2.220676f
C2614 tb3 0 2.210422f
C2615 ss0 0 1.735466f
C2616 Xs0/a_52_108# 0 0.704858f $ **FLOATING
C2617 Xs0/a_4_9# 0 1.03622f $ **FLOATING
C2618 Xs0/a_31_9# 0 0.847236f $ **FLOATING
C2619 s0 0 2.164669f
C2620 XO0/qb 0 0.77754f
C2621 XO0/a_15_9# 0 1.29987f $ **FLOATING
C2622 XO0/a_52_9# 0 1.01297f $ **FLOATING
C2623 t0 0 6.520412f
C2624 tb2 0 2.220676f
C2625 XLc4/y 0 0.603585f
C2626 tb0 0 2.216915f
.ends L_top4
