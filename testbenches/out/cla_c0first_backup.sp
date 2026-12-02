* circuits/cla.sp: 4-bit carry look-ahead block, two-level NAND-NAND (Sahej Goel, 2025112004)

.subckt cla_block t0 t1 t2 t3 g0 g1 g2 gbar0 gbar1 gbar2 gbar3 c0 c1 c2 c3 c4 vdd gnd
* ---- c1
X1a c0 t0 n1a vdd gnd nand2
X1o n1a gbar0 c1 vdd gnd nand2
* ---- c2
X2a c0 t1 t0 n2a vdd gnd nand3
X2b t1 g0 n2b vdd gnd nand2
X2o n2a n2b gbar1 c2 vdd gnd nand3
* ---- c3
X3a c0 t2 t1 t0 n3a vdd gnd nand4
X3b t2 t1 g0 n3b vdd gnd nand3
X3c t2 g1 n3c vdd gnd nand2
X3o n3a n3b n3c gbar2 c3 vdd gnd nand4
* ---- c4
X4a c0 t3 t2 t1 t0 n4a vdd gnd nand5
X4b t3 t2 t1 g0 n4b vdd gnd nand4
X4c t3 t2 g1 n4c vdd gnd nand3
X4d t3 g2 n4d vdd gnd nand2
X4o n4a n4b n4c n4d gbar3 c4 vdd gnd nand5
.ends cla_block
