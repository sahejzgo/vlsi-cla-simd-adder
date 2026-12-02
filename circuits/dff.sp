* circuits/dff.sp: positive-edge TSPC D flip-flop, Yuan & Svensson, JSSC 1989 (Sahej Goel, 2025112004)
* Ports: d clk q qb vdd gnd. Stage 1 P-C2MOS (node a), stage 2 N-precharge (b), stage 3 N-C2MOS (qb), q = INV(qb).
* Sizes: wp1 = 40, wn1 = 10; wp2 = 20, wn2 = 40; wp3 = 40, wn3 = 20; output inverter 20/40 (2x).

.subckt dff d clk q qb vdd gnd wp1=40 wn1=10 wp2=20 wn2=40 wp3=40 wn3=20 wno=20 wpo=40
* ---- stage 1
M1p x   d   vdd vdd CMOSP W={wp1*LAMBDA} L={2*LAMBDA}
+ AD={5*wp1*LAMBDA*LAMBDA} AS={5*wp1*LAMBDA*LAMBDA} PD={(2*wp1+10)*LAMBDA} PS={(2*wp1+10)*LAMBDA}
M2p a   clk x   vdd CMOSP W={wp1*LAMBDA} L={2*LAMBDA}
+ AD={5*wp1*LAMBDA*LAMBDA} AS={5*wp1*LAMBDA*LAMBDA} PD={(2*wp1+10)*LAMBDA} PS={(2*wp1+10)*LAMBDA}
M1n a   d   gnd gnd CMOSN W={wn1*LAMBDA} L={2*LAMBDA}
+ AD={5*wn1*LAMBDA*LAMBDA} AS={5*wn1*LAMBDA*LAMBDA} PD={(2*wn1+10)*LAMBDA} PS={(2*wn1+10)*LAMBDA}
* ---- stage 2
M3p b   clk vdd vdd CMOSP W={wp2*LAMBDA} L={2*LAMBDA}
+ AD={5*wp2*LAMBDA*LAMBDA} AS={5*wp2*LAMBDA*LAMBDA} PD={(2*wp2+10)*LAMBDA} PS={(2*wp2+10)*LAMBDA}
M2n b   a   y   gnd CMOSN W={wn2*LAMBDA} L={2*LAMBDA}
+ AD={5*wn2*LAMBDA*LAMBDA} AS={5*wn2*LAMBDA*LAMBDA} PD={(2*wn2+10)*LAMBDA} PS={(2*wn2+10)*LAMBDA}
M3n y   clk gnd gnd CMOSN W={wn2*LAMBDA} L={2*LAMBDA}
+ AD={5*wn2*LAMBDA*LAMBDA} AS={5*wn2*LAMBDA*LAMBDA} PD={(2*wn2+10)*LAMBDA} PS={(2*wn2+10)*LAMBDA}
* ---- stage 3
M4p qb  b   vdd vdd CMOSP W={wp3*LAMBDA} L={2*LAMBDA}
+ AD={5*wp3*LAMBDA*LAMBDA} AS={5*wp3*LAMBDA*LAMBDA} PD={(2*wp3+10)*LAMBDA} PS={(2*wp3+10)*LAMBDA}
M4n qb  b   z   gnd CMOSN W={wn3*LAMBDA} L={2*LAMBDA}
+ AD={5*wn3*LAMBDA*LAMBDA} AS={5*wn3*LAMBDA*LAMBDA} PD={(2*wn3+10)*LAMBDA} PS={(2*wn3+10)*LAMBDA}
M5n z   clk gnd gnd CMOSN W={wn3*LAMBDA} L={2*LAMBDA}
+ AD={5*wn3*LAMBDA*LAMBDA} AS={5*wn3*LAMBDA*LAMBDA} PD={(2*wn3+10)*LAMBDA} PS={(2*wn3+10)*LAMBDA}
* ---- output inverter
Xo qb q vdd gnd inv wn={wno} wp={wpo}
.ends dff
