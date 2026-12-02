* circuits/top.sp: registered 4-bit CLA, handout Fig. 1(i) (Sahej Goel, 2025112004)
* Input DFFs (a, b, c0) -> cla4 -> output DFFs (s, c4) on one clock; the result appears one clock after capture.

.subckt top a0 a1 a2 a3 b0 b1 b2 b3 c0 clk s0 s1 s2 s3 c4 vdd gnd kt=3 kc=1
* ---- input register
XIa0 a0 clk ia0 iab0 vdd gnd dff
XIa1 a1 clk ia1 iab1 vdd gnd dff
XIa2 a2 clk ia2 iab2 vdd gnd dff
XIa3 a3 clk ia3 iab3 vdd gnd dff
XIb0 b0 clk ib0 ibb0 vdd gnd dff
XIb1 b1 clk ib1 ibb1 vdd gnd dff
XIb2 b2 clk ib2 ibb2 vdd gnd dff
XIb3 b3 clk ib3 ibb3 vdd gnd dff
XIc0 c0 clk ic0 icb0 vdd gnd dff
* ---- adder
Xadd ia0 ia1 ia2 ia3 ib0 ib1 ib2 ib3 ic0 ss0 ss1 ss2 ss3 sc4 vdd gnd cla4 kt={kt} kc={kc}
* ---- output register
XOs0 ss0 clk s0 osb0 vdd gnd dff
XOs1 ss1 clk s1 osb1 vdd gnd dff
XOs2 ss2 clk s2 osb2 vdd gnd dff
XOs3 ss3 clk s3 osb3 vdd gnd dff
XOc4 sc4 clk c4 ocb4 vdd gnd dff
.ends top
