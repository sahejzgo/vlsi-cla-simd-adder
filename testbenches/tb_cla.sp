* testbenches/tb_cla.sp: CLA block, functional vectors + pin-order comparison (Sahej Goel, 2025112004)

.include ../models/TSMC_180nm.txt
.param SUPPLY=1.8
.param LAMBDA=0.09u
.global vdd gnd
.include ../circuits/gates.sp
.include ../circuits/cla.sp

.subckt cla_block_old t0 t1 t2 t3 g0 g1 g2 gbar0 gbar1 gbar2 gbar3 c0 c1 c2 c3 c4 vdd gnd
X1a t0 c0 n1a vdd gnd nand2
X1o gbar0 n1a c1 vdd gnd nand2
X2a t0 t1 c0 n2a vdd gnd nand3
X2b t1 g0 n2b vdd gnd nand2
X2o gbar1 n2b n2a c2 vdd gnd nand3
X3a t0 t1 t2 c0 n3a vdd gnd nand4
X3b t2 t1 g0 n3b vdd gnd nand3
X3c t2 g1 n3c vdd gnd nand2
X3o gbar2 n3c n3b n3a c3 vdd gnd nand4
X4a t0 t1 t2 t3 c0 n4a vdd gnd nand5
X4b t3 t2 t1 g0 n4b vdd gnd nand4
X4c t3 t2 g1 n4c vdd gnd nand3
X4d t3 g2 n4d vdd gnd nand2
X4o gbar3 n4d n4c n4b n4a c4 vdd gnd nand5
.ends cla_block_old

.subckt cla_loads c1 c2 c3 c4 vdd gnd
X1 c1 gnd l1 vdd gnd xor2
X2 c2 gnd l2 vdd gnd xor2
X3 c3 gnd l3 vdd gnd xor2
X4 c4 l4 vdd gnd inv
.ends cla_loads

Vdd vdd 0 {SUPPLY}
Vc0 c0 0 PULSE(0 {SUPPLY} 1n 50p 50p 2n 4n)

* ---- Vector 1 (Q9): all t = 1, g = 0 (gbar = 1), c0 toggles -> c1..c4 follow c0
Xnew vdd vdd vdd vdd gnd gnd gnd vdd vdd vdd vdd c0 c1new c2new c3new c4new vdd gnd cla_block
XLn c1new c2new c3new c4new vdd gnd cla_loads
Xold vdd vdd vdd vdd gnd gnd gnd vdd vdd vdd vdd c0 c1old c2old c3old c4old vdd gnd cla_block_old
XLo c1old c2old c3old c4old vdd gnd cla_loads

* ---- Vector 2: g0 = 1 (so t0 = 1), t1 = t2 = t3 = 1, c0 = 0 -> c1..c4 = 1
Xv2 vdd vdd vdd vdd vdd gnd gnd gnd vdd vdd vdd gnd v2c1 v2c2 v2c3 v2c4 vdd gnd cla_block
XL2 v2c1 v2c2 v2c3 v2c4 vdd gnd cla_loads
* ---- Vector 3: g2 = 1 (so t2 = 1), t3 = 1, rest 0, c0 = 0 -> c1 = c2 = 0, c3 = c4 = 1
Xv3 gnd gnd vdd vdd gnd gnd vdd vdd vdd gnd vdd gnd v3c1 v3c2 v3c3 v3c4 vdd gnd cla_block
XL3 v3c1 v3c2 v3c3 v3c4 vdd gnd cla_loads
* ---- Vector 4: t = 1 except t1 = 0, g = 0, c0 = 1 -> c1 = 1, c2 = c3 = c4 = 0
Xv4 vdd gnd vdd vdd gnd gnd gnd vdd vdd vdd vdd vdd v4c1 v4c2 v4c3 v4c4 vdd gnd cla_block
XL4 v4c1 v4c2 v4c3 v4c4 vdd gnd cla_loads
* ---- Vector 5: everything 0 -> all carries 0
Xv5 gnd gnd gnd gnd gnd gnd gnd vdd vdd vdd vdd gnd v5c1 v5c2 v5c3 v5c4 vdd gnd cla_block
XL5 v5c1 v5c2 v5c3 v5c4 vdd gnd cla_loads

.tran 1p 5n

* ---- Q9 vector, FROZEN design (output NANDs: c0 term first): c0 rise -> ci rise (tplh), c0 fall -> ci fall (tphl)
.meas tran new_c1_tplh TRIG v(c0) VAL={SUPPLY/2} RISE=1 TARG v(c1new) VAL={SUPPLY/2} RISE=1
.meas tran new_c2_tplh TRIG v(c0) VAL={SUPPLY/2} RISE=1 TARG v(c2new) VAL={SUPPLY/2} RISE=1
.meas tran new_c3_tplh TRIG v(c0) VAL={SUPPLY/2} RISE=1 TARG v(c3new) VAL={SUPPLY/2} RISE=1
.meas tran new_c4_tplh TRIG v(c0) VAL={SUPPLY/2} RISE=1 TARG v(c4new) VAL={SUPPLY/2} RISE=1
.meas tran new_c1_tphl TRIG v(c0) VAL={SUPPLY/2} FALL=1 TARG v(c1new) VAL={SUPPLY/2} FALL=1
.meas tran new_c2_tphl TRIG v(c0) VAL={SUPPLY/2} FALL=1 TARG v(c2new) VAL={SUPPLY/2} FALL=1
.meas tran new_c3_tphl TRIG v(c0) VAL={SUPPLY/2} FALL=1 TARG v(c3new) VAL={SUPPLY/2} FALL=1
.meas tran new_c4_tphl TRIG v(c0) VAL={SUPPLY/2} FALL=1 TARG v(c4new) VAL={SUPPLY/2} FALL=1
* ---- Q9 vector, comparison block (output NANDs: c0 term LAST)
.meas tran old_c1_tplh TRIG v(c0) VAL={SUPPLY/2} RISE=1 TARG v(c1old) VAL={SUPPLY/2} RISE=1
.meas tran old_c2_tplh TRIG v(c0) VAL={SUPPLY/2} RISE=1 TARG v(c2old) VAL={SUPPLY/2} RISE=1
.meas tran old_c3_tplh TRIG v(c0) VAL={SUPPLY/2} RISE=1 TARG v(c3old) VAL={SUPPLY/2} RISE=1
.meas tran old_c4_tplh TRIG v(c0) VAL={SUPPLY/2} RISE=1 TARG v(c4old) VAL={SUPPLY/2} RISE=1
.meas tran old_c1_tphl TRIG v(c0) VAL={SUPPLY/2} FALL=1 TARG v(c1old) VAL={SUPPLY/2} FALL=1
.meas tran old_c2_tphl TRIG v(c0) VAL={SUPPLY/2} FALL=1 TARG v(c2old) VAL={SUPPLY/2} FALL=1
.meas tran old_c3_tphl TRIG v(c0) VAL={SUPPLY/2} FALL=1 TARG v(c3old) VAL={SUPPLY/2} FALL=1
.meas tran old_c4_tphl TRIG v(c0) VAL={SUPPLY/2} FALL=1 TARG v(c4old) VAL={SUPPLY/2} FALL=1

.control
run
set wr_singlescale
set wr_vecnames
wrdata out/cla_vectors.txt v(c0) v(c1new) v(c2new) v(c3new) v(c4new) v(v2c1) v(v2c2) v(v2c3) v(v2c4) v(v3c1) v(v3c2) v(v3c3) v(v3c4) v(v4c1) v(v4c2) v(v4c3) v(v4c4) v(v5c1) v(v5c2) v(v5c3) v(v5c4)
set color0 = white
set color1 = black
set curplottitle = Sahej_Goel-2025112004-Q3-cla-q9vector
plot v(c0)+8 v(c1new)+6 v(c2new)+4 v(c3new)+2 v(c4new)
set curplottitle = Sahej_Goel-2025112004-Q3-cla-pin-order
plot v(c0)+2 v(c4new) v(c4old) xlimit 0.8n 3.8n
.endc
.end
