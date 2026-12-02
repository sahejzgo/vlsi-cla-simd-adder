* testbenches/tb_gate.sp: Part II carry-gating cell, schematic vs layout, both modes (Sahej Goel, 2025112004)

.include ../models/TSMC_180nm.txt
.param SUPPLY=1.8
.param LAMBDA=0.09u
.global vdd gnd
.include ../circuits/gates.sp
.include ../circuits/pg.sp
.include ../circuits/cla.sp
.include ../circuits/sum.sp
.include ../circuits/cla4.sp
.include ../circuits/simd.sp
.include ../extracted_netlists/blocks/gate.spice
.subckt cin1_load n vdd gnd
X1 vdd n l1 vdd gnd nand2
X2 vdd vdd n l2 vdd gnd nand3
X3 vdd vdd vdd n l3 vdd gnd nand4
X4 vdd vdd vdd vdd n l4 vdd gnd nand5
X5 n gnd l5 vdd gnd xor2
.ends cin1_load
Vdd vdd 0 {SUPPLY}
Vc cout0 0 PULSE(0 {SUPPLY} 1n 50p 50p 2n 4n)
Xs0 cout0 gnd cs0 vdd gnd simd_gate
XLs0 cs0 vdd gnd cin1_load
Xl0 cout0 gnd cl0 vdd gnd gate
XLl0 cl0 vdd gnd cin1_load
Xs1 cout0 vdd cs1 vdd gnd simd_gate
XLs1 cs1 vdd gnd cin1_load
Xl1 cout0 vdd cl1 vdd gnd gate
XLl1 cl1 vdd gnd cin1_load
.tran 1p 5n
.meas tran sch_tplh TRIG v(cout0) VAL={SUPPLY/2} RISE=1 TARG v(cs0) VAL={SUPPLY/2} RISE=1
.meas tran sch_tphl TRIG v(cout0) VAL={SUPPLY/2} FALL=1 TARG v(cs0) VAL={SUPPLY/2} FALL=1
.meas tran lay_tplh TRIG v(cout0) VAL={SUPPLY/2} RISE=1 TARG v(cl0) VAL={SUPPLY/2} RISE=1
.meas tran lay_tphl TRIG v(cout0) VAL={SUPPLY/2} FALL=1 TARG v(cl0) VAL={SUPPLY/2} FALL=1
.meas tran sch_m1_max MAX v(cs1)
.meas tran lay_m1_max MAX v(cl1)
.meas tran lay_m0_hi FIND v(cl0) AT=2.5n
.meas tran lay_m0_lo FIND v(cl0) AT=4.5n
.control
run
set color0 = white
set color1 = black
set curplottitle = Sahej_Goel-2025112004-PartII-gatingcell
plot v(cout0)+4 v(cs0)+2 v(cl0)+2 v(cs1) v(cl1)
.endc
.end
