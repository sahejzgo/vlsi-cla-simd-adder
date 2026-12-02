* circuits/cla.sp: 4-bit carry block, two-level NAND-NAND (Sahej Goel, 2025112004)
*   c1 = NAND2( NAND2(t0,c0),          gbar0 )
*   c2 = NAND3( NAND3(t0,t1,c0),       NAND2(t1,g0),         gbar1 )
*   c3 = NAND4( NAND4(t0,t1,t2,c0),    NAND3(t2,t1,g0),      NAND2(t2,g1),     gbar2 )
*   c4 = NAND5( NAND5(t0,t1,t2,t3,c0), NAND4(t3,t2,t1,g0),   NAND3(t3,t2,g1),  NAND2(t3,g2), gbar3 )
* Pin order: c0 last in the first-level NANDs (it arrives first), c0 term first in the output NANDs. g3 unused.

.subckt cla_block t0 t1 t2 t3 g0 g1 g2 gbar0 gbar1 gbar2 gbar3 c0 c1 c2 c3 c4 vdd gnd
* ---- c1
X1a t0 c0 n1a vdd gnd nand2
X1o n1a gbar0 c1 vdd gnd nand2
* ---- c2
X2a t0 t1 c0 n2a vdd gnd nand3
X2b t1 g0 n2b vdd gnd nand2
X2o n2a n2b gbar1 c2 vdd gnd nand3
* ---- c3
X3a t0 t1 t2 c0 n3a vdd gnd nand4
X3b t2 t1 g0 n3b vdd gnd nand3
X3c t2 g1 n3c vdd gnd nand2
X3o n3a n3b n3c gbar2 c3 vdd gnd nand4
* ---- c4
X4a t0 t1 t2 t3 c0 n4a vdd gnd nand5
X4b t3 t2 t1 g0 n4b vdd gnd nand4
X4c t3 t2 g1 n4c vdd gnd nand3
X4d t3 g2 n4d vdd gnd nand2
X4o n4a n4b n4c n4d gbar3 c4 vdd gnd nand5
.ends cla_block
