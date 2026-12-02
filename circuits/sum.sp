* circuits/sum.sp: sum block, s(i) = XOR2(c(i), p(i)), carry on the fast first input (Sahej Goel, 2025112004)
* kc scales the XOR input inverter on the carry; the 20λ/10λ output loads are added by the testbench.

.subckt sum_block p0 p1 p2 p3 c0 c1 c2 c3 s0 s1 s2 s3 vdd gnd kc=1
X0 c0 p0 s0 vdd gnd xor2 wnia={10*kc} wpia={20*kc}
X1 c1 p1 s1 vdd gnd xor2 wnia={10*kc} wpia={20*kc}
X2 c2 p2 s2 vdd gnd xor2 wnia={10*kc} wpia={20*kc}
X3 c3 p3 s3 vdd gnd xor2 wnia={10*kc} wpia={20*kc}
.ends sum_block
