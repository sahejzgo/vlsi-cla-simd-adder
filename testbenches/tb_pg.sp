* testbenches/tb_pg.sp: P/G block (OR-propagate) truth table + delays with real loads (Sahej Goel, 2025112004)

.include ../models/TSMC_180nm.txt
.param SUPPLY=1.8
.param LAMBDA=0.09u
.param T=1n
.global vdd gnd
.include ../circuits/gates.sp
.include ../circuits/pg.sp
.include pg_loads.sp

Vdd vdd 0 {SUPPLY}

* ---- (1) truth table: all four bits get the same a/b pattern, slot k = combination k (a = LSB)
Va a 0 PULSE(0 {SUPPLY} {T}   50p 50p {T-50p}   {2*T})
Vb b 0 PULSE(0 {SUPPLY} {2*T} 50p 50p {2*T-50p} {4*T})
Xpg a a a a b b b b p0 p1 p2 p3 t0 t1 t2 t3 g0 g1 g2 g3 gb0 gb1 gb2 gb3 vdd gnd pg_block
XLt0 t0 vdd gnd load_t0
XLt1 t1 vdd gnd load_t1
XLt2 t2 vdd gnd load_t2
XLt3 t3 vdd gnd load_t3
XLp0 p0 vdd gnd load_p
XLp1 p1 vdd gnd load_p
XLp2 p2 vdd gnd load_p
XLp3 p3 vdd gnd load_p
XLg0 g0 vdd gnd load_g0
XLg1 g1 vdd gnd load_g1
XLg2 g2 vdd gnd load_g2
XLb0 gb0 vdd gnd load_gbar0
XLb1 gb1 vdd gnd load_gbar1
XLb2 gb2 vdd gnd load_gbar2
XLb3 gb3 vdd gnd load_gbar3

* ---- (2) delays: a toggles (x), worst-case loads (t: t1's, p: one sum XOR, g: g0's, gbar: gbar3's)
Vx x 0 PULSE(0 {SUPPLY} 1n 50p 50p 2n 4n)
Xs1 x vdd p_b1 t_b1 g_b1 gb_b1 vdd gnd pg_slice
XL1t t_b1 vdd gnd load_t1
XL1p p_b1 vdd gnd load_p
XL1g g_b1 vdd gnd load_g0
XL1b gb_b1 vdd gnd load_gbar3
Xs0 x gnd p_b0 t_b0 g_b0 gb_b0 vdd gnd pg_slice
XL0t t_b0 vdd gnd load_t1
XL0p p_b0 vdd gnd load_p
XL0g g_b0 vdd gnd load_g0
XL0b gb_b0 vdd gnd load_gbar3

.tran 1p 5n

.meas tran gbar_tphl TRIG v(x) VAL={SUPPLY/2} RISE=1 TARG v(gb_b1) VAL={SUPPLY/2} FALL=1
.meas tran gbar_tplh TRIG v(x) VAL={SUPPLY/2} FALL=1 TARG v(gb_b1) VAL={SUPPLY/2} RISE=1
.meas tran g_tplh TRIG v(x) VAL={SUPPLY/2} RISE=1 TARG v(g_b1) VAL={SUPPLY/2} RISE=1
.meas tran g_tphl TRIG v(x) VAL={SUPPLY/2} FALL=1 TARG v(g_b1) VAL={SUPPLY/2} FALL=1
.meas tran t_tplh TRIG v(x) VAL={SUPPLY/2} RISE=1 TARG v(t_b0) VAL={SUPPLY/2} RISE=1
.meas tran t_tphl TRIG v(x) VAL={SUPPLY/2} FALL=1 TARG v(t_b0) VAL={SUPPLY/2} FALL=1
.meas tran p_b1_tphl TRIG v(x) VAL={SUPPLY/2} RISE=1 TARG v(p_b1) VAL={SUPPLY/2} FALL=1
.meas tran p_b1_tplh TRIG v(x) VAL={SUPPLY/2} FALL=1 TARG v(p_b1) VAL={SUPPLY/2} RISE=1
.meas tran p_b0_tplh TRIG v(x) VAL={SUPPLY/2} RISE=1 TARG v(p_b0) VAL={SUPPLY/2} RISE=1
.meas tran p_b0_tphl TRIG v(x) VAL={SUPPLY/2} FALL=1 TARG v(p_b0) VAL={SUPPLY/2} FALL=1

.control
run
set wr_singlescale
set wr_vecnames
wrdata out/pg_bit0.txt v(a) v(b) v(p0) v(t0) v(g0) v(gb0)
wrdata out/pg_bit1.txt v(a) v(b) v(p1) v(t1) v(g1) v(gb1)
wrdata out/pg_bit2.txt v(a) v(b) v(p2) v(t2) v(g2) v(gb2)
wrdata out/pg_bit3.txt v(a) v(b) v(p3) v(t3) v(g3) v(gb3)
set color0 = white
set color1 = black
set curplottitle = Sahej_Goel-2025112004-Q3-pg-truth
plot v(gb1) v(g1)+2 v(t1)+4 v(p1)+6 v(b)+8 v(a)+10
set curplottitle = Sahej_Goel-2025112004-Q3-pg-delay
plot v(x)+8 v(gb_b1)+6 v(g_b1)+4 v(t_b0)+2 v(p_b1) v(p_b0)
.endc
.end
