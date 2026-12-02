* testbenches/tb_nand5.sp: NAND5 truth table + FO4 delay (Sahej Goel, 2025112004)

.include ../models/TSMC_180nm.txt
.param SUPPLY=1.8
.param LAMBDA=0.09u
.param T=1n
.global vdd gnd
.include ../circuits/gates.sp

Vdd vdd 0 {SUPPLY}

* ---- (1) truth table: slot k holds combination k (a = LSB), 32 slots
Va a 0 PULSE(0 {SUPPLY} {T}    50p 50p {T-50p}    {2*T})
Vb b 0 PULSE(0 {SUPPLY} {2*T}  50p 50p {2*T-50p}  {4*T})
Vc c 0 PULSE(0 {SUPPLY} {4*T}  50p 50p {4*T-50p}  {8*T})
Vd d 0 PULSE(0 {SUPPLY} {8*T}  50p 50p {8*T-50p}  {16*T})
Ve e 0 PULSE(0 {SUPPLY} {16*T} 50p 50p {16*T-50p} {32*T})
Xdut a b c d e y vdd gnd nand5
Xl1 y vdd vdd vdd vdd l1 vdd gnd nand5
Xl2 y vdd vdd vdd vdd l2 vdd gnd nand5
Xl3 y vdd vdd vdd vdd l3 vdd gnd nand5
Xl4 y vdd vdd vdd vdd l4 vdd gnd nand5

* ---- (2) delay: toggle one input, others held at 1, FO4 load
Vx x 0 PULSE(0 {SUPPLY} 1n 50p 50p 2n 4n)
Xda x vdd vdd vdd vdd ya vdd gnd nand5
Xa1 ya vdd vdd vdd vdd la1 vdd gnd nand5
Xa2 ya vdd vdd vdd vdd la2 vdd gnd nand5
Xa3 ya vdd vdd vdd vdd la3 vdd gnd nand5
Xa4 ya vdd vdd vdd vdd la4 vdd gnd nand5
Xde vdd vdd vdd vdd x ye vdd gnd nand5
Xe1 ye vdd vdd vdd vdd le1 vdd gnd nand5
Xe2 ye vdd vdd vdd vdd le2 vdd gnd nand5
Xe3 ye vdd vdd vdd vdd le3 vdd gnd nand5
Xe4 ye vdd vdd vdd vdd le4 vdd gnd nand5

.tran 1p 33n

.meas tran tphl_a TRIG v(x) VAL={SUPPLY/2} RISE=1 TARG v(ya) VAL={SUPPLY/2} FALL=1
.meas tran tplh_a TRIG v(x) VAL={SUPPLY/2} FALL=1 TARG v(ya) VAL={SUPPLY/2} RISE=1
.meas tran tphl_e TRIG v(x) VAL={SUPPLY/2} RISE=1 TARG v(ye) VAL={SUPPLY/2} FALL=1
.meas tran tplh_e TRIG v(x) VAL={SUPPLY/2} FALL=1 TARG v(ye) VAL={SUPPLY/2} RISE=1

.control
run
set wr_singlescale
set wr_vecnames
wrdata out/nand5_truth.txt v(a) v(b) v(c) v(d) v(e) v(y)
set color0 = white
set color1 = black
set curplottitle = Sahej_Goel-2025112004-Q3-gates-nand5-truth
plot v(y) v(a)+2 v(b)+4 v(c)+6 v(d)+8 v(e)+10
set curplottitle = Sahej_Goel-2025112004-Q3-gates-nand5-delay
plot v(x)+2 v(ya) v(ye) xlimit 0 5n
.endc
.end
