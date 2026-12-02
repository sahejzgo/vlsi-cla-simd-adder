* testbenches/tb_xor2.sp: XOR2 truth table + FO4 delay (Sahej Goel, 2025112004)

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
Xdut a b y vdd gnd xor2
Xl1 y gnd l1 vdd gnd xor2
Xl2 y gnd l2 vdd gnd xor2
Xl3 y gnd l3 vdd gnd xor2
Xl4 y gnd l4 vdd gnd xor2

* ---- (2) delay a -> y, FO4 load
Vx x 0 PULSE(0 {SUPPLY} 1n 50p 50p 2n 4n)
Xd0 x gnd y0 vdd gnd xor2
X01 y0 gnd l01 vdd gnd xor2
X02 y0 gnd l02 vdd gnd xor2
X03 y0 gnd l03 vdd gnd xor2
X04 y0 gnd l04 vdd gnd xor2
Xd1 x vdd y1 vdd gnd xor2
X11 y1 gnd l11 vdd gnd xor2
X12 y1 gnd l12 vdd gnd xor2
X13 y1 gnd l13 vdd gnd xor2
X14 y1 gnd l14 vdd gnd xor2

.tran 1p 5n

.meas tran tplh_b0 TRIG v(x) VAL={SUPPLY/2} RISE=1 TARG v(y0) VAL={SUPPLY/2} RISE=1
.meas tran tphl_b0 TRIG v(x) VAL={SUPPLY/2} FALL=1 TARG v(y0) VAL={SUPPLY/2} FALL=1
.meas tran tphl_b1 TRIG v(x) VAL={SUPPLY/2} RISE=1 TARG v(y1) VAL={SUPPLY/2} FALL=1
.meas tran tplh_b1 TRIG v(x) VAL={SUPPLY/2} FALL=1 TARG v(y1) VAL={SUPPLY/2} RISE=1

.control
run
set wr_singlescale
set wr_vecnames
wrdata out/xor2_truth.txt v(a) v(b) v(y)
set color0 = white
set color1 = black
set curplottitle = Sahej_Goel-2025112004-Q3-gates-xor2-truth
plot v(y) v(a)+2 v(b)+4
set curplottitle = Sahej_Goel-2025112004-Q3-gates-xor2-delay
plot v(x)+2 v(y0) v(y1)
.endc
.end
