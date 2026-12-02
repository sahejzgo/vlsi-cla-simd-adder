* testbenches/tb_sum.sp: Sum block truth table + c -> s delays, both XOR pin orders (Sahej Goel, 2025112004)

.include ../models/TSMC_180nm.txt
.param SUPPLY=1.8
.param LAMBDA=0.09u
.param T=1n
.global vdd gnd
.include ../circuits/gates.sp
.include ../circuits/sum.sp

Vdd vdd 0 {SUPPLY}

* ---- (1) truth table: every bit gets the same pattern, slot k = combination k (p = LSB)
Vp p 0 PULSE(0 {SUPPLY} {T}   50p 50p {T-50p}   {2*T})
Vc c 0 PULSE(0 {SUPPLY} {2*T} 50p 50p {2*T-50p} {4*T})
Xsum p p p p c c c c s0 s1 s2 s3 vdd gnd sum_block
XL0 s0 l0 vdd gnd inv
XL1 s1 l1 vdd gnd inv
XL2 s2 l2 vdd gnd inv
XL3 s3 l3 vdd gnd inv

* ---- (2) c -> s delay: c toggles (x), p held at 1 or 0, spec load inverter
Vx x 0 PULSE(0 {SUPPLY} 1n 50p 50p 2n 4n)
Xs1 vdd x s_pc_p1 vdd gnd xor2
XLs1 s_pc_p1 ls1 vdd gnd inv
Xs0 gnd x s_pc_p0 vdd gnd xor2
XLs0 s_pc_p0 ls0 vdd gnd inv
Xw1 x vdd s_cp_p1 vdd gnd xor2
XLw1 s_cp_p1 lw1 vdd gnd inv
Xw0 x gnd s_cp_p0 vdd gnd xor2
XLw0 s_cp_p0 lw0 vdd gnd inv

.tran 1p 5n

.meas tran pc_p1_tphl TRIG v(x) VAL={SUPPLY/2} RISE=1 TARG v(s_pc_p1) VAL={SUPPLY/2} FALL=1
.meas tran pc_p1_tplh TRIG v(x) VAL={SUPPLY/2} FALL=1 TARG v(s_pc_p1) VAL={SUPPLY/2} RISE=1
.meas tran cp_p1_tphl TRIG v(x) VAL={SUPPLY/2} RISE=1 TARG v(s_cp_p1) VAL={SUPPLY/2} FALL=1
.meas tran cp_p1_tplh TRIG v(x) VAL={SUPPLY/2} FALL=1 TARG v(s_cp_p1) VAL={SUPPLY/2} RISE=1
.meas tran pc_p0_tplh TRIG v(x) VAL={SUPPLY/2} RISE=1 TARG v(s_pc_p0) VAL={SUPPLY/2} RISE=1
.meas tran pc_p0_tphl TRIG v(x) VAL={SUPPLY/2} FALL=1 TARG v(s_pc_p0) VAL={SUPPLY/2} FALL=1
.meas tran cp_p0_tplh TRIG v(x) VAL={SUPPLY/2} RISE=1 TARG v(s_cp_p0) VAL={SUPPLY/2} RISE=1
.meas tran cp_p0_tphl TRIG v(x) VAL={SUPPLY/2} FALL=1 TARG v(s_cp_p0) VAL={SUPPLY/2} FALL=1

.control
run
set wr_singlescale
set wr_vecnames
wrdata out/sum_bit0.txt v(p) v(c) v(s0)
wrdata out/sum_bit1.txt v(p) v(c) v(s1)
wrdata out/sum_bit2.txt v(p) v(c) v(s2)
wrdata out/sum_bit3.txt v(p) v(c) v(s3)
set color0 = white
set color1 = black
set curplottitle = Sahej_Goel-2025112004-Q3-sum-truth
plot v(s0) v(s3)+2 v(c)+4 v(p)+6
set curplottitle = Sahej_Goel-2025112004-Q3-sum-delay
plot v(x)+4 v(s_pc_p1)+2 v(s_cp_p1)+2 v(s_pc_p0) v(s_cp_p0)
.endc
.end
