* circuits/pg.sp: P/G slice and 4-bit P/G block (Sahej Goel, 2025112004)
* Per bit: gbar = NAND2(a,b), g = INV(gbar), t = a + b = INV(NOR2(a,b)) (3x inverter, carries only), p = XOR2(a,b) (sum only).
* t can replace p in the carries: they differ only when a = b = 1, where g = 1 forces the carry anyway.

.subckt pg_slice a b p t g gbar vdd gnd kt=3
Xnand a b gbar vdd gnd nand2
Xinv  gbar g   vdd gnd inv
Xnor  a b tb   vdd gnd nor2
Xtinv tb t     vdd gnd inv wn={10*kt} wp={20*kt}
Xxor  a b p    vdd gnd xor2
.ends pg_slice

.subckt pg_block a0 a1 a2 a3 b0 b1 b2 b3
+ p0 p1 p2 p3 t0 t1 t2 t3 g0 g1 g2 g3 gbar0 gbar1 gbar2 gbar3 vdd gnd kt=3
X0 a0 b0 p0 t0 g0 gbar0 vdd gnd pg_slice kt={kt}
X1 a1 b1 p1 t1 g1 gbar1 vdd gnd pg_slice kt={kt}
X2 a2 b2 p2 t2 g2 gbar2 vdd gnd pg_slice kt={kt}
X3 a3 b3 p3 t3 g3 gbar3 vdd gnd pg_slice kt={kt}
.ends pg_block
