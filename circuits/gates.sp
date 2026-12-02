* circuits/gates.sp: static CMOS gate library (Sahej Goel, 2025112004)
* Ports: inputs..., output, vdd, gnd. Sizes in lambda (wn = each NMOS, wp = each PMOS); L = 2*lambda.
* Diffusion: AS = AD = 5*lambda*W, PS = PD = 2*W + 10*lambda. First input = transistor nearest the output.

.subckt inv a y vdd gnd wn=10 wp=20
Mp y a vdd vdd CMOSP W={wp*LAMBDA} L={2*LAMBDA}
+ AD={5*wp*LAMBDA*LAMBDA} AS={5*wp*LAMBDA*LAMBDA} PD={(2*wp+10)*LAMBDA} PS={(2*wp+10)*LAMBDA}
Mn y a gnd gnd CMOSN W={wn*LAMBDA} L={2*LAMBDA}
+ AD={5*wn*LAMBDA*LAMBDA} AS={5*wn*LAMBDA*LAMBDA} PD={(2*wn+10)*LAMBDA} PS={(2*wn+10)*LAMBDA}
.ends inv

* ---- NAND2
.subckt nand2 a b y vdd gnd wn=20 wp=20
Mpa y a vdd vdd CMOSP W={wp*LAMBDA} L={2*LAMBDA}
+ AD={5*wp*LAMBDA*LAMBDA} AS={5*wp*LAMBDA*LAMBDA} PD={(2*wp+10)*LAMBDA} PS={(2*wp+10)*LAMBDA}
Mpb y b vdd vdd CMOSP W={wp*LAMBDA} L={2*LAMBDA}
+ AD={5*wp*LAMBDA*LAMBDA} AS={5*wp*LAMBDA*LAMBDA} PD={(2*wp+10)*LAMBDA} PS={(2*wp+10)*LAMBDA}
Mna y  a n1  gnd CMOSN W={wn*LAMBDA} L={2*LAMBDA}
+ AD={5*wn*LAMBDA*LAMBDA} AS={5*wn*LAMBDA*LAMBDA} PD={(2*wn+10)*LAMBDA} PS={(2*wn+10)*LAMBDA}
Mnb n1 b gnd gnd CMOSN W={wn*LAMBDA} L={2*LAMBDA}
+ AD={5*wn*LAMBDA*LAMBDA} AS={5*wn*LAMBDA*LAMBDA} PD={(2*wn+10)*LAMBDA} PS={(2*wn+10)*LAMBDA}
.ends nand2

* ---- NAND3
.subckt nand3 a b c y vdd gnd wn=30 wp=20
Mpa y a vdd vdd CMOSP W={wp*LAMBDA} L={2*LAMBDA}
+ AD={5*wp*LAMBDA*LAMBDA} AS={5*wp*LAMBDA*LAMBDA} PD={(2*wp+10)*LAMBDA} PS={(2*wp+10)*LAMBDA}
Mpb y b vdd vdd CMOSP W={wp*LAMBDA} L={2*LAMBDA}
+ AD={5*wp*LAMBDA*LAMBDA} AS={5*wp*LAMBDA*LAMBDA} PD={(2*wp+10)*LAMBDA} PS={(2*wp+10)*LAMBDA}
Mpc y c vdd vdd CMOSP W={wp*LAMBDA} L={2*LAMBDA}
+ AD={5*wp*LAMBDA*LAMBDA} AS={5*wp*LAMBDA*LAMBDA} PD={(2*wp+10)*LAMBDA} PS={(2*wp+10)*LAMBDA}
Mna y  a n1  gnd CMOSN W={wn*LAMBDA} L={2*LAMBDA}
+ AD={5*wn*LAMBDA*LAMBDA} AS={5*wn*LAMBDA*LAMBDA} PD={(2*wn+10)*LAMBDA} PS={(2*wn+10)*LAMBDA}
Mnb n1 b n2  gnd CMOSN W={wn*LAMBDA} L={2*LAMBDA}
+ AD={5*wn*LAMBDA*LAMBDA} AS={5*wn*LAMBDA*LAMBDA} PD={(2*wn+10)*LAMBDA} PS={(2*wn+10)*LAMBDA}
Mnc n2 c gnd gnd CMOSN W={wn*LAMBDA} L={2*LAMBDA}
+ AD={5*wn*LAMBDA*LAMBDA} AS={5*wn*LAMBDA*LAMBDA} PD={(2*wn+10)*LAMBDA} PS={(2*wn+10)*LAMBDA}
.ends nand3

* ---- NAND4
.subckt nand4 a b c d y vdd gnd wn=40 wp=20
Mpa y a vdd vdd CMOSP W={wp*LAMBDA} L={2*LAMBDA}
+ AD={5*wp*LAMBDA*LAMBDA} AS={5*wp*LAMBDA*LAMBDA} PD={(2*wp+10)*LAMBDA} PS={(2*wp+10)*LAMBDA}
Mpb y b vdd vdd CMOSP W={wp*LAMBDA} L={2*LAMBDA}
+ AD={5*wp*LAMBDA*LAMBDA} AS={5*wp*LAMBDA*LAMBDA} PD={(2*wp+10)*LAMBDA} PS={(2*wp+10)*LAMBDA}
Mpc y c vdd vdd CMOSP W={wp*LAMBDA} L={2*LAMBDA}
+ AD={5*wp*LAMBDA*LAMBDA} AS={5*wp*LAMBDA*LAMBDA} PD={(2*wp+10)*LAMBDA} PS={(2*wp+10)*LAMBDA}
Mpd y d vdd vdd CMOSP W={wp*LAMBDA} L={2*LAMBDA}
+ AD={5*wp*LAMBDA*LAMBDA} AS={5*wp*LAMBDA*LAMBDA} PD={(2*wp+10)*LAMBDA} PS={(2*wp+10)*LAMBDA}
Mna y  a n1  gnd CMOSN W={wn*LAMBDA} L={2*LAMBDA}
+ AD={5*wn*LAMBDA*LAMBDA} AS={5*wn*LAMBDA*LAMBDA} PD={(2*wn+10)*LAMBDA} PS={(2*wn+10)*LAMBDA}
Mnb n1 b n2  gnd CMOSN W={wn*LAMBDA} L={2*LAMBDA}
+ AD={5*wn*LAMBDA*LAMBDA} AS={5*wn*LAMBDA*LAMBDA} PD={(2*wn+10)*LAMBDA} PS={(2*wn+10)*LAMBDA}
Mnc n2 c n3  gnd CMOSN W={wn*LAMBDA} L={2*LAMBDA}
+ AD={5*wn*LAMBDA*LAMBDA} AS={5*wn*LAMBDA*LAMBDA} PD={(2*wn+10)*LAMBDA} PS={(2*wn+10)*LAMBDA}
Mnd n3 d gnd gnd CMOSN W={wn*LAMBDA} L={2*LAMBDA}
+ AD={5*wn*LAMBDA*LAMBDA} AS={5*wn*LAMBDA*LAMBDA} PD={(2*wn+10)*LAMBDA} PS={(2*wn+10)*LAMBDA}
.ends nand4

* ---- NAND5
.subckt nand5 a b c d e y vdd gnd wn=50 wp=20
Mpa y a vdd vdd CMOSP W={wp*LAMBDA} L={2*LAMBDA}
+ AD={5*wp*LAMBDA*LAMBDA} AS={5*wp*LAMBDA*LAMBDA} PD={(2*wp+10)*LAMBDA} PS={(2*wp+10)*LAMBDA}
Mpb y b vdd vdd CMOSP W={wp*LAMBDA} L={2*LAMBDA}
+ AD={5*wp*LAMBDA*LAMBDA} AS={5*wp*LAMBDA*LAMBDA} PD={(2*wp+10)*LAMBDA} PS={(2*wp+10)*LAMBDA}
Mpc y c vdd vdd CMOSP W={wp*LAMBDA} L={2*LAMBDA}
+ AD={5*wp*LAMBDA*LAMBDA} AS={5*wp*LAMBDA*LAMBDA} PD={(2*wp+10)*LAMBDA} PS={(2*wp+10)*LAMBDA}
Mpd y d vdd vdd CMOSP W={wp*LAMBDA} L={2*LAMBDA}
+ AD={5*wp*LAMBDA*LAMBDA} AS={5*wp*LAMBDA*LAMBDA} PD={(2*wp+10)*LAMBDA} PS={(2*wp+10)*LAMBDA}
Mpe y e vdd vdd CMOSP W={wp*LAMBDA} L={2*LAMBDA}
+ AD={5*wp*LAMBDA*LAMBDA} AS={5*wp*LAMBDA*LAMBDA} PD={(2*wp+10)*LAMBDA} PS={(2*wp+10)*LAMBDA}
Mna y  a n1  gnd CMOSN W={wn*LAMBDA} L={2*LAMBDA}
+ AD={5*wn*LAMBDA*LAMBDA} AS={5*wn*LAMBDA*LAMBDA} PD={(2*wn+10)*LAMBDA} PS={(2*wn+10)*LAMBDA}
Mnb n1 b n2  gnd CMOSN W={wn*LAMBDA} L={2*LAMBDA}
+ AD={5*wn*LAMBDA*LAMBDA} AS={5*wn*LAMBDA*LAMBDA} PD={(2*wn+10)*LAMBDA} PS={(2*wn+10)*LAMBDA}
Mnc n2 c n3  gnd CMOSN W={wn*LAMBDA} L={2*LAMBDA}
+ AD={5*wn*LAMBDA*LAMBDA} AS={5*wn*LAMBDA*LAMBDA} PD={(2*wn+10)*LAMBDA} PS={(2*wn+10)*LAMBDA}
Mnd n3 d n4  gnd CMOSN W={wn*LAMBDA} L={2*LAMBDA}
+ AD={5*wn*LAMBDA*LAMBDA} AS={5*wn*LAMBDA*LAMBDA} PD={(2*wn+10)*LAMBDA} PS={(2*wn+10)*LAMBDA}
Mne n4 e gnd gnd CMOSN W={wn*LAMBDA} L={2*LAMBDA}
+ AD={5*wn*LAMBDA*LAMBDA} AS={5*wn*LAMBDA*LAMBDA} PD={(2*wn+10)*LAMBDA} PS={(2*wn+10)*LAMBDA}
.ends nand5

* ---- NOR2
.subckt nor2 a b y vdd gnd wn=10 wp=40
Mpa y  a m1  vdd CMOSP W={wp*LAMBDA} L={2*LAMBDA}
+ AD={5*wp*LAMBDA*LAMBDA} AS={5*wp*LAMBDA*LAMBDA} PD={(2*wp+10)*LAMBDA} PS={(2*wp+10)*LAMBDA}
Mpb m1 b vdd vdd CMOSP W={wp*LAMBDA} L={2*LAMBDA}
+ AD={5*wp*LAMBDA*LAMBDA} AS={5*wp*LAMBDA*LAMBDA} PD={(2*wp+10)*LAMBDA} PS={(2*wp+10)*LAMBDA}
Mna y a gnd gnd CMOSN W={wn*LAMBDA} L={2*LAMBDA}
+ AD={5*wn*LAMBDA*LAMBDA} AS={5*wn*LAMBDA*LAMBDA} PD={(2*wn+10)*LAMBDA} PS={(2*wn+10)*LAMBDA}
Mnb y b gnd gnd CMOSN W={wn*LAMBDA} L={2*LAMBDA}
+ AD={5*wn*LAMBDA*LAMBDA} AS={5*wn*LAMBDA*LAMBDA} PD={(2*wn+10)*LAMBDA} PS={(2*wn+10)*LAMBDA}
.ends nor2

* ---- XOR2
* Static 12T XOR: two input inverters (ab = not a, bb = not b) + 8T complementary core.
.subckt xor2 a b y vdd gnd wnc=20 wpc=40 wnia=10 wpia=20 wnib=10 wpib=20
Xia a ab vdd gnd inv wn={wnia} wp={wpia}
Xib b bb vdd gnd inv wn={wnib} wp={wpib}
Mp1 m  ab vdd vdd CMOSP W={wpc*LAMBDA} L={2*LAMBDA}
+ AD={5*wpc*LAMBDA*LAMBDA} AS={5*wpc*LAMBDA*LAMBDA} PD={(2*wpc+10)*LAMBDA} PS={(2*wpc+10)*LAMBDA}
Mp2 m  bb vdd vdd CMOSP W={wpc*LAMBDA} L={2*LAMBDA}
+ AD={5*wpc*LAMBDA*LAMBDA} AS={5*wpc*LAMBDA*LAMBDA} PD={(2*wpc+10)*LAMBDA} PS={(2*wpc+10)*LAMBDA}
Mp3 y  a  m   vdd CMOSP W={wpc*LAMBDA} L={2*LAMBDA}
+ AD={5*wpc*LAMBDA*LAMBDA} AS={5*wpc*LAMBDA*LAMBDA} PD={(2*wpc+10)*LAMBDA} PS={(2*wpc+10)*LAMBDA}
Mp4 y  b  m   vdd CMOSP W={wpc*LAMBDA} L={2*LAMBDA}
+ AD={5*wpc*LAMBDA*LAMBDA} AS={5*wpc*LAMBDA*LAMBDA} PD={(2*wpc+10)*LAMBDA} PS={(2*wpc+10)*LAMBDA}
Mn1 y  a  k1  gnd CMOSN W={wnc*LAMBDA} L={2*LAMBDA}
+ AD={5*wnc*LAMBDA*LAMBDA} AS={5*wnc*LAMBDA*LAMBDA} PD={(2*wnc+10)*LAMBDA} PS={(2*wnc+10)*LAMBDA}
Mn2 k1 b  gnd gnd CMOSN W={wnc*LAMBDA} L={2*LAMBDA}
+ AD={5*wnc*LAMBDA*LAMBDA} AS={5*wnc*LAMBDA*LAMBDA} PD={(2*wnc+10)*LAMBDA} PS={(2*wnc+10)*LAMBDA}
Mn3 y  ab k2  gnd CMOSN W={wnc*LAMBDA} L={2*LAMBDA}
+ AD={5*wnc*LAMBDA*LAMBDA} AS={5*wnc*LAMBDA*LAMBDA} PD={(2*wnc+10)*LAMBDA} PS={(2*wnc+10)*LAMBDA}
Mn4 k2 bb gnd gnd CMOSN W={wnc*LAMBDA} L={2*LAMBDA}
+ AD={5*wnc*LAMBDA*LAMBDA} AS={5*wnc*LAMBDA*LAMBDA} PD={(2*wnc+10)*LAMBDA} PS={(2*wnc+10)*LAMBDA}
.ends xor2
