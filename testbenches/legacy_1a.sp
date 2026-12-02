* testbenches/legacy_1a.sp: the pre-Change-B adder (iteration 1a), kept ONLY to re-measure it on

.subckt pg_slice_old a b p g gbar vdd gnd xs=1
Xnand a b gbar vdd gnd nand2
Xinv  gbar g   vdd gnd inv
Xxor  a b p    vdd gnd xor2 wnc={20*xs} wpc={40*xs} wnia={10*xs} wpia={20*xs} wnib={10*xs} wpib={20*xs}
.ends pg_slice_old

.subckt cla4_old a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd gnd xs1=1.5 xs2=1.5 kc=1
X0 a0 b0 p0 g0 gb0 vdd gnd pg_slice_old
X1 a1 b1 p1 g1 gb1 vdd gnd pg_slice_old xs={xs1}
X2 a2 b2 p2 g2 gb2 vdd gnd pg_slice_old xs={xs2}
X3 a3 b3 p3 g3 gb3 vdd gnd pg_slice_old
Xcla p0 p1 p2 p3 g0 g1 g2 gb0 gb1 gb2 gb3 c0 c1 c2 c3 c4 vdd gnd cla_block
Xsum p0 p1 p2 p3 c0 c1 c2 c3 s0 s1 s2 s3 vdd gnd sum_block kc={kc}
.ends cla4_old

.subckt top_old a0 a1 a2 a3 b0 b1 b2 b3 c0 clk s0 s1 s2 s3 c4 vdd gnd xs1=1.5 xs2=1.5 kc=1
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
Xadd ia0 ia1 ia2 ia3 ib0 ib1 ib2 ib3 ic0 ss0 ss1 ss2 ss3 sc4 vdd gnd cla4_old xs1={xs1} xs2={xs2} kc={kc}
* ---- output register
XOs0 ss0 clk s0 osb0 vdd gnd dff
XOs1 ss1 clk s1 osb1 vdd gnd dff
XOs2 ss2 clk s2 osb2 vdd gnd dff
XOs3 ss3 clk s3 osb3 vdd gnd dff
XOc4 sc4 clk c4 ocb4 vdd gnd dff
.ends top_old
