* NGSPICE file created from cla4.ext - technology: scmos

.subckt L_cla4 a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd gnd
M1000 Xt0/a a0 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1001 gnd b0 Xt0/a Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.567p ps=2.16u
M1002 vdd b0 Xnr0/a_15_108# vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=2.268p ps=4.86u
M1003 Xnr0/a_15_108# a0 Xt0/a vdd CMOSP w=3.6u l=0.18u
+  ad=2.268p pd=4.86u as=2.916p ps=8.820001u
M1004 Xt2/a a2 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=1.134p pd=4.32u as=79.05601p ps=0.26658m
M1005 gnd b2 Xt2/a Gnd CMOSN w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1006 vdd b2 Xnr2/a_15_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0.149688n pd=0.43452m as=4.536p ps=9.72u
M1007 Xnr2/a_15_108# a2 Xt2/a vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=2.916p ps=8.820001u
M1008 Xt1/a a1 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=1.134p pd=4.32u as=0 ps=0
M1009 gnd b1 Xt1/a Gnd CMOSN w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1010 vdd b1 Xnr1/a_15_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=4.536p ps=9.72u
M1011 Xnr1/a_15_108# a1 Xt1/a vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=2.916p ps=8.820001u
M1012 vdd Xt0/a Xt0/y vdd CMOSP w=2.7u l=0.18u
+  ad=2.187p pd=7.02u as=1.701p ps=3.96u
M1013 Xt0/y Xt0/a gnd Gnd CMOSN w=1.35u l=0.18u
+  ad=0.8505p pd=2.61u as=1.0935p ps=4.32u
M1014 Xt0/y Xt0/a vdd vdd CMOSP w=2.7u l=0.18u
+  ad=1.701p pd=3.96u as=2.187p ps=7.02u
M1015 gnd Xt0/a Xt0/y Gnd CMOSN w=1.35u l=0.18u
+  ad=1.0935p pd=4.32u as=0.8505p ps=2.61u
M1016 gnd Xs0/b Xs0/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1017 Xs0/a_52_108# Xs0/b s0 vdd CMOSP w=3.6u l=0.18u
+  ad=2.268p pd=4.86u as=2.268p ps=4.86u
M1018 Xs0/a_31_9# Xs0/b vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=1.134p ps=3.06u
M1019 Xs0/a_95_9# Xs0/a_31_9# gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1020 s0 c0 Xs0/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=2.268p pd=4.86u as=2.916p ps=8.820001u
M1021 vdd c0 Xs0/a_4_9# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1022 s0 Xs0/a_4_9# Xs0/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=1.134p ps=3.06u
M1023 gnd c0 Xs0/a_4_9# Gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1024 Xs0/a_52_108# Xs0/a_4_9# vdd vdd CMOSP w=3.6u l=0.18u
+  ad=2.916p pd=8.820001u as=2.268p ps=4.86u
M1025 Xs0/a_31_9# Xs0/b gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.567p ps=2.16u
M1026 vdd Xs0/a_31_9# Xs0/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=2.268p pd=4.86u as=2.268p ps=4.86u
M1027 Xs0/a_63_9# c0 s0 Gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1028 Xt3/a a3 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=1.134p pd=4.32u as=0 ps=0
M1029 gnd b3 Xt3/a Gnd CMOSN w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1030 vdd b3 Xnr3/a_15_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=4.536p ps=9.72u
M1031 Xnr3/a_15_108# a3 Xt3/a vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=2.916p ps=8.820001u
M1032 vdd Xt1/a Xt1/y vdd CMOSP w=2.7u l=0.18u
+  ad=0 pd=0 as=3.402p ps=7.92u
M1033 Xt1/y Xt1/a gnd Gnd CMOSN w=1.35u l=0.18u
+  ad=1.701p pd=5.22u as=0 ps=0
M1034 Xt1/y Xt1/a vdd vdd CMOSP w=2.7u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1035 gnd Xt1/a Xt1/y Gnd CMOSN w=1.35u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1036 gnd Xs1/b Xs1/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=2.268p ps=6.12u
M1037 Xs1/a_52_108# Xs1/b s1 vdd CMOSP w=3.6u l=0.18u
+  ad=10.368001p pd=27.360003u as=4.536p ps=9.72u
M1038 Xs1/a_31_9# Xs1/b vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1039 Xs1/a_95_9# Xs1/a_31_9# gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1040 s1 Xs1/a Xs1/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1041 vdd Xs1/a Xs1/a_4_9# vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=1.458p ps=5.22u
M1042 s1 Xs1/a_4_9# Xs1/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1043 gnd Xs1/a Xs1/a_4_9# Gnd CMOSN w=0.9u l=0.18u
+  ad=0 pd=0 as=0.729p ps=3.42u
M1044 Xs1/a_52_108# Xs1/a_4_9# vdd vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1045 Xs1/a_31_9# Xs1/b gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1046 vdd Xs1/a_31_9# Xs1/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1047 Xs1/a_63_9# Xs1/a s1 Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1048 vdd Xt2/a Xt2/y vdd CMOSP w=2.7u l=0.18u
+  ad=0 pd=0 as=3.402p ps=7.92u
M1049 Xt2/y Xt2/a gnd Gnd CMOSN w=1.35u l=0.18u
+  ad=1.701p pd=5.22u as=0 ps=0
M1050 Xt2/y Xt2/a vdd vdd CMOSP w=2.7u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1051 gnd Xt2/a Xt2/y Gnd CMOSN w=1.35u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1052 gnd Xs3/b Xs3/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=2.268p ps=6.12u
M1053 Xs3/a_52_108# Xs3/b s3 vdd CMOSP w=3.6u l=0.18u
+  ad=10.368001p pd=27.360003u as=4.536p ps=9.72u
M1054 Xs3/a_31_9# Xs3/b vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1055 Xs3/a_95_9# Xs3/a_31_9# gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1056 s3 Xs3/a Xs3/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1057 vdd Xs3/a Xs3/a_4_9# vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=1.458p ps=5.22u
M1058 s3 Xs3/a_4_9# Xs3/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1059 gnd Xs3/a Xs3/a_4_9# Gnd CMOSN w=0.9u l=0.18u
+  ad=0 pd=0 as=0.729p ps=3.42u
M1060 Xs3/a_52_108# Xs3/a_4_9# vdd vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1061 Xs3/a_31_9# Xs3/b gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1062 vdd Xs3/a_31_9# Xs3/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1063 Xs3/a_63_9# Xs3/a s3 Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1064 gnd Xs2/b Xs2/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=2.268p ps=6.12u
M1065 Xs2/a_52_108# Xs2/b s2 vdd CMOSP w=3.6u l=0.18u
+  ad=10.368001p pd=27.360003u as=4.536p ps=9.72u
M1066 Xs2/a_31_9# Xs2/b vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1067 Xs2/a_95_9# Xs2/a_31_9# gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1068 s2 Xs2/a Xs2/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1069 vdd Xs2/a Xs2/a_4_9# vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=1.458p ps=5.22u
M1070 s2 Xs2/a_4_9# Xs2/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1071 gnd Xs2/a Xs2/a_4_9# Gnd CMOSN w=0.9u l=0.18u
+  ad=0 pd=0 as=0.729p ps=3.42u
M1072 Xs2/a_52_108# Xs2/a_4_9# vdd vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1073 Xs2/a_31_9# Xs2/b gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1074 vdd Xs2/a_31_9# Xs2/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1075 Xs2/a_63_9# Xs2/a s2 Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1076 vdd Xt3/a Xt3/y vdd CMOSP w=2.7u l=0.18u
+  ad=0 pd=0 as=3.402p ps=7.92u
M1077 Xt3/y Xt3/a gnd Gnd CMOSN w=1.35u l=0.18u
+  ad=1.701p pd=5.22u as=0 ps=0
M1078 Xt3/y Xt3/a vdd vdd CMOSP w=2.7u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1079 gnd Xt3/a Xt3/y Gnd CMOSN w=1.35u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1080 gnd b0 Xp0/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=2.268p ps=6.12u
M1081 Xp0/a_52_108# b0 Xs0/b vdd CMOSP w=3.6u l=0.18u
+  ad=10.368001p pd=27.360003u as=4.536p ps=9.72u
M1082 Xp0/a_31_9# b0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1083 Xp0/a_95_9# Xp0/a_31_9# gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1084 Xs0/b a0 Xp0/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1085 vdd a0 Xp0/a_4_9# vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=1.458p ps=5.22u
M1086 Xs0/b Xp0/a_4_9# Xp0/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1087 gnd a0 Xp0/a_4_9# Gnd CMOSN w=0.9u l=0.18u
+  ad=0 pd=0 as=0.729p ps=3.42u
M1088 Xp0/a_52_108# Xp0/a_4_9# vdd vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1089 Xp0/a_31_9# b0 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1090 vdd Xp0/a_31_9# Xp0/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1091 Xp0/a_63_9# a0 Xs0/b Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1092 vdd Xt0/y X4o/a vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1093 X4o/a Xt0/y vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.567p ps=2.16u
M1094 gnd c0 X4a/a_63_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=1.4175p pd=3.51u as=1.4175p ps=3.51u
M1095 vdd c0 X4o/a vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.567p ps=2.16u
M1096 X4a/a_95_9# c0 gnd Gnd CMOSN w=2.25u l=0.18u
+  ad=1.4175p pd=3.51u as=1.4175p ps=3.51u
M1097 vdd Xt1/y X4o/a vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.567p ps=2.16u
M1098 X4o/a Xt3/y vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.567p ps=2.16u
M1099 X4a/a_111_9# Xt3/y X4a/a_95_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=1.4175p pd=3.51u as=1.4175p ps=3.51u
M1100 X4o/a Xt2/y vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.567p ps=2.16u
M1101 X4a/a_15_9# Xt0/y X4o/a Gnd CMOSN w=2.25u l=0.18u
+  ad=1.4175p pd=3.51u as=1.8225p ps=6.12u
M1102 X4a/a_127_9# Xt2/y X4a/a_111_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=1.4175p pd=3.51u as=1.4175p ps=3.51u
M1103 vdd Xt2/y X4o/a vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.567p ps=2.16u
M1104 X4a/a_31_9# Xt1/y X4a/a_15_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=1.4175p pd=3.51u as=1.4175p ps=3.51u
M1105 vdd Xt3/y X4o/a vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.567p ps=2.16u
M1106 X4a/a_143_9# Xt1/y X4a/a_127_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=1.4175p pd=3.51u as=1.4175p ps=3.51u
M1107 X4a/a_47_9# Xt2/y X4a/a_31_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=1.4175p pd=3.51u as=1.4175p ps=3.51u
M1108 X4o/a Xt1/y vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.567p ps=2.16u
M1109 X4o/a Xt0/y X4a/a_143_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=1.8225p pd=6.12u as=1.4175p ps=3.51u
M1110 X4a/a_63_9# Xt3/y X4a/a_47_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=1.4175p pd=3.51u as=1.4175p ps=3.51u
M1111 X4o/a c0 vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.567p ps=2.16u
M1112 gnd b1 Xp1/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=2.268p ps=6.12u
M1113 Xp1/a_52_108# b1 Xs1/b vdd CMOSP w=3.6u l=0.18u
+  ad=10.368001p pd=27.360003u as=4.536p ps=9.72u
M1114 Xp1/a_31_9# b1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1115 Xp1/a_95_9# Xp1/a_31_9# gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1116 Xs1/b a1 Xp1/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1117 vdd a1 Xp1/a_4_9# vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=1.458p ps=5.22u
M1118 Xs1/b Xp1/a_4_9# Xp1/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1119 gnd a1 Xp1/a_4_9# Gnd CMOSN w=0.9u l=0.18u
+  ad=0 pd=0 as=0.729p ps=3.42u
M1120 Xp1/a_52_108# Xp1/a_4_9# vdd vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1121 Xp1/a_31_9# b1 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1122 vdd Xp1/a_31_9# Xp1/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1123 Xp1/a_63_9# a1 Xs1/b Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1124 vdd Xt3/y X4o/b vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1125 X4b/a_79_9# Xg0/y gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1126 vdd Xg0/y X4o/b vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.567p ps=2.16u
M1127 X4b/a_95_9# Xt1/y X4b/a_79_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1128 X4o/b Xg0/y vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.567p ps=2.16u
M1129 X4b/a_111_9# Xt2/y X4b/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1130 X4o/b Xt3/y vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.567p ps=2.16u
M1131 X4b/a_15_9# Xt3/y X4o/b Gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1132 X4o/b Xt3/y X4b/a_111_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=1.134p ps=3.06u
M1133 vdd Xt1/y X4o/b vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.567p ps=2.16u
M1134 X4b/a_31_9# Xt2/y X4b/a_15_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1135 vdd Xt2/y X4o/b vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.567p ps=2.16u
M1136 X4b/a_47_9# Xt1/y X4b/a_31_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1137 X4o/b Xt2/y vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.567p ps=2.16u
M1138 gnd Xg0/y X4b/a_47_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1139 X4o/b Xt1/y vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.567p ps=2.16u
M1140 vdd Xt0/y X3o/a vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=4.860001p ps=19.800001u
M1141 X3a/a_79_9# c0 gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1142 vdd c0 X3o/a vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1143 X3a/a_95_9# Xt2/y X3a/a_79_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1144 X3o/a c0 vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1145 X3a/a_111_9# Xt1/y X3a/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1146 X3o/a Xt0/y vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1147 X3a/a_15_9# Xt0/y X3o/a Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=2.916p ps=10.440001u
M1148 X3o/a Xt0/y X3a/a_111_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1149 vdd Xt2/y X3o/a vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1150 X3a/a_31_9# Xt1/y X3a/a_15_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1151 vdd Xt1/y X3o/a vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1152 X3a/a_47_9# Xt2/y X3a/a_31_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1153 X3o/a Xt1/y vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1154 gnd c0 X3a/a_47_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1155 X3o/a Xt2/y vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1156 gnd b2 Xp2/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=2.268p ps=6.12u
M1157 Xp2/a_52_108# b2 Xs2/b vdd CMOSP w=3.6u l=0.18u
+  ad=10.368001p pd=27.360003u as=4.536p ps=9.72u
M1158 Xp2/a_31_9# b2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1159 Xp2/a_95_9# Xp2/a_31_9# gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1160 Xs2/b a2 Xp2/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1161 vdd a2 Xp2/a_4_9# vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=1.458p ps=5.22u
M1162 Xs2/b Xp2/a_4_9# Xp2/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1163 gnd a2 Xp2/a_4_9# Gnd CMOSN w=0.9u l=0.18u
+  ad=0 pd=0 as=0.729p ps=3.42u
M1164 Xp2/a_52_108# Xp2/a_4_9# vdd vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1165 Xp2/a_31_9# b2 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1166 vdd Xp2/a_31_9# Xp2/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1167 Xp2/a_63_9# a2 Xs2/b Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1168 X4o/c Xt2/y vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1169 vdd Xt3/y X4o/c vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1170 X4c/a_15_9# Xt3/y X4o/c Gnd CMOSN w=2.7u l=0.18u
+  ad=1.701p pd=3.96u as=2.187p ps=7.02u
M1171 X4c/a_31_9# Xt2/y X4c/a_15_9# Gnd CMOSN w=2.7u l=0.18u
+  ad=1.701p pd=3.96u as=1.701p ps=3.96u
M1172 gnd Xg1/y X4c/a_31_9# Gnd CMOSN w=2.7u l=0.18u
+  ad=2.187p pd=7.02u as=1.701p ps=3.96u
M1173 vdd Xg1/y X4o/c vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=1.134p ps=3.06u
M1174 X3o/b Xt1/y vdd vdd CMOSP w=1.8u l=0.18u
+  ad=3.726p pd=11.34u as=0 ps=0
M1175 vdd Xt2/y X3o/b vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1176 X3b/a_15_9# Xt2/y X3o/b Gnd CMOSN w=2.7u l=0.18u
+  ad=3.402p pd=7.92u as=2.187p ps=7.02u
M1177 X3b/a_31_9# Xt1/y X3b/a_15_9# Gnd CMOSN w=2.7u l=0.18u
+  ad=3.402p pd=7.92u as=0 ps=0
M1178 gnd Xg0/y X3b/a_31_9# Gnd CMOSN w=2.7u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1179 vdd Xg0/y X3o/b vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1180 X2o/a Xt1/y vdd vdd CMOSP w=1.8u l=0.18u
+  ad=3.726p pd=11.34u as=0 ps=0
M1181 vdd Xt0/y X2o/a vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1182 X2a/a_15_9# Xt0/y X2o/a Gnd CMOSN w=2.7u l=0.18u
+  ad=3.402p pd=7.92u as=2.187p ps=7.02u
M1183 X2a/a_31_9# Xt1/y X2a/a_15_9# Gnd CMOSN w=2.7u l=0.18u
+  ad=3.402p pd=7.92u as=0 ps=0
M1184 gnd c0 X2a/a_31_9# Gnd CMOSN w=2.7u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1185 vdd c0 X2o/a vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1186 gnd b3 Xp3/a_63_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=2.268p ps=6.12u
M1187 Xp3/a_52_108# b3 Xs3/b vdd CMOSP w=3.6u l=0.18u
+  ad=10.368001p pd=27.360003u as=4.536p ps=9.72u
M1188 Xp3/a_31_9# b3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1189 Xp3/a_95_9# Xp3/a_31_9# gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1190 Xs3/b a3 Xp3/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1191 vdd a3 Xp3/a_4_9# vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=1.458p ps=5.22u
M1192 Xs3/b Xp3/a_4_9# Xp3/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1193 gnd a3 Xp3/a_4_9# Gnd CMOSN w=0.9u l=0.18u
+  ad=0 pd=0 as=0.729p ps=3.42u
M1194 Xp3/a_52_108# Xp3/a_4_9# vdd vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1195 Xp3/a_31_9# b3 gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1196 vdd Xp3/a_31_9# Xp3/a_52_108# vdd CMOSP w=3.6u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1197 Xp3/a_63_9# a3 Xs3/b Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1198 X4o/d Xg2/y vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=1.134p ps=3.06u
M1199 vdd Xt3/y X4o/d vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1200 X4d/a_15_9# Xt3/y X4o/d Gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1201 gnd Xg2/y X4d/a_15_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=1.134p ps=3.06u
M1202 X3o/c Xg1/y vdd vdd CMOSP w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1203 vdd Xt2/y X3o/c vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1204 X3c/a_15_9# Xt2/y X3o/c Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1205 gnd Xg1/y X3c/a_15_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1206 X2o/b Xg0/y vdd vdd CMOSP w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1207 vdd Xt1/y X2o/b vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1208 X2b/a_15_9# Xt1/y X2o/b Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1209 gnd Xg0/y X2b/a_15_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1210 X1o/a c0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1211 vdd Xt0/y X1o/a vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1212 X1a/a_15_9# Xt0/y X1o/a Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1213 gnd c0 X1a/a_15_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1214 Xg0/a b0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1215 vdd a0 Xg0/a vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1216 Xgb0/a_15_9# a0 Xg0/a Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1217 gnd b0 Xgb0/a_15_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1218 Xg1/a b1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1219 vdd a1 Xg1/a vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1220 Xgb1/a_15_9# a1 Xg1/a Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1221 gnd b1 Xgb1/a_15_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1222 Xg3/a b3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1223 vdd a3 Xg3/a vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1224 Xgb3/a_15_9# a3 Xg3/a Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1225 gnd b3 Xgb3/a_15_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1226 Xg2/a b2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1227 vdd a2 Xg2/a vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1228 Xgb2/a_15_9# a2 Xg2/a Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1229 gnd b2 Xgb2/a_15_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1230 Xg0/y Xg0/a vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=1.458p ps=5.22u
M1231 Xg0/y Xg0/a gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
M1232 Xg1/y Xg1/a vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1233 Xg1/y Xg1/a gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1234 Xg2/y Xg2/a vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1235 Xg2/y Xg2/a gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1236 Xg3/y Xg3/a vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=0 ps=0
M1237 Xg3/y Xg3/a gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0 ps=0
M1238 vdd X4o/a c4 vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=5.994p ps=24.12u
M1239 c4 X4o/a vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1240 gnd Xg3/a X4o/a_63_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=0 pd=0 as=2.835p ps=7.02u
M1241 vdd Xg3/a c4 vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1242 X4o/a_95_9# Xg3/a gnd Gnd CMOSN w=2.25u l=0.18u
+  ad=2.835p pd=7.02u as=0 ps=0
M1243 vdd X4o/b c4 vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1244 c4 X4o/d vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1245 X4o/a_111_9# X4o/d X4o/a_95_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=2.835p pd=7.02u as=0 ps=0
M1246 c4 X4o/c vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1247 X4o/a_15_9# X4o/a c4 Gnd CMOSN w=2.25u l=0.18u
+  ad=2.835p pd=7.02u as=3.645p ps=12.240001u
M1248 X4o/a_127_9# X4o/c X4o/a_111_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=2.835p pd=7.02u as=0 ps=0
M1249 vdd X4o/c c4 vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1250 X4o/a_31_9# X4o/b X4o/a_15_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=2.835p pd=7.02u as=0 ps=0
M1251 vdd X4o/d c4 vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1252 X4o/a_143_9# X4o/b X4o/a_127_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=2.835p pd=7.02u as=0 ps=0
M1253 X4o/a_47_9# X4o/c X4o/a_31_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=2.835p pd=7.02u as=0 ps=0
M1254 c4 X4o/b vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1255 c4 X4o/a X4o/a_143_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1256 X4o/a_63_9# X4o/d X4o/a_47_9# Gnd CMOSN w=2.25u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1257 c4 Xg3/a vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1258 vdd X3o/a Xs3/a vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=4.860001p ps=19.800001u
M1259 X3o/a_79_9# Xg2/a gnd Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1260 vdd Xg2/a Xs3/a vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1261 X3o/a_95_9# X3o/c X3o/a_79_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1262 Xs3/a Xg2/a vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1263 X3o/a_111_9# X3o/b X3o/a_95_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1264 Xs3/a X3o/a vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1265 X3o/a_15_9# X3o/a Xs3/a Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=2.916p ps=10.440001u
M1266 Xs3/a X3o/a X3o/a_111_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1267 vdd X3o/c Xs3/a vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1268 X3o/a_31_9# X3o/b X3o/a_15_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1269 vdd X3o/b Xs3/a vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1270 X3o/a_47_9# X3o/c X3o/a_31_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=0 ps=0
M1271 Xs3/a X3o/b vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1272 gnd Xg2/a X3o/a_47_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1273 Xs3/a X3o/c vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1274 Xs2/a X2o/b vdd vdd CMOSP w=1.8u l=0.18u
+  ad=3.726p pd=11.34u as=0 ps=0
M1275 vdd X2o/a Xs2/a vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1276 X2o/a_15_9# X2o/a Xs2/a Gnd CMOSN w=2.7u l=0.18u
+  ad=3.402p pd=7.92u as=2.187p ps=7.02u
M1277 X2o/a_31_9# X2o/b X2o/a_15_9# Gnd CMOSN w=2.7u l=0.18u
+  ad=3.402p pd=7.92u as=0 ps=0
M1278 gnd Xg1/a X2o/a_31_9# Gnd CMOSN w=2.7u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1279 vdd Xg1/a Xs2/a vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1280 Xs1/a Xg0/a vdd vdd CMOSP w=1.8u l=0.18u
+  ad=2.916p pd=10.440001u as=0 ps=0
M1281 vdd X1o/a Xs1/a vdd CMOSP w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
M1282 X1o/a_15_9# X1o/a Xs1/a Gnd CMOSN w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=1.458p ps=5.22u
M1283 gnd Xg0/a X1o/a_15_9# Gnd CMOSN w=1.8u l=0.18u
+  ad=0 pd=0 as=0 ps=0
C0 Xg0/a Xgb2/a_15_9# 0.006264f
C1 X1o/a vdd 0.451765f
C2 c0 s1 0.003096f
C3 Xs0/a_52_108# Xt2/y 0.013381f
C4 Xp1/a_95_9# Xg0/a 0.006264f
C5 Xs0/b Xg0/y 0.024651f
C6 Xs2/b X2o/a 0.024278f
C7 X3o/a Xs3/b 0.011495f
C8 Xp1/a_31_9# a1 0.017638f
C9 Xp1/a_63_9# gnd 3.97e-19
C10 Xs1/a_4_9# vdd 0.354374f
C11 Xt3/y X4c/a_15_9# 0.006551f
C12 c0 Xp3/a_52_108# 6.01e-20
C13 Xs0/a_31_9# Xs3/b 0.001145f
C14 Xg0/y X1o/a_15_9# 1.96e-20
C15 Xg2/a Xs1/a 0.004142f
C16 Xg1/y X2o/b 0.002795f
C17 Xg0/y Xg1/y 0.004345f
C18 Xg2/a Xg2/y 2.889247f
C19 Xt2/y Xs3/a_52_108# 0.013381f
C20 X4o/d gnd 0.057393f
C21 Xs1/b Xs1/a 0.524353f
C22 Xs2/b X1o/a 0.023522f
C23 Xt3/y X2o/a_31_9# 0.006551f
C24 X3o/b X3c/a_15_9# 0.006267f
C25 Xs1/b Xg2/y 0.004814f
C26 Xp2/a_4_9# gnd 0.056255f
C27 X4c/a_31_9# X4o/c 0.010334f
C28 Xs2/a_4_9# Xg2/y 0.004263f
C29 Xt3/a vdd 0.48218f
C30 Xt0/a Xg0/y 0.032775f
C31 Xs0/a_95_9# Xg0/a 0.006264f
C32 Xt0/y Xg1/a 0.013212f
C33 Xs3/a_31_9# Xs3/b 0.259896f
C34 Xs0/a_63_9# gnd 3.97e-19
C35 Xnr2/a_15_108# vdd 3.17e-19
C36 Xs1/a_4_9# Xs2/b 0.001494f
C37 gnd X3o/a_111_9# 3.97e-19
C38 Xg0/a b3 0.002241f
C39 b1 Xg1/a 0.020326f
C40 gnd a3 0.005726f
C41 X3o/b Xg3/a 7.19e-19
C42 X4o/c vdd 0.788812f
C43 X4o/a c4 0.312766f
C44 Xp1/a_4_9# Xg0/a 9.64e-19
C45 Xp1/a_31_9# gnd 0.056859f
C46 X3a/a_111_9# X3o/a 2.86e-20
C47 Xt3/y X3o/c 0.008959f
C48 s0 Xg2/y 0.005955f
C49 Xs1/a_31_9# Xg2/a 0.002064f
C50 Xt2/y Xg1/a 0.002067f
C51 Xs3/a_63_9# gnd 3.97e-19
C52 Xt1/y vdd 2.583109f
C53 Xt3/a Xs2/b 0.004355f
C54 Xs1/a_31_9# Xs1/b 0.259896f
C55 b3 Xg3/y 0.00266f
C56 Xp3/a_31_9# Xg3/a 3.55e-19
C57 Xp3/a_52_108# a3 0.004036f
C58 Xp3/a_4_9# b3 0.312768f
C59 Xt3/y Xs3/a 0.058602f
C60 X3o/a gnd 0.145431f
C61 Xs2/a_52_108# Xg1/y 0.00531f
C62 s3 Xg2/y 0.005978f
C63 s2 vdd 0.256102f
C64 Xs0/a_4_9# Xg0/a 0.00205f
C65 Xs0/a_31_9# gnd 0.056859f
C66 Xt1/y Xs2/b 0.021987f
C67 gnd X3o/a_47_9# 3.97e-19
C68 Xg0/a Xgb3/a_15_9# 0.006264f
C69 X3o/c Xg1/y 0.138329f
C70 c0 Xs1/a_52_108# 0.03279f
C71 Xnr3/a_15_108# Xt1/y 0.006276f
C72 Xs0/b a2 0.001363f
C73 Xs1/b X1a/a_15_9# 0.004023f
C74 X3a/a_47_9# X3o/a 7.06e-20
C75 Xt1/y b2 0.002232f
C76 Xs3/a_31_9# gnd 0.056859f
C77 X2o/a_15_9# Xs2/a 6.67e-20
C78 s2 Xs2/b 0.022726f
C79 X4a/a_127_9# X4o/a 2.86e-20
C80 Xg3/a Xs1/a 7.13e-19
C81 Xg2/a Xs2/a 0.004146f
C82 Xg1/y Xs3/a 0.010262f
C83 vdd X2o/b 0.480832f
C84 a2 Xg1/y 0.002266f
C85 Xg3/a Xg2/y 0.028797f
C86 gnd X4o/a_111_9# 3.97e-19
C87 vdd Xg0/y 1.102711f
C88 Xt1/y Xs2/a_31_9# 0.00206f
C89 c0 Xt3/y 0.466956f
C90 Xs3/b gnd 0.113718f
C91 X4b/a_15_9# Xg0/y 3.44e-20
C92 Xs2/a_4_9# Xs2/a 0.164054f
C93 Xs2/a_63_9# Xg0/y 3.44e-20
C94 Xs0/b Xp2/a_95_9# 2.29e-20
C95 Xt0/y Xg0/a 0.025078f
C96 s1 Xs3/b 0.001803f
C97 Xt1/a a1 0.189491f
C98 Xs2/a_31_9# s2 0.177045f
C99 c0 Xs0/b 0.404537f
C100 b0 Xg1/a 1.92e-19
C101 Xg0/a b1 0.002237f
C102 Xs2/b X2o/b 0.035253f
C103 gnd a1 0.029053f
C104 Xs2/b Xg0/y 1.683397f
C105 Xp2/a_31_9# Xg2/y 0.004263f
C106 Xp3/a_52_108# Xs3/b 0.291639f
C107 Xt0/y Xg3/y 0.001504f
C108 Xs0/a_52_108# Xg2/y 0.013381f
C109 Xt2/y Xg0/a 0.003842f
C110 Xs1/a_31_9# Xg3/a 3.55e-19
C111 c0 Xg1/y 2.178756f
C112 Xt3/y X4o/d 0.165544f
C113 Xt2/a gnd 0.058734f
C114 Xs0/b Xp1/a_63_9# 2.29e-20
C115 Xt0/y Xp3/a_4_9# 0.001463f
C116 X4a/a_63_9# X4o/a 2.86e-20
C117 b2 Xg0/y 0.306691f
C118 gnd X4o/a_47_9# 3.97e-19
C119 Xs0/a_63_9# Xt3/y 0.006551f
C120 Xp3/a_31_9# Xg1/a 0.028627f
C121 Xt3/y X3o/a_111_9# 0.006551f
C122 X3a/a_111_9# gnd 3.97e-19
C123 Xp0/a_52_108# Xg1/a 0.039896f
C124 Xt3/y a3 0.013763f
C125 Xs2/a_31_9# Xg0/y 0.002097f
C126 Xt2/y Xg3/y 0.003713f
C127 Xs3/a_52_108# Xg2/y 0.013435f
C128 Xs2/a_52_108# vdd 0.224852f
C129 Xt3/a b3 0.308635f
C130 Xs0/b Xp2/a_4_9# 3.57e-19
C131 Xt2/y Xp3/a_4_9# 0.004267f
C132 X4o/a X4o/b 1.00698f
C133 Xt1/a gnd 0.058734f
C134 Xt1/y Xp2/a_52_108# 0.013381f
C135 Xs3/a_63_9# Xt3/y 0.006551f
C136 a0 a1 0.01305f
C137 Xg0/a Xgb1/a_15_9# 0.006264f
C138 Xs2/b X2o/a_31_9# 1.35e-20
C139 X4o/d Xg1/y 3.84e-19
C140 X3o/c vdd 0.761482f
C141 Xp2/a_4_9# Xg1/y 0.002081f
C142 X2a/a_15_9# gnd 3.97e-19
C143 Xs0/b a3 9.09e-19
C144 X4a/a_143_9# gnd 3.97e-19
C145 Xt1/y b3 0.002237f
C146 s1 gnd 0.110251f
C147 Xt3/y X3o/a 0.085112f
C148 Xs2/a_52_108# Xs2/b 0.003838f
C149 Xs0/b Xp1/a_31_9# 3.55e-19
C150 Xt0/y X2o/a 0.161307f
C151 Xg1/a Xs1/a 0.012827f
C152 Xg3/a Xs2/a 7.16e-19
C153 vdd Xs3/a 1.049948f
C154 Xt0/y X4o/b 1.92e-19
C155 Xt1/y Xp1/a_4_9# 0.002452f
C156 Xgb2/a_15_9# Xg0/y 1.15e-20
C157 a3 Xg1/y 0.002266f
C158 Xg1/a Xg2/y 0.002063f
C159 a2 vdd 0.690936f
C160 Xt0/y Xp0/a_31_9# 6.24e-19
C161 Xs0/a_31_9# Xt3/y 0.007752f
C162 Xp3/a_63_9# Xg0/a 0.006264f
C163 Xp1/a_95_9# Xg0/y 1.15e-20
C164 Xt3/y X3o/a_47_9# 0.006551f
C165 Xp1/a_31_9# Xg1/y 0.002081f
C166 Xs1/b Xg2/a 0.035131f
C167 X3a/a_47_9# gnd 3.97e-19
C168 Xs2/a_4_9# Xg2/a 0.002064f
C169 Xp0/a_95_9# gnd 3.97e-19
C170 Xt2/y X2o/a 0.010221f
C171 Xt0/y X1o/a 0.17595f
C172 Xt2/y X4o/b 0.084586f
C173 Xs3/a_31_9# Xt3/y 0.007752f
C174 Xs2/a_31_9# Xs2/a_52_108# 0.004045f
C175 Xs0/a_31_9# Xs0/b 0.259896f
C176 b0 Xg0/a 0.435204f
C177 a0 gnd 0.04121f
C178 Xt0/y Xs1/a_4_9# 0.001602f
C179 Xs0/a_4_9# Xt1/y 0.00206f
C180 X3o/a Xg1/y 0.010112f
C181 Xs2/b a2 0.16166f
C182 X4a/a_95_9# gnd 3.97e-19
C183 Xs0/a_95_9# Xg0/y 1.15e-20
C184 Xs1/a_31_9# Xg1/a 0.028627f
C185 Xt3/y Xs3/b 0.015512f
C186 Xs0/a_31_9# Xg1/y 0.002074f
C187 s0 Xg2/a 0.005955f
C188 Xt2/y X1o/a 0.00798f
C189 X4o/a X4o/c 0.038428f
C190 c0 vdd 1.905056f
C191 Xg2/y c4 1.92e-19
C192 s0 Xs1/b 0.007404f
C193 Xt1/y X4o/a 0.065525f
C194 b3 Xg0/y 0.002274f
C195 a2 b2 0.729311f
C196 Xt0/y Xt3/a 0.011881f
C197 Xs1/a_4_9# Xt2/y 0.004267f
C198 Xt1/y Xs3/a_4_9# 0.002069f
C199 Xp3/a_31_9# Xg0/a 0.002062f
C200 Xp1/a_4_9# Xg0/y 9.7e-19
C201 X2a/a_31_9# X2o/a 0.008594f
C202 Xs3/a_95_9# Xg0/y 3.44e-20
C203 Xs3/a_31_9# Xg1/y 0.002074f
C204 Xp0/a_4_9# gnd 0.056255f
C205 Xs0/b Xs3/b 5.57e-19
C206 X4o/a X4b/a_111_9# 5.73e-21
C207 c0 Xs2/b 0.0095f
C208 Xt2/y Xt3/a 0.00482f
C209 gnd X4o/a_127_9# 3.97e-19
C210 Xgb0/a_15_9# Xg0/a 0.00547f
C211 Xs3/b Xg1/y 0.013355f
C212 X4o/d vdd 0.797411f
C213 Xt0/y Xt1/y 1.217263f
C214 X4o/b X4o/a_15_9# 0.00223f
C215 Xp2/a_4_9# vdd 0.354395f
C216 Xp3/a_31_9# Xp3/a_4_9# 0.175543f
C217 Xs0/b a1 0.306435f
C218 X4a/a_31_9# gnd 3.97e-19
C219 Xs1/b Xp2/a_63_9# 0.006276f
C220 Xs0/a_4_9# Xg0/y 0.002063f
C221 Xt1/y b1 0.002618f
C222 Xt3/y X3a/a_111_9# 0.006551f
C223 Xt2/y X4o/c 0.053674f
C224 Xg0/y X3o/a_79_9# 3.44e-20
C225 Xg0/a Xs1/a 0.125167f
C226 Xg1/a Xs2/a 0.06308f
C227 Xt2/a Xs0/b 7e-19
C228 Xgb3/a_15_9# Xg0/y 1.15e-20
C229 a1 Xg1/y 0.006154f
C230 Xg0/a Xg2/y 0.002062f
C231 Xg3/a Xg2/a 0.024746f
C232 a3 vdd 0.68876f
C233 Xt0/y s2 9.04e-19
C234 c0 Xs2/a_31_9# 0.001624f
C235 Xt1/y Xt2/y 2.008852f
C236 Xs1/a_52_108# s1 0.291639f
C237 Xp1/a_52_108# Xg2/a 0.039896f
C238 X4o/a Xg0/y 0.017141f
C239 Xs1/b Xg3/a 0.004949f
C240 Xp1/a_31_9# vdd 0.328787f
C241 Xs3/a_4_9# Xg0/y 9.75e-19
C242 Xt2/a Xg1/y 0.002093f
C243 Xs2/a_4_9# Xg3/a 3.55e-19
C244 Xp2/a_4_9# Xs2/b 0.353743f
C245 Xp0/a_31_9# b0 0.259896f
C246 Xp0/a_4_9# a0 0.164705f
C247 Xt3/y gnd 0.652593f
C248 Xt3/y X2a/a_15_9# 0.006551f
C249 X4o/a X4b/a_47_9# 5.73e-21
C250 Xp1/a_52_108# Xs1/b 0.291639f
C251 Xt3/y X4a/a_143_9# 0.006551f
C252 Xg2/y Xg3/y 0.003709f
C253 s1 Xt3/y 0.013102f
C254 Xt2/y s2 0.006339f
C255 Xt1/a Xs0/b 7.03e-19
C256 Xp3/a_4_9# Xg2/y 0.004263f
C257 Xs2/b a3 0.014485f
C258 Xp2/a_31_9# Xg2/a 0.002064f
C259 Xp2/a_52_108# a2 0.004036f
C260 Xp2/a_4_9# b2 0.304056f
C261 X3o/a vdd 1.138425f
C262 X3b/a_31_9# X3o/b 0.013177f
C263 Xt0/y X2o/b 0.039146f
C264 Xs0/b gnd 0.28792f
C265 Xs1/b Xp2/a_31_9# 0.00426f
C266 Xt0/y Xg0/y 0.034307f
C267 X4o/a X4c/a_15_9# 5.73e-21
C268 Xt1/a Xg1/y 0.032242f
C269 s0 Xg3/a 2.33e-20
C270 Xs0/a_52_108# Xg2/a 0.013381f
C271 Xs0/a_31_9# vdd 0.328787f
C272 Xt3/y X3a/a_47_9# 0.006551f
C273 Xg0/y X3o/a_15_9# 1.31e-20
C274 gnd X1o/a_15_9# 3.97e-19
C275 Xp0/a_31_9# Xp0/a_52_108# 0.004045f
C276 b1 Xg0/y 0.306704f
C277 a3 b2 3.38e-19
C278 gnd Xg1/y 0.058592f
C279 X4o/c X4o/a_15_9# 0.008117f
C280 Xt2/y X2o/b 0.00798f
C281 X3o/a Xs2/b 1.92e-19
C282 s1 Xg1/y 0.001523f
C283 s3 Xg3/a 2.33e-20
C284 Xt2/y Xg0/y 0.092777f
C285 Xs3/a_31_9# vdd 0.328787f
C286 Xt0/a gnd 0.058734f
C287 Xp0/a_95_9# Xs0/b 4.58e-20
C288 Xs0/a_31_9# Xs2/b 0.002608f
C289 Xt3/y X4a/a_95_9# 0.006551f
C290 X2o/a Xs1/a 1.92e-19
C291 X1a/a_15_9# Xg0/a 0.004027f
C292 Xp3/a_52_108# Xg1/y 0.006283f
C293 X2o/a Xg2/y 0.010209f
C294 Xs3/b vdd 0.712666f
C295 Xs0/a_52_108# s0 0.291639f
C296 X4o/b Xg2/y 0.021176f
C297 Xs0/b a0 0.156491f
C298 c0 b3 3.38e-19
C299 Xs3/a_4_9# X3o/c 0.0087f
C300 X3o/a_79_9# Xs3/a 2.86e-20
C301 Xt1/y X3o/b 0.049576f
C302 X1o/a Xs1/a 0.217771f
C303 Xgb1/a_15_9# Xg0/y 1.15e-20
C304 X1o/a Xg2/y 0.007972f
C305 Xg1/a Xg2/a 0.013279f
C306 a1 vdd 0.654596f
C307 X2a/a_31_9# Xg0/y 0.004944f
C308 X4o/a Xs3/a 1.92e-19
C309 Xs1/b Xg1/a 0.017601f
C310 Xs2/b Xs3/b 0.003387f
C311 X4b/a_79_9# gnd 3.97e-19
C312 Xs3/a_4_9# Xs3/a 0.193413f
C313 Xs1/a_4_9# Xs1/a 0.19341f
C314 Xs2/a_4_9# Xg1/a 0.0087f
C315 Xs1/a_4_9# Xg2/y 0.004263f
C316 Xp2/a_4_9# Xp2/a_52_108# 0.003846f
C317 Xt2/a vdd 0.478818f
C318 Xt0/y X3o/c 0.022191f
C319 Xt1/y Xp3/a_31_9# 0.00206f
C320 Xt0/a a0 0.183299f
C321 Xt3/y X4a/a_31_9# 0.013517f
C322 Xp0/a_4_9# Xs0/b 0.35298f
C323 X3o/c X3o/a_15_9# 0.005476f
C324 Xt2/y Xs2/a_52_108# 0.013381f
C325 Xs3/a_52_108# s3 0.291639f
C326 Xp3/a_63_9# Xg0/y 1.15e-20
C327 Xs0/a_4_9# c0 0.167725f
C328 X3a/a_79_9# Xg0/y 3.44e-20
C329 X4c/a_31_9# gnd 3.97e-19
C330 Xt3/a Xg2/y 0.00482f
C331 Xt0/y Xs3/a 0.026343f
C332 Xt0/y a2 0.338156f
C333 s0 Xg1/a 0.005888f
C334 Xs2/a_31_9# Xs3/b 0.002286f
C335 Xnr2/a_15_108# Xg2/y 0.006299f
C336 Xs0/a_52_108# Xg3/a 5.35e-20
C337 Xt2/y X3o/c 0.194773f
C338 Xt1/a vdd 0.478818f
C339 c0 X4o/a 0.53746f
C340 b0 Xg0/y 0.025897f
C341 b1 a2 3.38e-19
C342 a3 b3 0.72513f
C343 Xt0/a Xp0/a_4_9# 1.92e-19
C344 c0 Xs3/a_4_9# 0.001621f
C345 Xs1/a_31_9# Xs1/a_4_9# 0.175543f
C346 X4o/c Xg2/y 0.009351f
C347 X3o/b Xg0/y 0.146996f
C348 X4a/a_111_9# Xg0/y 0.003784f
C349 Xt1/y Xs1/a 0.004133f
C350 Xt2/y Xs3/a 0.02654f
C351 X4b/a_15_9# gnd 3.97e-19
C352 Xt2/y a2 0.002616f
C353 Xs1/a_52_108# Xg1/y 0.00531f
C354 Xs3/a_52_108# Xg3/a 5.35e-20
C355 Xt1/y Xg2/y 0.016405f
C356 Xs2/a_63_9# gnd 3.97e-19
C357 s1 vdd 0.256102f
C358 Xt2/a b2 0.233401f
C359 Xp1/a_31_9# Xp1/a_4_9# 0.175543f
C360 Xt3/y Xs0/b 0.056946f
C361 X2o/a Xs2/a 0.173415f
C362 Xp3/a_31_9# Xg0/y 0.002077f
C363 X1a/a_15_9# X1o/a 0.008974f
C364 Xp3/a_52_108# vdd 0.224852f
C365 Xt0/y c0 0.235955f
C366 Xt3/y X1o/a_15_9# 0.006551f
C367 X3a/a_15_9# Xg0/y 3.44e-20
C368 Xs2/b gnd 0.11374f
C369 Xs2/b X2a/a_15_9# 1.72e-20
C370 s2 Xg2/y 0.005955f
C371 Xt3/y Xg1/y 0.016365f
C372 Xs1/b Xp3/a_95_9# 0.006259f
C373 X4o/a X4o/d 0.039115f
C374 Xs0/a_4_9# a3 1.92e-19
C375 X4b/a_95_9# X4o/b 0.006282f
C376 s1 Xs2/b 0.002999f
C377 Xg0/a Xg2/a 0.004843f
C378 Xg1/a Xg3/a 0.01265f
C379 gnd b2 0.006933f
C380 a0 vdd 0.654596f
C381 Xt1/y Xs1/a_31_9# 0.00206f
C382 c0 Xt2/y 0.514589f
C383 Xs1/b Xg0/a 1.610582f
C384 X4a/a_47_9# Xg0/y 0.002432f
C385 Xs0/b Xg1/y 0.001146f
C386 Xs1/a_63_9# Xg0/y 3.44e-20
C387 Xs2/a_31_9# gnd 0.056859f
C388 Xg0/y Xs1/a 0.021452f
C389 Xg2/y X2o/b 0.007972f
C390 Xt0/y Xp2/a_4_9# 0.003205f
C391 Xg2/a Xg3/y 0.001511f
C392 Xg0/y Xg2/y 0.003751f
C393 Xp3/a_4_9# Xg2/a 0.002064f
C394 Xs3/b b3 0.088545f
C395 Xs0/a_31_9# Xs0/a_4_9# 0.175543f
C396 Xp2/a_31_9# Xg1/a 0.028631f
C397 Xs1/b Xg3/y 0.003707f
C398 X3o/b X3o/c 0.578972f
C399 Xp0/a_4_9# vdd 0.354395f
C400 Xs1/b Xp3/a_4_9# 0.004248f
C401 Xt0/y a3 0.337872f
C402 s0 Xg0/a 0.007418f
C403 X4b/a_31_9# X4o/b 0.005067f
C404 Xt2/y X4o/d 1.92e-19
C405 Xs3/a_4_9# X3o/a 1.92e-19
C406 Xt3/y X4b/a_79_9# 0.006551f
C407 Xt2/y Xp2/a_4_9# 0.004652f
C408 Xg3/a c4 0.498633f
C409 Xt0/y Xp1/a_31_9# 6.24e-19
C410 X3o/b Xs3/a 0.050673f
C411 gnd Xgb2/a_15_9# 3.97e-19
C412 X3b/a_15_9# Xg0/y 0.008254f
C413 X2o/a X2b/a_15_9# 1.39e-20
C414 Xt1/y Xs2/a 0.004325f
C415 Xp1/a_31_9# b1 0.259896f
C416 Xp1/a_4_9# a1 0.163292f
C417 Xp1/a_95_9# gnd 3.97e-19
C418 Xs1/a_31_9# Xg0/y 0.002085f
C419 Xt2/y a3 0.002215f
C420 Xs1/a_52_108# vdd 0.224852f
C421 Xt3/y X4c/a_31_9# 0.006551f
C422 Xs0/a_4_9# Xs3/b 0.078796f
C423 Xt0/y X3o/a 0.32631f
C424 Xs3/a_31_9# Xs3/a_4_9# 0.175543f
C425 X2o/a Xg2/a 0.003592f
C426 Xt0/y Xs0/a_31_9# 6.24e-19
C427 Xp2/a_63_9# Xg0/a 0.006264f
C428 s2 Xs2/a 0.146347f
C429 Xs2/a_52_108# Xg2/y 0.013381f
C430 Xt3/y vdd 1.486008f
C431 Xs1/b X2o/a 1.92e-19
C432 X4o/a Xs3/b 1.92e-19
C433 Xs2/a_4_9# X2o/a 1.92e-19
C434 Xs3/a_4_9# Xs3/b 0.314415f
C435 Xs0/a_95_9# gnd 3.97e-19
C436 c0 X3o/b 0.027088f
C437 Xt3/y X4b/a_15_9# 0.006551f
C438 Xt2/y X3o/a 0.107448f
C439 Xs2/a_63_9# Xt3/y 0.006551f
C440 Xt1/a Xp1/a_4_9# 1.92e-19
C441 X1a/a_15_9# Xg0/y 7.36e-21
C442 X4o/d X4o/a_15_9# 0.002156f
C443 Xg0/a Xg3/a 0.004616f
C444 X1o/a Xg2/a 0.003588f
C445 X3o/c Xg2/y 0.007443f
C446 gnd b3 0.006933f
C447 Xt0/y Xs3/a_31_9# 6.24e-19
C448 Xs0/a_31_9# Xt2/y 0.004267f
C449 Xs1/b X1o/a 0.081933f
C450 Xp1/a_4_9# gnd 0.056255f
C451 Xs0/b vdd 0.641459f
C452 Xs1/a_4_9# Xg2/a 0.002064f
C453 Xs3/a_95_9# gnd 3.97e-19
C454 Xt3/y Xs2/b 0.014533f
C455 X2o/b Xs2/a 0.086338f
C456 Xt0/y Xs3/b 2.144266f
C457 Xg0/y Xs2/a 0.024311f
C458 Xg2/y Xs3/a 0.008687f
C459 Xs1/a_4_9# Xs1/b 0.30616f
C460 a2 Xg2/y 0.003618f
C461 Xg3/a Xg3/y 0.182477f
C462 vdd Xg1/y 0.988153f
C463 Xt2/y Xs3/a_31_9# 0.004267f
C464 Xp3/a_4_9# Xg3/a 3.55e-19
C465 Xp3/a_52_108# b3 0.003838f
C466 Xp2/a_31_9# Xg0/a 0.002062f
C467 Xt3/a Xg2/a 0.00482f
C468 Xt0/y a1 0.003653f
C469 Xs0/b Xs2/b 0.012878f
C470 s0 X1o/a 0.029744f
C471 Xnr2/a_15_108# Xg2/a 0.006276f
C472 Xt2/y Xs3/b 0.092898f
C473 Xs0/a_4_9# gnd 0.056255f
C474 Xt0/a vdd 0.467704f
C475 Xt3/a Xs1/b 0.006494f
C476 Xs2/a_31_9# Xt3/y 0.007752f
C477 gnd X3o/a_79_9# 3.97e-19
C478 gnd Xgb3/a_15_9# 3.97e-19
C479 a1 b1 0.713992f
C480 Xt0/y Xt2/a 0.012913f
C481 Xs2/b Xg1/y 0.002656f
C482 Xs0/b b2 0.001354f
C483 c0 Xs1/a 0.024978f
C484 X4o/a gnd 0.171202f
C485 X3a/a_79_9# X3o/a 2.86e-20
C486 Xnr3/a_15_108# Xg1/y 2.29e-20
C487 Xt1/y Xg2/a 2.712573f
C488 c0 Xg2/y 0.004485f
C489 Xs3/a_4_9# gnd 0.056255f
C490 X2o/a_31_9# Xs2/a 0.008594f
C491 Xs0/a_4_9# Xp3/a_52_108# 0.029456f
C492 X4a/a_143_9# X4o/a 2.86e-20
C493 Xt1/y Xs1/b 0.020148f
C494 b2 Xg1/y 0.002264f
C495 Xt1/y Xs2/a_4_9# 0.00206f
C496 Xt2/a Xt2/y 0.296337f
C497 X2o/a Xg3/a 3.79e-19
C498 Xp3/a_31_9# a3 0.017638f
C499 Xt1/a Xt0/y 0.01332f
C500 X4o/b Xg3/a 0.019296f
C501 Xs2/a_52_108# Xs2/a 0.004036f
C502 Xs2/a_95_9# Xg0/y 3.44e-20
C503 Xs2/a_31_9# Xg1/y 0.002074f
C504 s2 Xg2/a 0.005955f
C505 X3o/a X3o/b 0.674429f
C506 Xt0/y gnd 0.062045f
C507 Xt1/a b1 0.233404f
C508 X2b/a_15_9# X2o/b 0.010225f
C509 gnd X3o/a_15_9# 3.97e-19
C510 Xs2/a_4_9# s2 0.342572f
C511 Xgb1/a_15_9# a1 0.006276f
C512 Xg0/a Xg1/a 0.00374f
C513 X2b/a_15_9# Xg0/y 1.96e-20
C514 X1o/a Xg3/a 3.71e-19
C515 X4o/d Xg2/y 0.14119f
C516 gnd b1 0.006933f
C517 c0 Xs1/a_31_9# 0.001624f
C518 Xt0/y s1 9.04e-19
C519 s0 Xt1/y 0.005955f
C520 Xp2/a_4_9# Xg2/y 0.004263f
C521 Xs0/b Xgb2/a_15_9# 2.29e-20
C522 Xs1/a_4_9# Xg3/a 3.55e-19
C523 Xt2/y gnd 0.065434f
C524 X2o/a_15_9# X2o/b 0.002782f
C525 Xs0/b Xp1/a_95_9# 2.29e-20
C526 X4a/a_95_9# X4o/a 2.86e-20
C527 Xg0/y X2o/a_15_9# 0.005844f
C528 Xg2/a X2o/b 0.003588f
C529 Xg1/a Xg3/y 0.001503f
C530 a3 Xg2/y 0.002213f
C531 Xg2/a Xg0/y 0.004371f
C532 gnd X4o/a_63_9# 3.97e-19
C533 Xs0/a_95_9# Xt3/y 0.006551f
C534 s1 Xt2/y 0.005955f
C535 Xt1/y s3 0.00617f
C536 Xp3/a_4_9# Xg1/a 0.002566f
C537 Xs1/b Xg0/y 0.025049f
C538 Xs2/a_4_9# X2o/b 1.92e-19
C539 X3o/b Xs3/b 0.02369f
C540 Xt3/y b3 0.015434f
C541 Xs2/a_4_9# Xg0/y 9.73e-19
C542 Xt3/a Xg3/a 6.91e-19
C543 Xt0/y a0 0.002018f
C544 Xs0/a_52_108# X1o/a 0.039896f
C545 Xt2/y Xp3/a_52_108# 0.013381f
C546 Xs3/a_95_9# Xt3/y 0.006551f
C547 gnd Xgb1/a_15_9# 3.97e-19
C548 Xp2/a_52_108# Xg1/y 0.006283f
C549 X3o/a Xg2/y 0.00868f
C550 X4o/c Xg3/a 0.018959f
C551 X2a/a_31_9# gnd 3.97e-19
C552 Xs2/b vdd 0.641494f
C553 Xp3/a_31_9# Xs3/b 0.17819f
C554 Xs0/b b3 0.013956f
C555 c0 Xs2/a 0.032193f
C556 X4o/b X4d/a_15_9# 0.006276f
C557 s0 Xg0/y 0.003021f
C558 Xs0/a_31_9# Xg2/y 0.004263f
C559 Xt1/y Xg3/a 0.027116f
C560 Xnr3/a_15_108# vdd 3.17e-19
C561 Xs0/b Xp1/a_4_9# 3.67e-19
C562 X4a/a_31_9# X4o/a 4.08e-20
C563 Xt1/y Xp1/a_52_108# 0.013435f
C564 b3 Xg1/y 0.002266f
C565 gnd X4o/a_15_9# 3.97e-19
C566 b2 vdd 0.741098f
C567 Xt0/y Xp0/a_4_9# 0.003888f
C568 Xs0/a_4_9# Xt3/y 0.007756f
C569 Xp3/a_95_9# Xg0/a 0.006264f
C570 X2o/a Xg1/a 0.021891f
C571 Xp3/a_63_9# gnd 3.97e-19
C572 Xt3/y X3o/a_79_9# 0.006551f
C573 Xp1/a_4_9# Xg1/y 0.002081f
C574 X3a/a_79_9# gnd 3.97e-19
C575 X3o/a X3b/a_15_9# 2.86e-20
C576 s3 Xg0/y 0.003065f
C577 s2 Xg3/a 2.33e-20
C578 Xs2/a_52_108# Xg2/a 0.013381f
C579 Xs3/a_31_9# Xg2/y 0.004271f
C580 Xs2/a_31_9# vdd 0.328787f
C581 Xt1/y Xp2/a_31_9# 0.00206f
C582 Xt3/y X4o/a 0.172551f
C583 Xs3/b Xs1/a 0.011979f
C584 Xs3/a_4_9# Xt3/y 0.007756f
C585 Xs2/a_4_9# Xs2/a_52_108# 0.003846f
C586 Xs0/a_4_9# Xs0/b 0.30515f
C587 X1o/a Xg1/a 0.01231f
C588 X3c/a_15_9# Xg0/y 1.55e-20
C589 Xs3/b Xg2/y 0.007065f
C590 X3o/c Xg2/a 0.375724f
C591 b0 gnd 0.029199f
C592 Xs0/a_52_108# Xt1/y 0.013381f
C593 Xp2/a_63_9# Xg0/y 1.15e-20
C594 X3o/b gnd 0.06488f
C595 Xs2/b b2 0.096322f
C596 Xs0/b Xgb3/a_15_9# 2.29e-20
C597 X4a/a_111_9# gnd 3.97e-19
C598 Xs1/a_4_9# Xg1/a 0.002605f
C599 Xs0/a_4_9# Xg1/y 0.002074f
C600 Xs2/a_31_9# Xs2/b 0.259896f
C601 Xg3/a X2o/b 3.71e-19
C602 Xg2/a Xs3/a 0.059016f
C603 Xg0/a Xg3/y 0.001509f
C604 Xg3/a Xg0/y 0.003439f
C605 a2 Xg2/a 0.183717f
C606 Xs1/a_52_108# Xt2/y 0.013381f
C607 Xt1/y Xs3/a_52_108# 0.013435f
C608 Xt0/y Xt3/y 0.060565f
C609 Xp3/a_4_9# Xg0/a 0.002062f
C610 X4o/b c4 0.041765f
C611 Xp3/a_31_9# gnd 0.056859f
C612 Xs1/b a2 0.002621f
C613 Xt3/y X3o/a_15_9# 0.006551f
C614 X4o/c X4d/a_15_9# 0.006264f
C615 X4o/a Xg1/y 0.012879f
C616 X3a/a_15_9# gnd 3.97e-19
C617 Xp0/a_63_9# Xg0/a 0.006287f
C618 Xt3/a Xg1/a 0.033495f
C619 Xt2/a Xg2/y 0.034409f
C620 Xs3/a_4_9# Xg1/y 0.002074f
C621 Xs1/a_31_9# Xs3/b 0.001145f
C622 gnd X4o/a_143_9# 3.97e-19
C623 Xt2/y Xt3/y 1.076918f
C624 Xt0/y Xs0/b 0.069783f
C625 X3o/a Xs2/a 1.92e-19
C626 Xgb0/a_15_9# gnd 3.97e-19
C627 a0 b0 1.202224f
C628 Xp2/a_31_9# Xg0/y 0.002077f
C629 Xp2/a_52_108# vdd 0.224852f
C630 Xp3/a_31_9# Xp3/a_52_108# 0.004045f
C631 Xs0/b b1 0.001551f
C632 X4a/a_47_9# gnd 3.97e-19
C633 Xs1/b Xp2/a_95_9# 0.006276f
C634 Xt1/y Xg1/a 0.023536f
C635 c0 Xg2/a 0.014255f
C636 Xt0/y Xg1/y 0.023602f
C637 Xs1/a_63_9# gnd 3.97e-19
C638 Xg0/y X3o/a_95_9# 3.44e-20
C639 gnd Xs1/a 0.063955f
C640 c0 Xs1/b 0.001788f
C641 Xt2/y Xs0/b 0.00113f
C642 b1 Xg1/y 0.003586f
C643 gnd Xg2/y 0.056859f
C644 b3 vdd 0.778494f
C645 c0 Xs2/a_4_9# 0.001621f
C646 X3c/a_15_9# X3o/c 0.00547f
C647 Xt0/a Xt0/y 0.316235f
C648 Xp1/a_4_9# vdd 0.354395f
C649 s3 Xs3/a 0.146731f
C650 s1 Xs1/a 0.146347f
C651 Xp0/a_31_9# Xg0/a 0.002079f
C652 s1 Xg2/y 0.005955f
C653 Xs2/a_52_108# Xg3/a 5.35e-20
C654 Xt2/y Xg1/y 0.5933f
C655 Xp2/a_52_108# Xs2/b 0.291639f
C656 Xp0/a_52_108# a0 0.004036f
C657 Xp0/a_4_9# b0 0.306164f
C658 Xt3/y X2a/a_31_9# 0.006551f
C659 Xp1/a_63_9# Xs1/b 0.006276f
C660 X4o/a X4b/a_79_9# 5.73e-21
C661 Xs3/b Xs2/a 0.010794f
C662 Xgb0/a_15_9# a0 2.29e-20
C663 Xp3/a_52_108# Xg2/y 0.013381f
C664 X3o/c Xg3/a 7.08e-19
C665 X1o/a Xg0/a 0.226422f
C666 X4o/c c4 0.036817f
C667 c0 s0 0.158835f
C668 Xs2/b b3 0.004623f
C669 Xp2/a_4_9# Xg2/a 0.002064f
C670 X3b/a_15_9# gnd 3.97e-19
C671 Xp2/a_52_108# b2 0.003838f
C672 Xs0/b Xgb1/a_15_9# 2.29e-20
C673 Xs1/b Xp2/a_4_9# 0.00426f
C674 Xt3/y Xp3/a_63_9# 0.006551f
C675 Xs1/a_4_9# Xg0/a 1.92e-19
C676 X4o/a X4c/a_31_9# 5.73e-21
C677 Xs1/a_31_9# gnd 0.056859f
C678 Xs0/a_4_9# vdd 0.354354f
C679 Xt3/y X3a/a_79_9# 0.006551f
C680 Xg0/y X3o/a_31_9# 2.7e-20
C681 Xg3/a Xs3/a 7.83e-19
C682 Xg1/a X2o/b 0.166625f
C683 Xp0/a_4_9# Xp0/a_52_108# 0.003846f
C684 Xs0/a_63_9# Xs1/b 0.006259f
C685 b3 b2 0.01305f
C686 Xg3/a a2 1.92e-19
C687 Xg1/a Xg0/y 0.002094f
C688 a3 Xg2/a 0.002238f
C689 c0 s3 0.015762f
C690 Xs1/a_31_9# s1 0.177045f
C691 X4o/c X4o/a_31_9# 2.47e-21
C692 Xs1/b a3 0.002211f
C693 X4o/a vdd 1.270617f
C694 Xt3/a Xg0/a 0.002075f
C695 Xs3/a_4_9# vdd 0.354374f
C696 Xs0/b Xp3/a_63_9# 5.73e-21
C697 Xt3/y X3o/b 0.013033f
C698 X4o/a X4b/a_15_9# 2.86e-20
C699 Xp1/a_31_9# Xs1/b 0.181306f
C700 Xs0/a_4_9# Xs2/b 0.002601f
C701 Xt3/y X4a/a_111_9# 0.006551f
C702 X1a/a_15_9# gnd 3.97e-19
C703 X3o/a Xg2/a 0.027241f
C704 Xp2/a_31_9# a2 0.017638f
C705 Xt3/a Xg3/y 0.030128f
C706 Xs0/b b0 0.150049f
C707 Xt3/a Xp3/a_4_9# 1.92e-19
C708 Xt3/y Xp3/a_31_9# 0.007752f
C709 Xs0/a_31_9# Xg2/a 0.002064f
C710 Xt1/y Xg0/a 0.003856f
C711 c0 Xg3/a 0.002719f
C712 Xt0/y vdd 1.519564f
C713 Xt3/y X3a/a_15_9# 0.006551f
C714 X3o/a_95_9# Xs3/a 2.86e-20
C715 gnd Xs2/a 0.065089f
C716 Xs0/a_31_9# Xs1/b 0.004248f
C717 b1 vdd 0.741103f
C718 X3o/b Xg1/y 0.016551f
C719 X4b/a_95_9# gnd 3.97e-19
C720 Xs3/a_52_108# Xs3/a 0.004036f
C721 Xs1/a_52_108# Xs1/a 0.004036f
C722 Xt1/y Xg3/y 0.001507f
C723 Xs1/a_52_108# Xg2/y 0.013381f
C724 Xt2/y vdd 2.613296f
C725 Xs0/b Xp3/a_31_9# 1.17e-19
C726 Xt1/y Xp3/a_4_9# 0.00206f
C727 Xt0/a b0 0.247676f
C728 Xt0/y Xs2/b 0.078606f
C729 Xt3/y X4a/a_47_9# 0.006551f
C730 Xp0/a_52_108# Xs0/b 0.291639f
C731 Xs1/a_63_9# Xt3/y 0.006551f
C732 X3o/c X3o/a_31_9# 1.23e-21
C733 Xp3/a_95_9# Xg0/y 1.15e-20
C734 Xs3/b Xg2/a 0.010556f
C735 Xp3/a_31_9# Xg1/y 0.002081f
C736 X4o/d Xg3/a 0.457382f
C737 Xs0/a_52_108# c0 0.036827f
C738 Xs0/a_31_9# s0 0.177045f
C739 Xt3/y Xs1/a 0.033192f
C740 X3a/a_95_9# Xg0/y 3.44e-20
C741 Xt3/y Xg2/y 0.131325f
C742 Xs1/b Xs3/b 0.00779f
C743 Xt0/y b2 0.098674f
C744 Xs1/a_4_9# X1o/a 1.92e-19
C745 Xs2/a_4_9# Xs3/b 0.050857f
C746 Xt2/y Xs2/b 0.007061f
C747 X3o/a_31_9# Xs3/a 0.005397f
C748 a1 Xg2/a 1.92e-19
C749 b1 b2 0.01305f
C750 Xg1/a a2 0.305791f
C751 Xt0/y Xs2/a_31_9# 6.24e-19
C752 c0 Xs3/a_52_108# 0.03279f
C753 Xnr3/a_15_108# Xt2/y 0.006276f
C754 Xg0/a Xg0/y 2.589642f
C755 a3 Xg3/a 0.18307f
C756 Xs1/a_31_9# Xs1/a_52_108# 0.004045f
C757 X3o/a X3c/a_15_9# 5.73e-21
C758 X4a/a_127_9# Xg0/y 0.003784f
C759 Xs0/b Xg2/y 0.001122f
C760 X4b/a_31_9# gnd 3.97e-19
C761 Xs1/b a1 0.156708f
C762 Xt2/a Xg2/a 0.004267f
C763 Xt2/y b2 0.002604f
C764 X4o/b X4o/c 0.784449f
C765 Xp2/a_31_9# Xp2/a_4_9# 0.175543f
C766 Xs2/a_95_9# gnd 3.97e-19
C767 Xt3/y X3b/a_15_9# 0.006551f
C768 s0 Xs3/b 0.014857f
C769 X1o/a_15_9# Xs1/a 0.008972f
C770 Xt1/y X2o/a 0.065155f
C771 Xp1/a_31_9# Xp1/a_52_108# 0.004045f
C772 Xt2/a Xs1/b 0.007049f
C773 Xg1/y Xs1/a 0.004495f
C774 Xt1/y X4o/b 0.068203f
C775 Xg0/y Xg3/y 0.001507f
C776 Xs1/a_31_9# Xt3/y 0.007752f
C777 Xt2/y Xs2/a_31_9# 0.004267f
C778 Xg1/y Xg2/y 0.013174f
C779 Xs3/a_31_9# s3 0.177045f
C780 Xp3/a_4_9# Xg0/y 0.002074f
C781 X2b/a_15_9# gnd 3.97e-19
C782 X3a/a_31_9# Xg0/y 2.7e-20
C783 X3o/a Xg3/a 7.81e-19
C784 Xp0/a_63_9# Xg0/y 1.15e-20
C785 Xs2/b X2a/a_31_9# 1.35e-20
C786 Xs0/a_4_9# b3 1.92e-19
C787 c0 Xg1/a 0.033168f
C788 X4b/a_111_9# X4o/b 0.006282f
C789 Xs0/a_31_9# Xg3/a 3.55e-19
C790 Xt1/y X1o/a 0.00358f
C791 s3 Xs3/b 0.022726f
C792 gnd X2o/a_15_9# 3.97e-19
C793 gnd Xg2/a 0.060325f
C794 b0 vdd 0.741141f
C795 Xt1/y Xs1/a_4_9# 0.00206f
C796 X3o/b vdd 0.750367f
C797 X4d/a_15_9# X4o/d 3.27e-21
C798 X4a/a_63_9# Xg0/y 0.003784f
C799 Xs1/b gnd 0.212014f
C800 Xt3/y X1a/a_15_9# 0.006551f
C801 Xs1/a_95_9# Xg0/y 3.44e-20
C802 Xs1/a_31_9# Xg1/y 0.002074f
C803 s1 Xg2/a 0.005955f
C804 Xs3/a_31_9# Xg3/a 3.55e-19
C805 Xs2/a_4_9# gnd 0.056255f
C806 Xnr0/a_15_108# vdd 3.17e-19
C807 s1 Xs1/b 0.022726f
C808 Xt1/y Xt3/a 0.004842f
C809 X2o/a X2o/b 0.34796f
C810 X2o/a Xg0/y 0.024713f
C811 Xp3/a_52_108# Xg2/a 0.013381f
C812 Xs3/b Xg3/a 7.06e-19
C813 Xp3/a_31_9# vdd 0.328787f
C814 Xnr2/a_15_108# Xt1/y 0.006276f
C815 Xs0/a_31_9# Xs0/a_52_108# 0.004045f
C816 Xp2/a_4_9# Xg1/a 0.003952f
C817 Xt3/y Xs2/a 0.034966f
C818 X4o/b Xg0/y 0.047313f
C819 Xp0/a_31_9# Xg0/y 0.002088f
C820 Xp0/a_52_108# vdd 0.224852f
C821 Xt0/y b3 0.105946f
C822 X4b/a_47_9# X4o/b 0.006309f
C823 s0 gnd 0.110251f
C824 Xt3/y X4b/a_95_9# 0.006551f
C825 Xt1/y X4o/c 1.92e-19
C826 Xt2/y Xp2/a_52_108# 0.013381f
C827 Xt0/y Xp1/a_4_9# 0.003504f
C828 Xg0/a a2 0.002241f
C829 Xg1/a a3 0.30456f
C830 X1o/a Xg0/y 0.021611f
C831 X3b/a_31_9# Xg0/y 0.004944f
C832 Xp1/a_31_9# Xg1/a 0.028631f
C833 Xs2/b Xp3/a_31_9# 0.002608f
C834 X4a/a_15_9# Xg0/y 0.003784f
C835 Xp1/a_52_108# a1 0.004036f
C836 Xp1/a_4_9# b1 0.302963f
C837 Xs1/a_4_9# Xg0/y 9.58e-19
C838 X4o/b X4c/a_15_9# 0.006282f
C839 Xt2/y b3 0.002213f
C840 s3 gnd 0.110251f
C841 Xg1/y Xs2/a 0.004714f
C842 vdd Xs1/a 0.604266f
C843 vdd Xg2/y 0.705104f
C844 Xt1/y s2 0.006147f
C845 X4o/d c4 0.078793f
C846 Xs3/a_31_9# Xs3/a_52_108# 0.004045f
C847 X3c/a_15_9# gnd 3.97e-19
C848 Xt0/y Xs0/a_4_9# 0.001359f
C849 Xp2/a_95_9# Xg0/a 0.006264f
C850 Xp2/a_63_9# gnd 3.97e-19
C851 Xt3/a Xg0/y 0.002079f
C852 Xs0/a_31_9# Xg1/a 0.028627f
C853 c0 Xg0/a 0.014285f
C854 Xs3/a_52_108# Xs3/b 0.003838f
C855 Xt3/y X4b/a_31_9# 0.006551f
C856 Xs2/a_95_9# Xt3/y 0.006551f
C857 Xt0/y X4o/a 0.311114f
C858 Xs2/b Xs1/a 0.026986f
C859 X4o/d X4o/a_31_9# 9.45e-19
C860 gnd Xg3/a 0.060325f
C861 Xt0/y Xs3/a_4_9# 0.003368f
C862 Xs0/a_4_9# Xt2/y 0.004267f
C863 X4o/c Xg0/y 3.84e-19
C864 Xs2/b Xg2/y 0.007061f
C865 Xp1/a_63_9# Xg0/a 0.006264f
C866 Xt1/y X2o/b 0.180283f
C867 Xt3/y X2b/a_15_9# 0.006551f
C868 Xnr3/a_15_108# Xg2/y 0.006276f
C869 s1 Xg3/a 2.33e-20
C870 Xs1/a_52_108# Xg2/a 0.013381f
C871 Xt1/y Xg0/y 0.820849f
C872 Xs1/a_31_9# vdd 0.328787f
C873 Xt2/y X4o/a 0.088139f
C874 Xs1/a_52_108# Xs1/b 0.003838f
C875 b2 Xg2/y 0.003545f
C876 Xt2/y Xs3/a_4_9# 0.004267f
C877 Xs3/b Xg1/a 1.095807f
C878 Xp3/a_52_108# Xg3/a 5.35e-20
C879 Xp2/a_4_9# Xg0/a 0.002062f
C880 Xt3/y X2o/a_15_9# 0.006551f
C881 Xp2/a_31_9# gnd 0.056859f
C882 s2 Xg0/y 0.003065f
C883 X4c/a_15_9# X4o/c 2.96e-20
C884 Xt3/y Xg2/a 0.00836f
C885 Xs2/a_31_9# Xg2/y 0.004263f
C886 Xt0/y b1 0.105623f
C887 Xs0/a_63_9# Xg0/a 0.006264f
C888 Xt3/y Xs1/b 0.033188f
C889 Xs1/a_31_9# Xs2/b 0.002608f
C890 Xs2/a_4_9# Xt3/y 0.007756f
C891 gnd X3o/a_95_9# 3.97e-19
C892 Xg0/a a3 0.002241f
C893 a1 Xg1/a 0.182107f
C894 Xt0/y Xt2/y 0.079442f
C895 Xp1/a_31_9# Xg0/a 0.002062f
C896 Xs0/b Xg2/a 0.001475f
C897 Xt2/a Xg1/a 0.082893f
C898 X3a/a_95_9# X3o/a 2.86e-20
C899 Xs0/b Xs1/b 1.280735f
C900 c0 X2o/a 0.137576f
C901 Xg0/y X2o/b 0.136024f
C902 vdd Xs2/a 0.611216f
C903 c0 X4o/b 3.84e-19
C904 a3 Xg3/y 0.001956f
C905 Xg2/a Xg1/y 0.036679f
C906 s0 Xt3/y 0.013102f
C907 Xt1/y Xs2/a_52_108# 0.013381f
C908 Xs1/b X1o/a_15_9# 0.004037f
C909 X4d/a_15_9# gnd 3.97e-19
C910 Xp3/a_31_9# b3 0.259896f
C911 Xp3/a_4_9# a3 0.158843f
C912 Xs1/b Xg1/y 0.002656f
C913 Xs2/a_4_9# Xg1/y 0.002074f
C914 Xt1/a Xg1/a 0.0833f
C915 Xs0/a_31_9# Xg0/a 0.002062f
C916 Xt1/y X3o/c 0.003226f
C917 c0 X1o/a 0.155784f
C918 s3 Xt3/y 0.013486f
C919 gnd X3o/a_31_9# 3.97e-19
C920 Xs2/a_52_108# s2 0.291639f
C921 s0 Xs0/b 0.022726f
C922 gnd Xg1/a 0.058592f
C923 Xs2/b Xs2/a 0.396893f
C924 c0 Xs1/a_4_9# 0.001621f
C925 Xp2/a_52_108# Xg2/y 0.013381f
C926 Xt1/y Xs3/a 0.008673f
C927 X4o/b X4o/d 0.046357f
C928 s1 Xg1/a 0.006121f
C929 X3a/a_31_9# X3o/a 0.005397f
C930 Xt3/y X3c/a_15_9# 0.006551f
C931 Xt1/y a2 0.002239f
C932 s0 Xg1/y 0.001523f
C933 Xs1/a_52_108# Xg3/a 5.35e-20
C934 Xs3/a_4_9# X3o/b 1.92e-19
C935 X4a/a_111_9# X4o/a 2.86e-20
C936 Xg0/y X2o/a_31_9# 0.004944f
C937 b3 Xg2/y 0.002213f
C938 gnd X4o/a_95_9# 3.97e-19
C939 Xs3/b Xg0/a 0.008335f
C940 Xs2/a_31_9# Xs2/a 0.017638f
C941 s3 Xg1/y 0.001523f
C942 Xt3/y Xg3/a 0.002067f
C943 Xt0/y b0 0.064398f
C944 Xs0/b Xp2/a_63_9# 2.29e-20
C945 Xt0/y X3o/b 0.073982f
C946 gnd c4 0.110251f
C947 b0 b1 0.01305f
C948 a0 Xg1/a 1.92e-19
C949 Xg0/a a1 0.337387f
C950 X3o/b X3o/a_15_9# 0.001699f
C951 X3o/c Xg0/y 0.113778f
C952 c0 Xt1/y 0.360204f
C953 Xp3/a_4_9# Xs3/b 0.390243f
C954 Xs0/b Xg3/a 0.001037f
C955 Xt2/a Xg0/a 0.002629f
C956 Xs0/a_4_9# Xg2/y 0.004263f
C957 Xt2/y X3o/b 0.193596f
C958 Xt0/y Xp3/a_31_9# 6.24e-19
C959 X4a/a_47_9# X4o/a 0.011623f
C960 Xg0/y Xs3/a 0.025111f
C961 a2 Xg0/y 0.002268f
C962 Xg3/a Xg1/y 0.026366f
C963 gnd X4o/a_31_9# 3.97e-19
C964 Xg2/a vdd 1.20693f
C965 c0 s2 0.003096f
C966 Xp3/a_95_9# gnd 3.97e-19
C967 Xt3/y X3o/a_95_9# 0.006551f
C968 Xp1/a_52_108# Xg1/y 0.006283f
C969 X4o/a Xg2/y 0.009441f
C970 X4o/c X4o/d 0.678022f
C971 X3a/a_95_9# gnd 3.97e-19
C972 Xs1/b vdd 0.64146f
C973 X3o/a X3b/a_31_9# 5.73e-21
C974 Xs3/a_4_9# Xg2/y 0.004271f
C975 Xs2/a_4_9# vdd 0.354395f
C976 Xt3/a a3 0.195164f
C977 Xt1/a Xg0/a 0.002634f
C978 Xs0/b Xp2/a_31_9# 3.55e-19
C979 Xt2/y Xp3/a_31_9# 0.004267f
C980 Xt1/y Xp2/a_4_9# 0.00206f
C981 Xs0/a_52_108# Xs0/b 0.003838f
C982 Xs2/b X2o/a_15_9# 1.6e-20
C983 Xg0/a gnd 0.118512f
C984 Xp2/a_95_9# Xg0/y 1.15e-20
C985 Xp2/a_31_9# Xg1/y 0.002081f
C986 Xs2/b Xg2/a 0.007075f
C987 X2o/a Xs3/b 0.010285f
C988 Xt0/y Xs1/a 0.025947f
C989 c0 X2o/b 0.021992f
C990 X4a/a_127_9# gnd 3.97e-19
C991 Xs1/b Xs2/b 0.019884f
C992 c0 Xg0/y 0.004212f
C993 Xnr3/a_15_108# Xg2/a 0.006276f
C994 Xt1/y a3 0.002238f
C995 Xs0/a_52_108# Xg1/y 0.00531f
C996 Xt0/y Xg2/y 0.004876f
C997 s0 vdd 0.255898f
C998 Xs2/a_4_9# Xs2/b 0.302963f
C999 Xt1/y Xp1/a_31_9# 0.002069f
C1000 gnd Xg3/y 0.055126f
C1001 b2 Xg2/a 0.021282f
C1002 Xs3/b X1o/a 0.011911f
C1003 Xp3/a_4_9# gnd 0.056255f
C1004 Xp1/a_63_9# Xg0/y 1.15e-20
C1005 Xs1/b b2 0.002405f
C1006 Xt3/y X3o/a_31_9# 0.006551f
C1007 Xt2/y Xs1/a 0.008533f
C1008 X3a/a_31_9# gnd 3.97e-19
C1009 Xp0/a_95_9# Xg0/a 0.006287f
C1010 Xt3/y Xg1/a 0.012554f
C1011 Xs2/a_31_9# Xg2/a 0.002064f
C1012 Xs3/a_52_108# Xg1/y 0.00531f
C1013 Xt2/y Xg2/y 3.603838f
C1014 Xp0/a_63_9# gnd 3.97e-19
C1015 s3 vdd 0.255898f
C1016 Xs1/a_4_9# Xs3/b 0.050848f
C1017 s0 Xs2/b 0.002999f
C1018 Xt1/y X3o/a 0.065552f
C1019 X3o/c Xs3/a 0.100507f
C1020 Xs2/a_31_9# Xs2/a_4_9# 0.175543f
C1021 a0 Xg0/a 0.209974f
C1022 Xt0/y Xs1/a_31_9# 6.24e-19
C1023 Xs0/a_31_9# Xt1/y 0.00206f
C1024 Xp2/a_4_9# Xg0/y 0.002074f
C1025 Xp3/a_4_9# Xp3/a_52_108# 0.003846f
C1026 Xs0/b Xg1/a 0.030781f
C1027 X4a/a_63_9# gnd 3.97e-19
C1028 Xs0/a_63_9# Xg0/y 1.15e-20
C1029 Xs1/a_95_9# gnd 3.97e-19
C1030 s2 X3o/a 0.029744f
C1031 Xg0/y X3o/a_111_9# 3.44e-20
C1032 a3 Xg0/y 0.002268f
C1033 Xg1/a Xg1/y 0.176233f
C1034 Xg3/a vdd 1.536536f
C1035 c0 Xs2/a_52_108# 0.03279f
C1036 Xs1/a_31_9# Xt2/y 0.004267f
C1037 Xt1/y Xs3/a_31_9# 0.002069f
C1038 X2o/a gnd 0.070073f
C1039 Xs1/b Xgb2/a_15_9# 0.006276f
C1040 Xp1/a_31_9# Xg0/y 0.002088f
C1041 X2a/a_15_9# X2o/a 6.67e-20
C1042 Xt3/y c4 1.92e-19
C1043 X4o/b gnd 0.12601f
C1044 Xp1/a_52_108# vdd 0.224852f
C1045 Xp0/a_4_9# Xg0/a 9.44e-19
C1046 Xs3/a_63_9# Xg0/y 3.44e-20
C1047 Xp0/a_52_108# b0 0.003838f
C1048 Xp0/a_31_9# gnd 0.056859f
C1049 Xp1/a_95_9# Xs1/b 0.006276f
C1050 s1 X2o/a 0.029744f
C1051 c0 X3o/c 0.019407f
C1052 X4o/a X4b/a_95_9# 5.73e-21
C1053 Xt1/y Xs3/b 0.061192f
C1054 Xgb0/a_15_9# b0 0.007533f
C1055 X1o/a gnd 0.062221f
C1056 X3o/a Xg0/y 0.025215f
C1057 Xp2/a_52_108# Xg2/a 0.013381f
C1058 Xs2/b Xg3/a 0.034293f
C1059 X3b/a_31_9# gnd 3.97e-19
C1060 Xp2/a_31_9# vdd 0.328787f
C1061 Xt0/y Xs2/a 0.026064f
C1062 c0 Xs3/a 0.067772f
C1063 X4a/a_15_9# gnd 3.97e-19
C1064 Xt3/y Xp3/a_95_9# 0.006551f
C1065 Xs0/a_31_9# Xg0/y 0.002077f
C1066 s2 Xs3/b 0.00181f
C1067 Xt1/y a1 0.007078f
C1068 Xnr3/a_15_108# Xg3/a 2.29e-20
C1069 Xs1/a_4_9# gnd 0.056255f
C1070 Xs0/a_52_108# vdd 0.224852f
C1071 Xt3/y X3a/a_95_9# 0.006551f
C1072 Xg0/y X3o/a_47_9# 3.44e-20
C1073 Xs0/a_95_9# Xs1/b 0.006259f
C1074 Xg3/a b2 1.92e-19
C1075 b3 Xg2/a 0.002237f
C1076 Xt1/y Xt2/a 0.004284f
C1077 Xs1/a_4_9# s1 0.342572f
C1078 X3o/b Xg2/y 0.009687f
C1079 Xs1/b b3 0.002211f
C1080 Xt2/y Xs2/a 0.010775f
C1081 Xt3/y Xg0/a 0.014551f
C1082 Xs3/a_31_9# Xg0/y 0.002097f
C1083 Xs2/a_31_9# Xg3/a 3.55e-19
C1084 Xp2/a_31_9# Xs2/b 0.179653f
C1085 Xp0/a_31_9# a0 0.017638f
C1086 Xs3/a_52_108# vdd 0.224852f
C1087 Xt3/a gnd 0.058734f
C1088 Xs0/b Xp3/a_95_9# 5.73e-21
C1089 X4o/a X4b/a_31_9# 2.37e-20
C1090 Xp1/a_4_9# Xs1/b 0.353189f
C1091 Xt3/y X4a/a_127_9# 0.006551f
C1092 Xs3/b X2o/b 0.010638f
C1093 Xs3/b Xg0/y 0.02864f
C1094 Xp3/a_31_9# Xg2/y 0.004263f
C1095 Xt1/a Xt1/y 0.292529f
C1096 X4o/c gnd 0.064819f
C1097 Xp2/a_31_9# b2 0.259896f
C1098 Xp2/a_4_9# a2 0.15891f
C1099 X3b/a_15_9# X3o/b 4.2e-20
C1100 Xs0/b Xg0/a 0.029052f
C1101 Xt3/y Xp3/a_4_9# 0.008139f
C1102 Xs0/a_4_9# Xg2/a 0.002064f
C1103 Xt1/y gnd 0.065434f
C1104 Xs2/a_52_108# X3o/a 0.039896f
C1105 Xt3/y X3a/a_31_9# 0.006551f
C1106 X3o/a_111_9# Xs3/a 2.86e-20
C1107 Xg0/a X1o/a_15_9# 7.37e-19
C1108 Xp0/a_31_9# Xp0/a_4_9# 0.175543f
C1109 Xs0/a_4_9# Xs1/b 0.003357f
C1110 a1 Xg0/y 0.033377f
C1111 a3 a2 0.01305f
C1112 Xg0/a Xg1/y 0.002071f
C1113 Xg1/a vdd 0.834422f
C1114 Xt1/y s1 0.006147f
C1115 Xs1/b Xgb3/a_15_9# 0.006276f
C1116 Xs0/b Xg3/y 1.51e-20
C1117 X3o/a X3o/c 0.038771f
C1118 X4b/a_111_9# gnd 3.97e-19
C1119 Xt2/a Xg0/y 0.002632f
C1120 Xs3/a_4_9# Xg2/a 3.84e-19
C1121 s2 gnd 0.110251f
C1122 Xs0/b Xp3/a_4_9# 1.18e-19
C1123 Xt0/a Xg0/a 0.002625f
C1124 Xs1/a_52_108# X2o/a 0.039896f
C1125 Xt1/y Xp3/a_52_108# 0.013381f
C1126 Xg2/y Xs1/a 0.008525f
C1127 Xp0/a_63_9# Xs0/b 4.58e-20
C1128 Xt3/y X4a/a_63_9# 0.006551f
C1129 Xg1/y Xg3/y 0.001971f
C1130 Xs1/a_95_9# Xt3/y 0.006551f
C1131 Xp3/a_4_9# Xg1/y 0.002081f
C1132 X3o/a Xs3/a 0.337019f
C1133 Xs0/a_4_9# s0 0.342572f
C1134 Xp2/a_52_108# Xg3/a 0.039896f
C1135 Xs2/b Xg1/a 0.018027f
C1136 X3a/a_111_9# Xg0/y 3.44e-20
C1137 Xt1/a Xg0/y 0.002641f
C1138 c0 a3 0.01305f
C1139 Xt3/y X2o/a 0.044985f
C1140 Xnr1/a_15_108# Xg1/y 4.58e-20
C1141 Xt0/y Xg2/a 0.014642f
C1142 X3o/a_47_9# Xs3/a 7.06e-20
C1143 Xt3/y X4o/b 0.366142f
C1144 vdd c4 0.83032f
C1145 gnd X2o/b 0.060036f
C1146 Xt0/y Xs1/b 0.072649f
C1147 b1 Xg2/a 1.92e-19
C1148 Xg1/a b2 0.001247f
C1149 b3 Xg3/a 0.031755f
C1150 gnd Xg0/y 0.07714f
C1151 Xt0/y Xs2/a_4_9# 0.001602f
C1152 Xs1/a_4_9# Xs1/a_52_108# 0.003846f
C1153 X2a/a_15_9# Xg0/y 0.006293f
C1154 Xs3/b X3o/c 0.07602f
C1155 X4a/a_143_9# Xg0/y 0.003784f
C1156 X4b/a_47_9# gnd 3.97e-19
C1157 Xs1/b b1 0.086074f
C1158 Xs3/a_31_9# Xs3/a 0.017638f
C1159 Xs1/a_31_9# Xs1/a 0.017638f
C1160 Xt3/y X1o/a 0.031987f
C1161 s1 Xg0/y 0.003052f
C1162 Xs1/a_31_9# Xg2/y 0.004263f
C1163 Xt2/y Xg2/a 0.049844f
C1164 Xp2/a_31_9# Xp2/a_52_108# 0.004045f
C1165 Xt3/y X3b/a_31_9# 0.006551f
C1166 Xp1/a_4_9# Xp1/a_52_108# 0.003846f
C1167 s3 X4o/a 0.029552f
C1168 Xt3/y X4a/a_15_9# 0.006551f
C1169 Xt2/y Xs1/b 0.007061f
C1170 c0 X3o/a 0.117338f
C1171 Xp0/a_31_9# Xs0/b 0.177423f
C1172 Xs1/a_4_9# Xt3/y 0.007756f
C1173 Xt2/y Xs2/a_4_9# 0.004267f
C1174 Xs3/b Xs3/a 0.344111f
C1175 Xs3/a_4_9# s3 0.342572f
C1176 X2o/a Xg1/y 0.004074f
C1177 Xt0/y s0 9.04e-19
C1178 Xs0/a_31_9# c0 0.019263f
C1179 X3a/a_47_9# Xg0/y 3.44e-20
C1180 X4o/b Xg1/y 0.01164f
C1181 X4c/a_15_9# gnd 3.97e-19
C1182 Xp0/a_95_9# Xg0/y 1.15e-20
C1183 Xs0/b X1o/a 1.92e-19
C1184 Xs0/a_4_9# Xg3/a 3.55e-19
C1185 gnd X2o/a_31_9# 3.97e-19
C1186 Xt3/a Xt3/y 0.440823f
C1187 a0 Xg0/y 0.021914f
C1188 a1 a2 0.01305f
C1189 X1o/a Xg1/y 0.003931f
C1190 Xg0/a vdd 0.646641f
C1191 c0 Xs3/a_31_9# 0.001624f
C1192 Xt0/y s3 9.11e-19
C1193 s0 Xt2/y 0.005955f
C1194 Xt1/y Xs1/a_52_108# 0.013381f
C1195 X4a/a_95_9# Xg0/y 0.003784f
C1196 X4o/a Xg3/a 0.019597f
C1197 Xs1/a_4_9# Xg1/y 0.002074f
C1198 Xs3/a_4_9# Xg3/a 3.55e-19
C1199 Xt2/a a2 0.196259f
C1200 Xt3/y X4o/c 0.17785f
C1201 c0 Xs3/b 0.055104f
C1202 Xg2/y Xs2/a 0.010762f
C1203 Xt3/a Xs0/b 2.49e-19
C1204 vdd Xg3/y 0.161946f
C1205 Xt2/y s3 0.006339f
C1206 Xt1/y Xt3/y 0.078273f
C1207 X3o/c gnd 0.061092f
C1208 Xp3/a_4_9# vdd 0.354395f
C1209 Xs0/a_4_9# Xs0/a_52_108# 0.003846f
C1210 Xs2/b Xg0/a 0.018376f
C1211 Xp0/a_4_9# Xg0/y 9.61e-19
C1212 Xt3/a Xg1/y 0.048776f
C1213 Xs1/b Xp3/a_63_9# 0.006259f
C1214 X4b/a_79_9# X4o/b 0.006282f
C1215 Xnr2/a_15_108# Xg1/y 2.29e-20
C1216 Xt0/y Xg3/a 0.013789f
C1217 Xnr1/a_15_108# vdd 3.17e-19
C1218 Xt3/y X4b/a_111_9# 0.006551f
C1219 s2 Xt3/y 0.013102f
C1220 gnd Xs3/a 0.129877f
C1221 Xt1/y Xs0/b 0.001144f
C1222 Xg0/a b2 0.002241f
C1223 Xg1/a b3 0.336402f
C1224 gnd a2 0.005726f
C1225 Xs2/b Xg3/y 0.0015f
C1226 X3o/b Xg2/a 0.026611f
C1227 X4o/c Xg1/y 0.114076f
C1228 Xp1/a_4_9# Xg1/a 0.003996f
C1229 Xs2/b Xp3/a_4_9# 0.002607f
C1230 X4a/a_31_9# Xg0/y 0.002973f
C1231 Xp1/a_52_108# b1 0.003838f
C1232 X4o/b X4c/a_31_9# 0.006259f
C1233 Xt1/y Xg1/y 3.894714f
C1234 Xt2/y Xg3/a 3.212304f
C1235 Xt0/y Xp2/a_31_9# 6.24e-19
C1236 Xs3/a_52_108# X4o/a 0.039896f
C1237 Xs3/a_4_9# Xs3/a_52_108# 0.003846f
C1238 Xp3/a_31_9# Xg2/a 0.002064f
C1239 Xs3/b a3 0.14647f
C1240 X2o/a vdd 0.464748f
C1241 Xt3/y X2o/b 0.009916f
C1242 Xp2/a_95_9# gnd 3.97e-19
C1243 X4o/b vdd 1.209579f
C1244 s2 Xg1/y 0.001523f
C1245 Xt3/y Xg0/y 0.082569f
C1246 Xp0/a_31_9# vdd 0.328787f
C1247 Xs1/b Xp3/a_31_9# 0.004248f
C1248 X4o/a X4d/a_15_9# 2.29e-20
C1249 Xs0/a_4_9# Xg1/a 0.001498f
C1250 c0 gnd 0.013262f
C1251 Xt2/a Xp2/a_4_9# 1.92e-19
C1252 Xt3/y X4b/a_47_9# 0.006551f
C1253 Xt2/y Xp2/a_31_9# 0.004268f
C1254 Xs1/a 0 2.542926f
C1255 Xs2/a 0 2.740384f
C1256 X2o/b 0 1.409964f
C1257 Xs3/a 0 4.156123f
C1258 c4 0 1.893236f
C1259 Xg3/y 0 0.603585f
C1260 Xg2/y 0 1.376821f
C1261 Xg1/y 0 2.243714f
C1262 Xg0/y 0 4.434574f
C1263 vdd 0 0.33897p
C1264 Xg2/a 0 3.692916f
C1265 b2 0 2.839542f
C1266 a2 0 3.193577f
C1267 Xg3/a 0 2.995408f
C1268 b3 0 2.830441f
C1269 a3 0 3.2168f
C1270 Xg1/a 0 2.592241f
C1271 b1 0 2.83793f
C1272 a1 0 3.282809f
C1273 gnd 0 12.706595f
C1274 Xg0/a 0 2.543216f
C1275 b0 0 2.803985f
C1276 a0 0 3.332653f
C1277 X1o/a 0 1.661102f
C1278 X3o/c 0 2.209905f
C1279 X4o/d 0 2.15062f
C1280 Xs3/b 0 2.214342f
C1281 Xp3/a_52_108# 0 0.704858f $ **FLOATING
C1282 Xp3/a_4_9# 0 1.03622f $ **FLOATING
C1283 Xp3/a_31_9# 0 0.847236f $ **FLOATING
C1284 X2o/a 0 1.846717f
C1285 X3o/b 0 2.252828f
C1286 X4o/c 0 2.306565f
C1287 Xs2/b 0 2.240116f
C1288 Xp2/a_52_108# 0 0.704858f $ **FLOATING
C1289 Xp2/a_4_9# 0 1.03622f $ **FLOATING
C1290 Xp2/a_31_9# 0 0.847236f $ **FLOATING
C1291 X3o/a 0 4.348364f
C1292 X4o/b 0 3.52509f
C1293 Xs1/b 0 2.252059f
C1294 Xp1/a_52_108# 0 0.704858f $ **FLOATING
C1295 Xp1/a_4_9# 0 1.03622f $ **FLOATING
C1296 Xp1/a_31_9# 0 0.847236f $ **FLOATING
C1297 X4o/a 0 4.139632f
C1298 Xs0/b 0 2.265956f
C1299 Xp0/a_52_108# 0 0.704858f $ **FLOATING
C1300 Xp0/a_4_9# 0 1.03622f $ **FLOATING
C1301 Xp0/a_31_9# 0 0.847236f $ **FLOATING
C1302 Xt3/y 0 10.564748f
C1303 Xt3/a 0 2.207982f
C1304 s2 0 1.01766f
C1305 Xs2/a_52_108# 0 0.704858f $ **FLOATING
C1306 Xs2/a_4_9# 0 1.03622f $ **FLOATING
C1307 Xs2/a_31_9# 0 0.847236f $ **FLOATING
C1308 s3 0 0.991969f
C1309 Xs3/a_52_108# 0 0.704858f $ **FLOATING
C1310 Xs3/a_4_9# 0 1.03622f $ **FLOATING
C1311 Xs3/a_31_9# 0 0.847236f $ **FLOATING
C1312 Xt2/y 0 6.71746f
C1313 Xt2/a 0 2.220676f
C1314 s1 0 1.01766f
C1315 Xs1/a_52_108# 0 0.704858f $ **FLOATING
C1316 Xs1/a_4_9# 0 1.03622f $ **FLOATING
C1317 Xs1/a_31_9# 0 0.847236f $ **FLOATING
C1318 Xt1/y 0 6.337479f
C1319 s0 0 0.991969f
C1320 c0 0 6.859659f
C1321 Xs0/a_52_108# 0 0.704858f $ **FLOATING
C1322 Xs0/a_4_9# 0 1.03622f $ **FLOATING
C1323 Xs0/a_31_9# 0 0.847236f $ **FLOATING
C1324 Xt0/y 0 6.443051f
C1325 Xt1/a 0 2.22083f
C1326 Xt0/a 0 2.216915f
.ends L_cla4
