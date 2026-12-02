* testbenches/ltb_inv.sp: post-layout (extracted layout) version of tb_inv.sp: INV truth table + FO4 delay (Sahej Goel, 2025112004)

.include ../models/TSMC_180nm.txt
.param SUPPLY=1.8
.param LAMBDA=0.09u
.param T=1n
.global vdd gnd
.include ../circuits/gates.sp
.include ../extracted_netlists/cells/L_inv.spice

Vdd vdd 0 {SUPPLY}

* ---- truth table + delay (1 input, so the same copy does both)
Va a 0 PULSE(0 {SUPPLY} {T} 50p 50p {T-50p} {2*T})
Xdut a y vdd gnd L_inv
Xl1 y l1 vdd gnd inv
Xl2 y l2 vdd gnd inv
Xl3 y l3 vdd gnd inv
Xl4 y l4 vdd gnd inv

.tran 1p 4n

.meas tran tphl TRIG v(a) VAL={SUPPLY/2} RISE=1 TARG v(y) VAL={SUPPLY/2} FALL=1
.meas tran tplh TRIG v(a) VAL={SUPPLY/2} FALL=1 TARG v(y) VAL={SUPPLY/2} RISE=1

.control
run
set wr_singlescale
set wr_vecnames
wrdata out/L_inv_truth.txt v(a) v(y)
.endc
.end
