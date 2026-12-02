* testbenches/simd_top.sp: registered Part II adders (input DFFs -> adder -> output DFFs) (Sahej Goel, 2025112004)

.subckt reg8_base a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0 clk
+ s0 s1 s2 s3 s4 s5 s6 s7 cout0 cout1 vdd gnd
XIa0 a0 clk ia0 x0 vdd gnd dff
XIa1 a1 clk ia1 x1 vdd gnd dff
XIa2 a2 clk ia2 x2 vdd gnd dff
XIa3 a3 clk ia3 x3 vdd gnd dff
XIa4 a4 clk ia4 x4 vdd gnd dff
XIa5 a5 clk ia5 x5 vdd gnd dff
XIa6 a6 clk ia6 x6 vdd gnd dff
XIa7 a7 clk ia7 x7 vdd gnd dff
XIb0 b0 clk ib0 y0 vdd gnd dff
XIb1 b1 clk ib1 y1 vdd gnd dff
XIb2 b2 clk ib2 y2 vdd gnd dff
XIb3 b3 clk ib3 y3 vdd gnd dff
XIb4 b4 clk ib4 y4 vdd gnd dff
XIb5 b5 clk ib5 y5 vdd gnd dff
XIb6 b6 clk ib6 y6 vdd gnd dff
XIb7 b7 clk ib7 y7 vdd gnd dff
XIc0 cin0 clk ic0 z0 vdd gnd dff
Xadd ia0 ia1 ia2 ia3 ia4 ia5 ia6 ia7 ib0 ib1 ib2 ib3 ib4 ib5 ib6 ib7 ic0
+ ss0 ss1 ss2 ss3 ss4 ss5 ss6 ss7 sco0 sco1 vdd gnd base8
XO0 ss0 clk s0 w0 vdd gnd dff
XO1 ss1 clk s1 w1 vdd gnd dff
XO2 ss2 clk s2 w2 vdd gnd dff
XO3 ss3 clk s3 w3 vdd gnd dff
XO4 ss4 clk s4 w4 vdd gnd dff
XO5 ss5 clk s5 w5 vdd gnd dff
XO6 ss6 clk s6 w6 vdd gnd dff
XO7 ss7 clk s7 w7 vdd gnd dff
XO8 sco0 clk cout0 w8 vdd gnd dff
XO9 sco1 clk cout1 w9 vdd gnd dff
.ends reg8_base

.subckt reg8_simd a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin0 simd_mode clk
+ s0 s1 s2 s3 s4 s5 s6 s7 cout0 cout1 vdd gnd
XIa0 a0 clk ia0 x0 vdd gnd dff
XIa1 a1 clk ia1 x1 vdd gnd dff
XIa2 a2 clk ia2 x2 vdd gnd dff
XIa3 a3 clk ia3 x3 vdd gnd dff
XIa4 a4 clk ia4 x4 vdd gnd dff
XIa5 a5 clk ia5 x5 vdd gnd dff
XIa6 a6 clk ia6 x6 vdd gnd dff
XIa7 a7 clk ia7 x7 vdd gnd dff
XIb0 b0 clk ib0 y0 vdd gnd dff
XIb1 b1 clk ib1 y1 vdd gnd dff
XIb2 b2 clk ib2 y2 vdd gnd dff
XIb3 b3 clk ib3 y3 vdd gnd dff
XIb4 b4 clk ib4 y4 vdd gnd dff
XIb5 b5 clk ib5 y5 vdd gnd dff
XIb6 b6 clk ib6 y6 vdd gnd dff
XIb7 b7 clk ib7 y7 vdd gnd dff
XIc0 cin0 clk ic0 z0 vdd gnd dff
Xadd ia0 ia1 ia2 ia3 ia4 ia5 ia6 ia7 ib0 ib1 ib2 ib3 ib4 ib5 ib6 ib7 ic0 simd_mode
+ ss0 ss1 ss2 ss3 ss4 ss5 ss6 ss7 sco0 sco1 vdd gnd simd8
XO0 ss0 clk s0 w0 vdd gnd dff
XO1 ss1 clk s1 w1 vdd gnd dff
XO2 ss2 clk s2 w2 vdd gnd dff
XO3 ss3 clk s3 w3 vdd gnd dff
XO4 ss4 clk s4 w4 vdd gnd dff
XO5 ss5 clk s5 w5 vdd gnd dff
XO6 ss6 clk s6 w6 vdd gnd dff
XO7 ss7 clk s7 w7 vdd gnd dff
XO8 sco0 clk cout0 w8 vdd gnd dff
XO9 sco1 clk cout1 w9 vdd gnd dff
.ends reg8_simd
