* testbenches/tb_nand4.sp: NAND4 truth table + FO4 delay (Sahej Goel, 2025112004)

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
Vd d 0 PULSE(0 {SUPPLY} {8*T} 50p 50p {8*T-50p} {16*T})
Xdut a b c d y vdd gnd nand4
Xl1 y vdd vdd vdd l1 vdd gnd nand4
Xl2 y vdd vdd vdd l2 vdd gnd nand4
Xl3 y vdd vdd vdd l3 vdd gnd nand4
Xl4 y vdd vdd vdd l4 vdd gnd nand4

* ---- (2) delay: toggle one input, others held at 1, FO4 load
Vx x 0 PULSE(0 {SUPPLY} 1n 50p 50p 2n 4n)
Xda x vdd vdd vdd ya vdd gnd nand4
Xa1 ya vdd vdd vdd la1 vdd gnd nand4
Xa2 ya vdd vdd vdd la2 vdd gnd nand4
Xa3 ya vdd vdd vdd la3 vdd gnd nand4
Xa4 ya vdd vdd vdd la4 vdd gnd nand4
Xdd vdd vdd vdd x yd vdd gnd nand4
Xd1 yd vdd vdd vdd ld1 vdd gnd nand4
Xd2 yd vdd vdd vdd ld2 vdd gnd nand4
Xd3 yd vdd vdd vdd ld3 vdd gnd nand4
Xd4 yd vdd vdd vdd ld4 vdd gnd nand4

.tran 1p 17n

.meas tran tphl_a TRIG v(x) VAL={SUPPLY/2} RISE=1 TARG v(ya) VAL={SUPPLY/2} FALL=1
.meas tran tplh_a TRIG v(x) VAL={SUPPLY/2} FALL=1 TARG v(ya) VAL={SUPPLY/2} RISE=1
.meas tran tphl_d TRIG v(x) VAL={SUPPLY/2} RISE=1 TARG v(yd) VAL={SUPPLY/2} FALL=1
.meas tran tplh_d TRIG v(x) VAL={SUPPLY/2} FALL=1 TARG v(yd) VAL={SUPPLY/2} RISE=1

.control
run
set wr_singlescale
set wr_vecnames
wrdata out/nand4_truth.txt v(a) v(b) v(c) v(d) v(y)
set color0 = white
set color1 = black
set curplottitle = Sahej_Goel-2025112004-Q3-gates-nand4-truth
plot v(y) v(a)+2 v(b)+4 v(c)+6 v(d)+8
set curplottitle = Sahej_Goel-2025112004-Q3-gates-nand4-delay
plot v(x)+2 v(ya) v(yd) xlimit 0 5n
.endc
.end
