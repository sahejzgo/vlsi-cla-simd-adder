* testbenches/ltb_nand3.sp: post-layout (extracted layout) version of tb_nand3.sp: NAND3 truth table + FO4 delay (Sahej Goel, 2025112004)

.include ../models/TSMC_180nm.txt
.param SUPPLY=1.8
.param LAMBDA=0.09u
.param T=1n
.global vdd gnd
.include ../circuits/gates.sp
.include ../extracted_netlists/cells/L_nand3.spice

Vdd vdd 0 {SUPPLY}

* ---- (1) truth table: slot k holds combination k (a = LSB)
Va a 0 PULSE(0 {SUPPLY} {T}   50p 50p {T-50p}   {2*T})
Vb b 0 PULSE(0 {SUPPLY} {2*T} 50p 50p {2*T-50p} {4*T})
Vc c 0 PULSE(0 {SUPPLY} {4*T} 50p 50p {4*T-50p} {8*T})
Xdut a b c y vdd gnd L_nand3
Xl1 y vdd vdd l1 vdd gnd nand3
Xl2 y vdd vdd l2 vdd gnd nand3
Xl3 y vdd vdd l3 vdd gnd nand3
Xl4 y vdd vdd l4 vdd gnd nand3

* ---- (2) delay: toggle one input, others held at 1, FO4 load
Vx x 0 PULSE(0 {SUPPLY} 1n 50p 50p 2n 4n)
Xda x vdd vdd ya vdd gnd L_nand3
Xa1 ya vdd vdd la1 vdd gnd nand3
Xa2 ya vdd vdd la2 vdd gnd nand3
Xa3 ya vdd vdd la3 vdd gnd nand3
Xa4 ya vdd vdd la4 vdd gnd nand3
Xdc vdd vdd x yc vdd gnd L_nand3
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
wrdata out/L_nand3_truth.txt v(a) v(b) v(c) v(y)
.endc
.end
