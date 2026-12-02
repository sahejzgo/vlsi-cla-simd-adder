* testbenches/tb_q9rev_L.sp: REVERSE Q9 vector (c0 1->0) on the REGISTERED adder (L): A=1111, B=0000 (Sahej Goel, 2025112004)

.include ../models/TSMC_180nm.txt
.param SUPPLY=1.8
.param LAMBDA=0.09u
.global vdd gnd
.include ../circuits/gates.sp
.include out/L_top4.sp
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 0.5n 30p 30p 0.97n 2n)
Vc0 c0 0 PWL(0 {SUPPLY} 1.475n {SUPPLY} 1.525n 0)
Xtop a0 a1 a2 a3 b0 b1 b2 b3 c0 clk s0 s1 s2 s3 c4 vdd gnd L_top4

Va0 a0 0 {SUPPLY}
Va1 a1 0 {SUPPLY}
Va2 a2 0 {SUPPLY}
Va3 a3 0 {SUPPLY}
Vb0 b0 0 0
Vb1 b1 0 0
Vb2 b2 0 0
Vb3 b3 0 0
.tran 1p 4.4n
.meas tran ic0_cq TRIG v(clk) VAL={SUPPLY/2} RISE=2 TARG v(xtop.ic0) VAL={SUPPLY/2} TD=2.5n FALL=1
.meas tran rev_s0 TRIG v(xtop.ic0) VAL={SUPPLY/2} TD=2.5n FALL=1 TARG v(xtop.ss0) VAL={SUPPLY/2} TD=2.5n CROSS=LAST
.meas tran rev_s1 TRIG v(xtop.ic0) VAL={SUPPLY/2} TD=2.5n FALL=1 TARG v(xtop.ss1) VAL={SUPPLY/2} TD=2.5n CROSS=LAST
.meas tran rev_s2 TRIG v(xtop.ic0) VAL={SUPPLY/2} TD=2.5n FALL=1 TARG v(xtop.ss2) VAL={SUPPLY/2} TD=2.5n CROSS=LAST
.meas tran rev_s3 TRIG v(xtop.ic0) VAL={SUPPLY/2} TD=2.5n FALL=1 TARG v(xtop.ss3) VAL={SUPPLY/2} TD=2.5n CROSS=LAST
.meas tran rev_c4 TRIG v(xtop.ic0) VAL={SUPPLY/2} TD=2.5n FALL=1 TARG v(xtop.sc4) VAL={SUPPLY/2} TD=2.5n CROSS=LAST
.meas tran fin_s3 FIND v(xtop.ss3) AT=4.4n
.meas tran fin_c4 FIND v(xtop.sc4) AT=4.4n
.control
run
set color0 = white
set color1 = black
set curplottitle = Sahej_Goel-2025112004-Q9-q9reverse-registered-L
plot v(clk)+12 v(xtop.ic0)+10 v(xtop.sc4)+8 v(xtop.ss3)+6 v(xtop.ss2)+4 v(xtop.ss1)+2 v(xtop.ss0) xlimit 2.4n 3.4n
.endc
.end
