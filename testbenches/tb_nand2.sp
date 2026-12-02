* testbenches/tb_nand2.sp: NAND2 truth table + FO4 delay (Sahej Goel, 2025112004)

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
Xdut a b y vdd gnd nand2
Xl1 y vdd l1 vdd gnd nand2
Xl2 y vdd l2 vdd gnd nand2
Xl3 y vdd l3 vdd gnd nand2
Xl4 y vdd l4 vdd gnd nand2

* ---- (2) delay: toggle one input, hold the other at 1 (non-controlling), FO4 load
Vx x 0 PULSE(0 {SUPPLY} 1n 50p 50p 2n 4n)
Xda x vdd ya vdd gnd nand2
Xa1 ya vdd la1 vdd gnd nand2
Xa2 ya vdd la2 vdd gnd nand2
Xa3 ya vdd la3 vdd gnd nand2
Xa4 ya vdd la4 vdd gnd nand2
Xdb vdd x yb vdd gnd nand2
Xb1 yb vdd lb1 vdd gnd nand2
Xb2 yb vdd lb2 vdd gnd nand2
Xb3 yb vdd lb3 vdd gnd nand2
Xb4 yb vdd lb4 vdd gnd nand2

.tran 1p 5n

.meas tran tphl_a TRIG v(x) VAL={SUPPLY/2} RISE=1 TARG v(ya) VAL={SUPPLY/2} FALL=1
.meas tran tplh_a TRIG v(x) VAL={SUPPLY/2} FALL=1 TARG v(ya) VAL={SUPPLY/2} RISE=1
.meas tran tphl_b TRIG v(x) VAL={SUPPLY/2} RISE=1 TARG v(yb) VAL={SUPPLY/2} FALL=1
.meas tran tplh_b TRIG v(x) VAL={SUPPLY/2} FALL=1 TARG v(yb) VAL={SUPPLY/2} RISE=1

.control
run
set wr_singlescale
set wr_vecnames
wrdata out/nand2_truth.txt v(a) v(b) v(y)
set color0 = white
set color1 = black
set curplottitle = Sahej_Goel-2025112004-Q3-gates-nand2-truth
plot v(y) v(a)+2 v(b)+4
set curplottitle = Sahej_Goel-2025112004-Q3-gates-nand2-delay
plot v(x)+2 v(ya) v(yb)
.endc
.end
