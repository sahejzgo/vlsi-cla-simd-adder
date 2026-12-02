* testbenches/tb_nand3.sp: NAND3 truth table + FO4 delay (Sahej Goel, 2025112004)

.include ../models/TSMC_180nm.txt
.param SUPPLY=1.8
.param LAMBDA=0.09u
.param T=1n
.global vdd gnd
.include ../circuits/gates.sp

Vdd vdd 0 {SUPPLY}

* ---- (1) truth table: slot k holds combination k (a = LSB)
Va a 0 PULSE(0 {SUPPLY} {T}   50p 50p {T-50p}   {2*T})
Vb b 0 PULSE(0 {SUPPLY} {2*T} 50p 50p {2*T-50p} {4*T})
Vc c 0 PULSE(0 {SUPPLY} {4*T} 50p 50p {4*T-50p} {8*T})
Xdut a b c y vdd gnd nand3
Xl1 y vdd vdd l1 vdd gnd nand3
Xl2 y vdd vdd l2 vdd gnd nand3
Xl3 y vdd vdd l3 vdd gnd nand3
Xl4 y vdd vdd l4 vdd gnd nand3

* ---- (2) delay: toggle one input, others held at 1, FO4 load
Vx x 0 PULSE(0 {SUPPLY} 1n 50p 50p 2n 4n)
Xda x vdd vdd ya vdd gnd nand3
Xa1 ya vdd vdd la1 vdd gnd nand3
Xa2 ya vdd vdd la2 vdd gnd nand3
Xa3 ya vdd vdd la3 vdd gnd nand3
Xa4 ya vdd vdd la4 vdd gnd nand3
Xdc vdd vdd x yc vdd gnd nand3
Xc1 yc vdd vdd lc1 vdd gnd nand3
Xc2 yc vdd vdd lc2 vdd gnd nand3
Xc3 yc vdd vdd lc3 vdd gnd nand3
Xc4 yc vdd vdd lc4 vdd gnd nand3

.tran 1p 9n

.meas tran tphl_a TRIG v(x) VAL={SUPPLY/2} RISE=1 TARG v(ya) VAL={SUPPLY/2} FALL=1
.meas tran tplh_a TRIG v(x) VAL={SUPPLY/2} FALL=1 TARG v(ya) VAL={SUPPLY/2} RISE=1
.meas tran tphl_c TRIG v(x) VAL={SUPPLY/2} RISE=1 TARG v(yc) VAL={SUPPLY/2} FALL=1
.meas tran tplh_c TRIG v(x) VAL={SUPPLY/2} FALL=1 TARG v(yc) VAL={SUPPLY/2} RISE=1

.control
run
set wr_singlescale
set wr_vecnames
wrdata out/nand3_truth.txt v(a) v(b) v(c) v(y)
set color0 = white
set color1 = black
set curplottitle = Sahej_Goel-2025112004-Q3-gates-nand3-truth
plot v(y) v(a)+2 v(b)+4 v(c)+6
set curplottitle = Sahej_Goel-2025112004-Q3-gates-nand3-delay
plot v(x)+2 v(ya) v(yc) xlimit 0 5n
.endc
.end
