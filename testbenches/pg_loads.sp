* testbenches/pg_loads.sp: the real loads seen by the P/G outputs in the adder (Sahej Goel, 2025112004)

.subckt load_t0 n vdd gnd
X1 n vdd l1 vdd gnd nand2
X2 n vdd vdd l2 vdd gnd nand3
X3 n vdd vdd vdd l3 vdd gnd nand4
X4 n vdd vdd vdd vdd l4 vdd gnd nand5
.ends load_t0

.subckt load_t1 n vdd gnd
X1 n vdd vdd l1 vdd gnd nand3
X2 n vdd l2 vdd gnd nand2
X3 n vdd vdd vdd l3 vdd gnd nand4
X4 n vdd vdd l4 vdd gnd nand3
X5 n vdd vdd vdd vdd l5 vdd gnd nand5
X6 n vdd vdd vdd l6 vdd gnd nand4
.ends load_t1

.subckt load_t2 n vdd gnd
X1 n vdd vdd vdd l1 vdd gnd nand4
X2 n vdd vdd l2 vdd gnd nand3
X3 n vdd l3 vdd gnd nand2
X4 n vdd vdd vdd vdd l4 vdd gnd nand5
X5 n vdd vdd vdd l5 vdd gnd nand4
X6 n vdd vdd l6 vdd gnd nand3
.ends load_t2

.subckt load_t3 n vdd gnd
X1 n vdd vdd vdd vdd l1 vdd gnd nand5
X2 n vdd vdd vdd l2 vdd gnd nand4
X3 n vdd vdd l3 vdd gnd nand3
X4 n vdd l4 vdd gnd nand2
.ends load_t3

.subckt load_p n vdd gnd
X1 gnd n l1 vdd gnd xor2
.ends load_p

.subckt load_g0 n vdd gnd
X1 n vdd l1 vdd gnd nand2
X2 n vdd vdd l2 vdd gnd nand3
X3 n vdd vdd vdd l3 vdd gnd nand4
.ends load_g0

.subckt load_g1 n vdd gnd
X1 n vdd l1 vdd gnd nand2
X2 n vdd vdd l2 vdd gnd nand3
.ends load_g1

.subckt load_g2 n vdd gnd
X1 n vdd l1 vdd gnd nand2
.ends load_g2

.subckt load_gbar0 n vdd gnd
X1 n vdd l1 vdd gnd nand2
.ends load_gbar0
.subckt load_gbar1 n vdd gnd
X1 n vdd vdd l1 vdd gnd nand3
.ends load_gbar1
.subckt load_gbar2 n vdd gnd
X1 n vdd vdd vdd l1 vdd gnd nand4
.ends load_gbar2
.subckt load_gbar3 n vdd gnd
X1 n vdd vdd vdd vdd l1 vdd gnd nand5
.ends load_gbar3
