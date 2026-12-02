* testbenches/tb_tinv.sp: t inverter (3x: 30/60) schematic vs layout, driving t1's real load (Sahej Goel, 2025112004)

.include ../models/TSMC_180nm.txt
.param SUPPLY=1.8
.param LAMBDA=0.09u
.global vdd gnd
.include ../circuits/gates.sp
.include ../extracted_netlists/cells/L_tinv.spice
.include pg_loads.sp
Vdd vdd 0 {SUPPLY}
Vx x 0 PULSE(0 {SUPPLY} 1n 50p 50p 2n 4n)
Xs x ys vdd gnd inv wn=30 wp=60
XLs ys vdd gnd load_t1
Xl x yl vdd gnd L_tinv
XLl yl vdd gnd load_t1
.tran 1p 5n
.meas tran sch_tphl TRIG v(x) VAL={SUPPLY/2} RISE=1 TARG v(ys) VAL={SUPPLY/2} FALL=1
.meas tran sch_tplh TRIG v(x) VAL={SUPPLY/2} FALL=1 TARG v(ys) VAL={SUPPLY/2} RISE=1
.meas tran lay_tphl TRIG v(x) VAL={SUPPLY/2} RISE=1 TARG v(yl) VAL={SUPPLY/2} FALL=1
.meas tran lay_tplh TRIG v(x) VAL={SUPPLY/2} FALL=1 TARG v(yl) VAL={SUPPLY/2} RISE=1
.meas tran lay_lo FIND v(yl) AT=2.5n
.meas tran lay_hi FIND v(yl) AT=4.5n
.control
run
set color0 = white
set color1 = black
set curplottitle = Sahej_Goel-2025112004-Q5-tinv-sch-vs-layout
plot v(x)+2 v(ys) v(yl)
.endc
.end
