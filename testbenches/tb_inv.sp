* testbenches/tb_inv.sp: INV truth table + FO4 delay (Sahej Goel, 2025112004)

.include ../models/TSMC_180nm.txt
.param SUPPLY=1.8
.param LAMBDA=0.09u
.param T=1n
.global vdd gnd
.include ../circuits/gates.sp

Vdd vdd 0 {SUPPLY}

* ---- truth table + delay (1 input, so the same copy does both)
Va a 0 PULSE(0 {SUPPLY} {T} 50p 50p {T-50p} {2*T})
Xdut a y vdd gnd inv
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
wrdata out/inv_truth.txt v(a) v(y)
set color0 = white
set color1 = black
set curplottitle = Sahej_Goel-2025112004-Q3-gates-inv
plot v(y) v(a)+2
.endc
.end
