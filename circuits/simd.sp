* circuits/simd.sp: Part II SIMD 8-bit adder, carry-gating cell and baseline (Sahej Goel, 2025112004)
* Gating cell: cin1 = INV(NAND2(cout0, INV(simd_mode))) = cout0 AND NOT(simd_mode), cout0 on the fast pin.
* simd_mode = 0: one 8-bit adder; simd_mode = 1: two 4-bit adders. base8: cout0 wired straight to CLA1.

.subckt simd_gate cout0 simd_mode cin1 vdd gnd
Xm  simd_mode modeb vdd gnd inv
Xn  cout0 modeb nb vdd gnd nand2
Xo  nb cin1 vdd gnd inv
.ends simd_gate

.subckt simd8 a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0 simd_mode
+ s0 s1 s2 s3 s4 s5 s6 s7 cout0 cout1 vdd gnd
X0 a0 a1 a2 a3 b0 b1 b2 b3 cin0 s0 s1 s2 s3 cout0 vdd gnd cla4
Xg cout0 simd_mode cin1 vdd gnd simd_gate
X1 a4 a5 a6 a7 b4 b5 b6 b7 cin1 s4 s5 s6 s7 cout1 vdd gnd cla4
.ends simd8

.subckt base8 a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0
+ s0 s1 s2 s3 s4 s5 s6 s7 cout0 cout1 vdd gnd
X0 a0 a1 a2 a3 b0 b1 b2 b3 cin0 s0 s1 s2 s3 cout0 vdd gnd cla4
X1 a4 a5 a6 a7 b4 b5 b6 b7 cout0 s4 s5 s6 s7 cout1 vdd gnd cla4
.ends base8
