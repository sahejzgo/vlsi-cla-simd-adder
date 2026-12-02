* testbenches/tb_worst_breakdown.sp: per-stage delays of the worst vector after A2 (Sahej Goel, 2025112004)

.include ../models/TSMC_180nm.txt
.param SUPPLY=1.8
.param LAMBDA=0.09u
.global vdd gnd
.include ../circuits/gates.sp
.include ../circuits/pg.sp
.include ../circuits/cla.sp
.include ../circuits/sum.sp
.include ../circuits/cla4.sp
Vdd vdd 0 {SUPPLY}
Vdn dn 0 PWL(0 {SUPPLY} 1n {SUPPLY} 1.05n 0)
X1 gnd vdd vdd gnd dn gnd gnd gnd vdd s0 s1 s2 s3 c4 vdd gnd cla4
XL0 s0 l0 vdd gnd inv
XL1 s1 l1 vdd gnd inv
XL2 s2 l2 vdd gnd inv
XL3 s3 l3 vdd gnd inv
XL4 c4 l4 vdd gnd inv
.tran 1p 3n
.meas tran t_b0_to_t0  TRIG v(dn) VAL=0.9 FALL=1 TARG v(x1.t0) VAL=0.9 CROSS=LAST
.meas tran t_b0_to_n3a TRIG v(dn) VAL=0.9 FALL=1 TARG v(x1.xcla.n3a) VAL=0.9 CROSS=LAST
.meas tran t_b0_to_c3  TRIG v(dn) VAL=0.9 FALL=1 TARG v(x1.c3) VAL=0.9 CROSS=LAST
.meas tran t_b0_to_s3  TRIG v(dn) VAL=0.9 FALL=1 TARG v(s3) VAL=0.9 CROSS=LAST
.meas tran t_b0_to_p0  TRIG v(dn) VAL=0.9 FALL=1 TARG v(x1.p0) VAL=0.9 CROSS=LAST
.end
