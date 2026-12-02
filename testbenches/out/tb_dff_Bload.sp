* testbenches/tb_dff.sp: TSPC DFF function test + nominal clock-to-Q (Sahej Goel, 2025112004)

.include ../../models/TSMC_180nm.txt
.param SUPPLY=1.8
.param LAMBDA=0.09u
.global vdd gnd
.include ../../circuits/gates.sp
.include ../../circuits/dff.sp

Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 1n 30p 30p {1n-30p} 2n)
Vd d 0 PWL(0 0  0.45n 0  0.5n {SUPPLY}
+ 4.45n {SUPPLY} 4.5n 0
+ 6.45n 0 6.5n {SUPPLY}
+ 8.45n {SUPPLY} 8.5n 0
+ 12.45n 0 12.5n {SUPPLY}
+ 14.45n {SUPPLY} 14.5n 0)

Xff d clk q qb vdd gnd dff
XLn q vdd ln vdd gnd nand2
XLx q gnd lx vdd gnd xor2
XLr q gnd lr vdd gnd nor2

.tran 1p 17n

.meas tran tcq_hl TRIG v(clk) VAL={SUPPLY/2} RISE=3 TARG v(q) VAL={SUPPLY/2} TD=5n FALL=1
.meas tran tcq_lh TRIG v(clk) VAL={SUPPLY/2} RISE=4 TARG v(q) VAL={SUPPLY/2} TD=7n RISE=1

.control
run
set wr_singlescale
set wr_vecnames
wrdata dff_func_Bload.txt v(clk) v(d) v(q) v(qb)
set color0 = white
set color1 = black
set curplottitle = Sahej_Goel-2025112004-Q3-dff-function
plot v(clk)+6 v(d)+4 v(q)+2 v(qb)
.endc
.end
