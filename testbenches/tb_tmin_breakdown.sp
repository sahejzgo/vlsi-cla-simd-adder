* testbenches/tb_tmin_breakdown.sp: post-layout Tmin breakdown for the vector that fails first at 980 ps

.include ../models/TSMC_180nm.txt
.param SUPPLY=1.8
.param LAMBDA=0.09u
.global vdd gnd
.include ../circuits/gates.sp
.include out/L_top4.sp
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 0.5n 30p 30p 0.97n 2n)
Va0 a0 0 PWL(0 {SUPPLY} 1.475n {SUPPLY} 1.525n 0)
Va1 a1 0 {SUPPLY}
Va2 a2 0 {SUPPLY}
Va3 a3 0 0
Vb0 b0 0 {SUPPLY}
Vb1 b1 0 0
Vb2 b2 0 0
Vb3 b3 0 0
Vc0 c0 0 0
Xtop a0 a1 a2 a3 b0 b1 b2 b3 c0 clk s0 s1 s2 s3 c4 vdd gnd L_top4
.tran 1p 4.4n
.meas tran t_clkq TRIG v(clk) VAL={SUPPLY/2} RISE=2 TARG v(xtop.ia0) VAL={SUPPLY/2} TD=2.5n FALL=1
.meas tran t_gb0 TRIG v(xtop.ia0) VAL={SUPPLY/2} TD=2.5n FALL=1 TARG v(xtop.gb0) VAL={SUPPLY/2} TD=2.5n CROSS=LAST
.meas tran t_g0  TRIG v(xtop.ia0) VAL={SUPPLY/2} TD=2.5n FALL=1 TARG v(xtop.g0)  VAL={SUPPLY/2} TD=2.5n CROSS=LAST
.meas tran t_n3b TRIG v(xtop.ia0) VAL={SUPPLY/2} TD=2.5n FALL=1 TARG v(xtop.n3b) VAL={SUPPLY/2} TD=2.5n CROSS=LAST
.meas tran t_c3  TRIG v(xtop.ia0) VAL={SUPPLY/2} TD=2.5n FALL=1 TARG v(xtop.c3)  VAL={SUPPLY/2} TD=2.5n CROSS=LAST
.meas tran t_ss3 TRIG v(xtop.ia0) VAL={SUPPLY/2} TD=2.5n FALL=1 TARG v(xtop.ss3) VAL={SUPPLY/2} TD=2.5n CROSS=LAST
.meas tran t_edge_to_ss3 TRIG v(clk) VAL={SUPPLY/2} RISE=2 TARG v(xtop.ss3) VAL={SUPPLY/2} TD=2.5n CROSS=LAST
.meas tran fin_ss3 FIND v(xtop.ss3) AT=4.3n
.end
