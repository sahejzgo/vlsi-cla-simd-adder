* testbenches/ltb_cla4.sp: post-layout (extracted layout) version of tb_cla4.sp: 4-bit adder, exhaustive function test (all 512 a, b, c0) (Sahej Goel, 2025112004)

.include ../models/TSMC_180nm.txt
.param SUPPLY=1.8
.param LAMBDA=0.09u
.param T=2n
.global vdd gnd
.include ../circuits/gates.sp
.include ../circuits/pg.sp
.include ../circuits/cla.sp
.include ../circuits/sum.sp
.include ../circuits/cla4.sp
.include out/L_cla4.sp

Vdd vdd 0 {SUPPLY}
Va0 a0 0 PULSE(0 {SUPPLY} {T}     50p 50p {T-50p}     {2*T})
Va1 a1 0 PULSE(0 {SUPPLY} {2*T}   50p 50p {2*T-50p}   {4*T})
Va2 a2 0 PULSE(0 {SUPPLY} {4*T}   50p 50p {4*T-50p}   {8*T})
Va3 a3 0 PULSE(0 {SUPPLY} {8*T}   50p 50p {8*T-50p}   {16*T})
Vb0 b0 0 PULSE(0 {SUPPLY} {16*T}  50p 50p {16*T-50p}  {32*T})
Vb1 b1 0 PULSE(0 {SUPPLY} {32*T}  50p 50p {32*T-50p}  {64*T})
Vb2 b2 0 PULSE(0 {SUPPLY} {64*T}  50p 50p {64*T-50p}  {128*T})
Vb3 b3 0 PULSE(0 {SUPPLY} {128*T} 50p 50p {128*T-50p} {256*T})
Vc0 c0 0 PULSE(0 {SUPPLY} {256*T} 50p 50p {256*T-50p} {512*T})

Xadd a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd gnd L_cla4
XL0 s0 l0 vdd gnd inv
XL1 s1 l1 vdd gnd inv
XL2 s2 l2 vdd gnd inv
XL3 s3 l3 vdd gnd inv
XL4 c4 l4 vdd gnd inv

.tran 5p {512*T}

.control
run
set wr_singlescale
set wr_vecnames
wrdata out/L_cla4_truth.txt v(a0) v(a1) v(a2) v(a3) v(b0) v(b1) v(b2) v(b3) v(c0) v(s0) v(s1) v(s2) v(s3) v(c4)
.endc
.end
