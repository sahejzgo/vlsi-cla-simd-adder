* testbenches/tb_nor2.sp: NOR2 truth table + FO4 delay (Sahej Goel, 2025112004)

.include ../models/TSMC_180nm.txt
.param SUPPLY=1.8
.param LAMBDA=0.09u
.param T=1n
.global vdd gnd
.include ../circuits/gates.sp

Vdd vdd 0 {SUPPLY}

* ---- (1) truth table: input i has period 2^(i+1)*T, so slot k holds combination k (a = LSB)
Va a 0 PULSE(0 {SUPPLY} {T}   50p 50p {T-50p}   {2*T})
Vb b 0 PULSE(0 {SUPPLY} {2*T} 50p 50p {2*T-50p} {4*T})
Xdut a b y vdd gnd nor2
Xl1 y gnd l1 vdd gnd nor2
Xl2 y gnd l2 vdd gnd nor2
Xl3 y gnd l3 vdd gnd nor2
Xl4 y gnd l4 vdd gnd nor2

* ---- (2) delay: toggle one input, hold the other at 0 (non-controlling), FO4 load
Vx x 0 PULSE(0 {SUPPLY} 1n 50p 50p 2n 4n)
Xda x gnd ya vdd gnd nor2
Xa1 ya gnd la1 vdd gnd nor2
Xa2 ya gnd la2 vdd gnd nor2
Xa3 ya gnd la3 vdd gnd nor2
Xa4 ya gnd la4 vdd gnd nor2
Xdb gnd x yb vdd gnd nor2
Xb1 yb gnd lb1 vdd gnd nor2
Xb2 yb gnd lb2 vdd gnd nor2
Xb3 yb gnd lb3 vdd gnd nor2
Xb4 yb gnd lb4 vdd gnd nor2

.tran 1p 5n

.meas tran tphl_a TRIG v(x) VAL={SUPPLY/2} RISE=1 TARG v(ya) VAL={SUPPLY/2} FALL=1
.meas tran tplh_a TRIG v(x) VAL={SUPPLY/2} FALL=1 TARG v(ya) VAL={SUPPLY/2} RISE=1
.meas tran tphl_b TRIG v(x) VAL={SUPPLY/2} RISE=1 TARG v(yb) VAL={SUPPLY/2} FALL=1
.meas tran tplh_b TRIG v(x) VAL={SUPPLY/2} FALL=1 TARG v(yb) VAL={SUPPLY/2} RISE=1

.control
run
set wr_singlescale
set wr_vecnames
wrdata out/nor2_truth.txt v(a) v(b) v(y)
set color0 = white
set color1 = black
set curplottitle = Sahej_Goel-2025112004-Q3-gates-nor2-truth
plot v(y) v(a)+2 v(b)+4
set curplottitle = Sahej_Goel-2025112004-Q3-gates-nor2-delay
plot v(x)+2 v(ya) v(yb)
.endc
.end
