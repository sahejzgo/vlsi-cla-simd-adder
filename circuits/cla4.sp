* circuits/cla4.sp: combinational 4-bit CLA = P/G -> carry block -> sum block (Sahej Goel, 2025112004)
* {c4, s3..s0} = a + b + c0. Knobs: kt (t inverter, default 3), kc (sum XOR carry inverter, default 1).

.subckt cla4 a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd gnd kt=3 kc=1
Xpg  a0 a1 a2 a3 b0 b1 b2 b3 p0 p1 p2 p3 t0 t1 t2 t3 g0 g1 g2 g3 gb0 gb1 gb2 gb3 vdd gnd pg_block kt={kt}
Xcla t0 t1 t2 t3 g0 g1 g2 gb0 gb1 gb2 gb3 c0 c1 c2 c3 c4 vdd gnd cla_block
Xsum p0 p1 p2 p3 c0 c1 c2 c3 s0 s1 s2 s3 vdd gnd sum_block kc={kc}
.ends cla4
