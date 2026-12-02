# results.md: every measured number

All numbers in the report come from this file. Each row records the date and the source file.
Conditions unless stated: VDD = 1.8 V, L = 0.18 µm, TT model, 27 °C, input edges 50 ps.

## Step 0: Gate library (schematic)
Load = FO4: four copies of the same gate, driven on their first input (other inputs non-controlling). So the load grows with the gate: a NAND5 drives 4 × (50λ N + 20λ P) and an XOR2 drives 4 × (inverter + core gates). Input edges are ideal 50 ps ramps. Sizes are the starting sizes of the sizing rule (README, design decisions). Truth table: all gates PASS (exhaustive, full swing ≥ 0.9·VDD / ≤ 0.1·VDD), checked by `testbenches/check_truth.py`.

| Gate | Input switched (others) | tpLH (ps) | tpHL (ps) | Date | File |
|---|---|---|---|---|---|
| INV | a | 76.1 | 64.0 | 2026-11-10 | testbenches/tb_inv.sp |
| NAND2 | a, nearest output (b=1) | 103.5 | 75.4 | 2026-11-10 | testbenches/tb_nand2.sp |
| NAND2 | b, farthest (a=1) | 119.1 | 82.9 | 2026-11-10 | testbenches/tb_nand2.sp |
| NOR2 (added for Change B) | a, nearest output (b=0) | 117.2 | 99.5 | 2026-11-13 | testbenches/tb_nor2.sp |
| NOR2 | b, farthest (a=0) | 130.1 | 121.0 | 2026-11-13 | testbenches/tb_nor2.sp |
| NAND3 | a, nearest (rest=1) | 130.7 | 87.7 | 2026-11-10 | testbenches/tb_nand3.sp |
| NAND3 | c, farthest (rest=1) | 176.5 | 108.9 | 2026-11-10 | testbenches/tb_nand3.sp |
| NAND4 | a, nearest (rest=1) | 157.9 | 98.6 | 2026-11-10 | testbenches/tb_nand4.sp |
| NAND4 | d, farthest (rest=1) | 247.9 | 140.0 | 2026-11-10 | testbenches/tb_nand4.sp |
| NAND5 | a, nearest (rest=1) | 185.1 | 107.3 | 2026-11-10 | testbenches/tb_nand5.sp |
| NAND5 | e, farthest (rest=1) | 333.4 | 176.1 | 2026-11-10 | testbenches/tb_nand5.sp |
| XOR2 | a, b=1 (acts as inverter) | 147.6 | 123.2 | 2026-11-10 | testbenches/tb_xor2.sp |
| XOR2 | a, b=0 (acts as buffer) | 258.9 | 212.2 | 2026-11-10 | testbenches/tb_xor2.sp |

Figures (screenshots, captured 2026-11-13): `report/figs/Q3_gates_<gate>_truth.png`, `Q3_gates_<gate>_delay.png` (INV: one figure, `Q3_gates_inv.png`). Listed in `report/figs/figures.md`.

## Step 1: P/G block
(Superseded by Change B, OR-propagate, 2026-11-13: see the Optimisation section for the new P/G numbers. The table below is the original XOR-only P/G block.)

Function: all 4 combinations PASS on all 4 slices, with each output driving its real fanout (`testbenches/pg_loads.sp`). Delay slices use the worst loads: p → p1's load (7 gates), g → g0's (3 NANDs), g̅ → g̅3's (one NAND5 input).

| Path | tpLH (ps) | tpHL (ps) | Date | File |
|---|---|---|---|---|
| a → g̅ (b = 1) | 74.8 | 54.8 | 2026-11-13 | testbenches/tb_pg.sp |
| a → g (b = 1) | 159.0 | 182.5 | 2026-11-13 | testbenches/tb_pg.sp |
| a → p, b = 1 (XOR inverting) | 194.0 | 159.3 | 2026-11-13 | testbenches/tb_pg.sp |
| a → p, b = 0 (XOR buffer) | **303.9** | 247.6 | 2026-11-13 | testbenches/tb_pg.sp |

Slowest P/G output: p, 304 ps (XOR in buffer mode driving 7 gates).

## Step 2: CLA block

### ✅ FINAL (frozen design, 2026-11-13)
`circuits/cla.sp` as frozen: first-level NANDs with t0, t1, t2, t3 on the fast pins and c0 last; output NANDs with the c0 term first. Testbench `testbenches/tb_cla.sp` (updated to the frozen design; legal OR-propagate vectors, i.e. gᵢ = 1 → tᵢ = 1). Loads: c1..c3 → one sum-XOR carry input each; c4 → one unit inverter.
Function: vectors 1–5 all PASS (`testbenches/check_vectors.py`; vectors 2 and 3 now have t0 = 1 resp. t2 = 1 because g0 resp. g2 = 1).

| Q9 vector (all t = 1, g = 0, c0 toggles) | Frozen: output NANDs c0 term FIRST, tpLH / tpHL (ps) | Comparison: same block but c0 term LAST, tpLH / tpHL (ps) | Date | File |
|---|---|---|---|---|
| c0 → c1 | 122.8 / 128.2 | 138.3 / 131.3 | 2026-11-13 | testbenches/tb_cla.sp |
| c0 → c2 | 161.9 / 178.8 | 205.1 / 189.7 | 2026-11-13 | testbenches/tb_cla.sp |
| c0 → c3 | 206.8 / 241.0 | 290.6 / 262.7 | 2026-11-13 | testbenches/tb_cla.sp |
| c0 → c4 | **237.1 / 299.5** | 374.7 / 335.5 | 2026-11-13 | testbenches/tb_cla.sp |

- On the frozen design the output-NAND decision (Step 2) still saves 138 ps on c0 → c4 rise (374.7 → 237.1 ps).
- The falling carry is now the slower one (299.5 ps), because iteration D put c0 on the slowest pin of each first-level NAND (see Optimisation, iteration D).

### Historical (pre-optimisation design: p = XOR propagate, c0 first at the first level). Not the final numbers.
Function: vectors 1–5 (project plan Step 2, vector 3 corrected) all PASS (`testbenches/check_vectors.py`). Q9 vector: all p = 1, g = 0 (g̅ = 1), c0: 0 → 1 → 0. Loads: c1..c3 → one Sum XOR input each; c4 → one unit inverter (stand-in for the output DFF). Both pin orders simulated side by side in the same run.

| Path | Old order (c0 term last): tpLH / tpHL (ps) | New order (c0 term first): tpLH / tpHL (ps) | Saving on tpLH (ps) | Date | File |
|---|---|---|---|---|---|
| c0 → c1 | 130.4 / 115.2 | 114.9 / 111.6 | 15.5 | 2026-11-13 | testbenches/tb_cla.sp |
| c0 → c2 | 183.6 / 145.8 | 140.4 / 132.1 | 43.2 | 2026-11-13 | testbenches/tb_cla.sp |
| c0 → c3 | 249.1 / 180.2 | 165.4 / 151.7 | 83.7 | 2026-11-13 | testbenches/tb_cla.sp |
| c0 → c4 | **306.8** / 204.4 | **169.2** / 157.7 | **137.6 (−45 %)** | 2026-11-13 | testbenches/tb_cla.sp |

Decision: new order adopted in `circuits/cla.sp` (2026-11-13). Worst CLA delay is now c0 → c4 rise = 169 ps.

## Step 3: Sum block
Function: all 4 combinations PASS on all 4 bits (`check_truth.py xor2`). Every sum output drives the spec 20λ/10λ inverter. c is driven by an ideal 50 ps edge, so this is the XOR's own delay; in the full adder c arrives with the CLA's slower edge.

| Path | Pin order | tpLH (ps) | tpHL (ps) | Date | File |
|---|---|---|---|---|---|
| c → s, p = 1 (inverting; Q9 case) | XOR2(p, c), as specified | 65.0 | 62.1 | 2026-11-13 | testbenches/tb_sum.sp |
| c → s, p = 1 (inverting; Q9 case) | XOR2(c, p), swapped | 50.4 | 51.9 | 2026-11-13 | testbenches/tb_sum.sp |
| c → s, p = 0 (buffer) | XOR2(p, c), as specified | 158.5 | 148.4 | 2026-11-13 | testbenches/tb_sum.sp |
| c → s, p = 0 (buffer) | XOR2(c, p), swapped | 157.2 | 140.9 | 2026-11-13 | testbenches/tb_sum.sp |

Glitch: when p and c fall together (11 → 00), s spikes to ≈ 1.3 V for ≈ 200 ps before settling at 0 (figure `Q3_sum_truth.png`, 4 ns).

## Step 4: Combinational 4-bit adder (schematic)
Blocks: P/G → CLA (c0 term first) → Sum (XOR2(c, p)). Loads: spec 20λ/10λ inverter on each sum bit, unit inverter on c4 (stand-in for the output DFF). Inputs are ideal 50 ps steps (no DFFs yet).

**Function:** all 512 combinations of a, b, c0 PASS (every s and c4 = a + b + c0, full swing), `testbenches/tb_cla4.sp` + `check_truth.py cla4`, 2026-11-13.

**Delay method:** one adder per vector; the changing inputs step once at 1 ns. Delay = input step at VDD/2 → **last** VDD/2 crossing of the output (CROSS=LAST, so glitches don't count). Every vector is also run in reverse. Generator/report: `testbenches/cla4_delay.py`, netlist `testbenches/tb_cla4_delay.sp`, full report `results/measurements/cla4_delay_report.txt`.

### Q9 vector (the spec's worst case): A = 1111, B = 0000, c0 0 → 1
| Output | Transition | Delay (ps) | Reverse (c0 1 → 0) (ps) | Date | File |
|---|---|---|---|---|---|
| s0 | 1 → 0 (tpHL) | 52.9 | 50.4 (tpLH) | 2026-11-13 | testbenches/tb_cla4_delay.sp |
| s1 | 1 → 0 (tpHL) | 192.7 | 180.7 (tpLH) | 2026-11-13 | testbenches/tb_cla4_delay.sp |
| s2 | 1 → 0 (tpHL) | 220.7 | 203.9 (tpLH) | 2026-11-13 | testbenches/tb_cla4_delay.sp |
| s3 | 1 → 0 (tpHL) | **248.1** | 226.2 (tpLH) | 2026-11-13 | testbenches/tb_cla4_delay.sp |
| c4 | 0 → 1 (tpLH) | 168.3 | 157.4 (tpHL) | 2026-11-13 | testbenches/tb_cla4_delay.sp |

**Q9 number (schematic): tpd = 248.1 ps, slowest output s3 (tpHL).**

### Other vectors: slowest output of each (forward / reverse)
| Vector | What it exercises | Slowest output | Forward (ps) | Reverse (ps) |
|---|---|---|---|---|
| c0 0→1, A = 0111, B = 0000 | c0 only; s3 = c3 with p3 = 0 (slow XOR mode) | s3 | 347.4 | 317.6 |
| c0 0→1, A = 0011, B = 0000 | c0 only; s2 slow XOR mode | s2 | 319.2 | 294.0 |
| c0 0→1, A = 0001, B = 0000 | c0 only; s1 slow XOR mode | s1 | 290.6 | 269.6 |
| B=0001 c0=0, A 1110→1111 | a0 → g0 → c4; s3 fast mode | s3 | 471.3 | 480.0 |
| B=0001 c0=0, A 0110→0111 | a0 → g0 → c3; s3 slow mode | s3 | 565.4 | 570.3 |
| A=1111 c0=0, B 0000→0001 | b0 → g0 → c4 | s3 | 479.1 | 497.4 |
| B=0000 c0=1, A 1110→1111 | a0 → p0 (XOR buffer) → c4; s3 fast | s3 | 591.0 | 630.7 |
| B=0000 c0=1, A 0110→0111 | a0 → p0 → c3; s3 slow | s3 | 683.9 | 721.8 |
| B=0000 c0=1, A 1101→1111 | a1 → p1 (fanout 7) → c4; s3 fast | s3 | 615.1 | 634.0 |
| B=0000 c0=1, A 0101→0111 | a1 → p1 (fanout 7) → c3; s3 slow | s3 | 712.9 | **730.9** |
| B=0000 c0=1, A 1011→1111 | a2 → p2 (fanout 7) → c4; s3 fast | s3 | 603.6 | 592.0 |
| B=0000 c0=1, A 0011→0111 | a2 → p2 → c3; s3 slow | s3 | 700.9 | 690.9 |
| B=0000 c0=1, A 0000→1111 | all four p change | c4 | 570.5 | 374.1 |

All final values correct in every run. Glitches past VDD/2 on outputs that should stay constant: only in the all-p vector (s3 forward; s1, s2, s3 reverse), all settled by ≈ 600 ps.

**Q6 true worst case (schematic, among the 28 runs): tpd = 730.9 ps**, A 0111 → 0101 (a1 falls), B = 0000, c0 = 1. s3 falls 1 → 0. Path: a1 → p1 (XOR in buffer mode, b1 = 0, fanout 7) → first-level NANDs → output NANDs → c3 → s3 = XOR(c3, p3 = 0) in buffer mode. It stacks the slowest P/G output, two CLA levels and the slow Sum mode.
Coverage: targeted vectors chosen by path analysis, not all 512 × 511 transitions.

## Step 5: TSPC DFF (schematic)

### ✅ FINAL (frozen design, 2026-11-13)
`circuits/dff.sp` as frozen (A1 + A2): stage 1 PMOS 40λ/40λ series, NMOS 10λ; stage 2 PMOS 20λ, series NMOS 40λ/40λ; stage 3 PMOS 40λ, series NMOS 20λ/20λ; output inverter 20λ N / 40λ P. Q load = NAND2 + NOR2 + XOR2 inputs (what an input DFF drives in the frozen P/G slice). Same method and criterion as below: one DFF copy per D offset, 1 ps steps (setup −90…−5 ps, hold −60…+40 ps), pass = correct Q and clock-to-Q ≤ 1.1 × nominal, with every earlier (setup) / later (hold) D change also passing.
Function: Q correct at all 8 edges (`testbenches/tb_dff.sp`, `check_dff.py`).

| Quantity | Captured 0 (Q falls) | Captured 1 (Q rises) | **Reported (worst)** | Date | File |
|---|---|---|---|---|---|
| Clock-to-Q | 131.6 ps | 115.3 ps | **tclk-q = 131.6 ps** | 2026-11-13 | testbenches/tb_dff_char.sp → results/measurements/dff_char_A2.txt |
| Setup time | 73 ps | 45 ps | **tsetup = 73 ps** | 2026-11-13 | same |
| Hold time | 14 ps | −51 ps | **thold = 14 ps** | 2026-11-13 | same |

tsetup + thold = 87 ps (budget ≤ 100 ps ✓). Boundaries: setup X=0 passes at −73 ps (clock-to-Q 143.9 ps, limit 144.8 ps) and fails at −72 ps; hold X=0 passes at +14 ps and fails at +13 ps.

| Frozen DFF, other numbers | Value | Date | File |
|---|---|---|---|
| Clock-to-Q in the function test (D settled 0.5 ns before the edge) | 131.0 ps (Q falls) / 113.7 ps (Q rises) | 2026-11-13 | testbenches/tb_dff.sp |
| Clock-to-Q with one 20λ/10λ inverter load (like-for-like with the classmate's 102 ps) | **104.1 ps** (Q falls) / 82.5 ps (Q rises) | 2026-11-13 | testbenches/out/tb_dff_invload.sp |
| qb held-high level while clk is low | 1.76 V (original sizes: 1.60 V) | 2026-11-13 | testbenches/tb_dff.sp |
| qb dip after an edge that captures 0 again | 1.28 V (original sizes: 0.87 V) | 2026-11-13 | testbenches/tb_dff.sp |

Figures (recaptured with the frozen DFF): `Q3_dff_function.png`, `Q4_dff_setup-pass.png` (−73 ps), `Q4_dff_setup-fail.png` (−45 ps, Q stays 1), `Q4_dff_hold-pass.png` (+14 ps), `Q4_dff_hold-fail.png` (−5 ps, new value captured).

### Historical (original DFF sizes, before A1/A2). Not the final numbers.
Circuit `circuits/dff.sp` (sizes: stage 1 PMOS 40λ/40λ series, NMOS 10λ; stages 2–3 PMOS 20λ, series NMOS 20λ/20λ; unit output inverter). Q load = one NAND2 input + one XOR2 input (what an input DFF drives in the P/G block). Clock edges 30 ps, D edges 50 ps.
Function: Q correct at all 8 edges of a test pattern (`testbenches/tb_dff.sp`, `check_dff.py`), 2026-11-13.

| Quantity | Captured 0 (Q falls) | Captured 1 (Q rises) | **Reported (worst)** | Criterion | Date | File |
|---|---|---|---|---|---|---|
| Clock-to-Q (D settled ≥ 0.5 ns before) | 151.3 ps | 100.0 ps | **tclk-q = 151.3 ps** | clk 50 % → Q 50 % | 2026-11-13 | testbenches/tb_dff.sp, testbenches/tb_dff_char.sp |
| Setup time | 64 ps | 24 ps | **tsetup = 64 ps** | smallest D-before-edge time with correct Q **and** clock-to-Q ≤ 1.1 × nominal; every earlier D change also passes | 2026-11-13 | testbenches/tb_dff_char.sp |
| Hold time | 20 ps | −43 ps | **thold = 20 ps** | smallest D-after-edge time with correct Q **and** clock-to-Q ≤ 1.1 × nominal; every later D change also passes | 2026-11-13 | testbenches/tb_dff_char.sp |

Method: one DFF copy per D offset (`testbenches/dff_char.py`): 5 ps sweep (setup −300…+50 ps, hold −200…+200 ps), then a 1 ps refinement (setup −70…−15 ps, hold −50…+25 ps). Boundaries: setup X=0 passes at −64 ps (clock-to-Q 166.0 ps, limit 166.4 ps) and fails at −63 ps; hold X=0 passes at +20 ps and fails at +19 ps. Full table: `results/measurements/dff_char_report.txt`.
tsetup + thold = 84 ps (budget ≤ 100 ps ✓).

**Clock-to-Q vs load (same DFF, same method):**

| Q load | tclk-q, Q falls (ps) | tclk-q, Q rises (ps) | Max (ps) | Date | File |
|---|---|---|---|---|---|
| NAND2 + XOR2 input (real input-DFF load, used everywhere above) | 151.3 | 100.0 | 151.3 | 2026-11-13 | testbenches/tb_dff.sp |
| One 20λ/10λ inverter (classmate's load, like-for-like) | 121.4 | 67.4 | 121.4 | 2026-11-13 | testbenches/out/tb_dff_invload.sp |

Like-for-like, our TSPC is ≈ 20 ps slower than the classmate's (102 ps), not ≈ 50 ps. About 30 ps of the 151 ps comes from the heavier real load.

qb (internal node, for Step 6 option 2): sags to 1.60 V while clk is low (undriven), and dips to **0.87 V** right after a rising edge that captures 0 when qb was already high (race between the stage-3 clock NMOS and node b discharging). Q stays clean (−0.04…+0.05 V).

## Step 6: Top level and sizing iterations (schematic)
Top level `circuits/top.sp`: 9 input TSPC DFFs (a, b, c0) → cla4 → 5 output DFFs (s, c4); every output DFF Q drives a 20λ/10λ inverter. Stimulus (`testbenches/top_run.py`): 59 input vectors = every Step 4 delay vector as before → after → before (both directions of each critical transition between consecutive edges) + 16 random vectors (seed 2025112004). Each result is checked just before the edge after it is captured (correct at the next edge). Sizing knobs passed as parameters (defaults = original design): `xs1`, `xs2` scale every transistor of the P/G XORs driving p1, p2 (change 1); `kc` scales the sum-XOR input inverter on the carry (change 3). Change 2 (qb) not tried, as instructed.

Columns: Q9 and worst = combinational delays from the full vector set (`testbenches/cla4_delay.py`, 14 vectors × 2 directions, ideal input steps). Formula fmax = 1/(worst + tsetup + thold), with tsetup + thold = 84 ps. Tmin = smallest clock period at which all 59 vectors are correct, with every longer period passing (5 ps steps, `top_run.py tmin`). Power = VDD·|avg I(Vdd)| at Tmin over 58 whole cycles with the inputs switching; the clock source (≈ 155–159 µW) is not included. Energy/cycle = Pavg × Tmin.

| Iter. | Change | Q9 tpd (ps) | Worst tpd (ps) (vector) | Formula fmax (GHz) | Tmin (ps) | Measured fmax (GHz) | Pavg at Tmin (µW) | Energy/cycle (pJ) | Date |
|---|---|---|---|---|---|---|---|---|---|
| 0 | baseline | 248.1 | 730.9 (a1 falls, p1 path, s3 slow) | 1.227 | 955 | 1.047 | 2424 | 2.31 | 2026-11-13 |
| 1a | xs1 = xs2 = 1.5 | 242.4 | 705.5 (a0 falls, p0 path, s3 slow) | 1.267 | 940 | 1.064 | 2504 | 2.35 | 2026-11-13 |
| 1b | xs1 = xs2 = 2 | 247.7 | 721.1 (p0 path) | 1.242 | 960 | 1.042 | 2503 | 2.40 | 2026-11-13 |
| 3a | 1a + kc = 2 | 260.3 | 695.2 (p0 path) | 1.284 | 930 | 1.075 | 2585 | 2.40 | 2026-11-13 |
| 3b | 1a + kc = 3 | 278.9 | 698.6 (p0 path) | 1.278 | 930 | 1.075 | 2634 | 2.45 | 2026-11-13 |

Files: delay reports `results/measurements/cla4_delay_report.txt` (0), `results/measurements/cla4_delay_it1a.txt`, `_it1b`, `_it3a`, `_it3b`. All final values correct in every delay run. Exhaustive 512-case function test PASS for 1a and 3a (`testbenches/out/tb_cla4_1a.sp`, `_3a.sp`). Top-level 59-vector check PASS at each Tmin.

Observations:
- (1) speeds up the paths it targets: p1 vector 730.9 → 651.7 ps (1.5×) → 634.3 ps (2×). But the worst case moves to the **p0 path**, which (1) doesn't touch. 2× is worse than 1.5× overall: more load on the input DFFs, and coupling onto the static p1/p2 wires changes the p0 vector by ±10 ps (checked on a single copy with a 1 ps maximum time step, so it isn't simulator noise).
- (3) gains only ≈ 10 ps on the worst case and 10 ps on Tmin, but **slows Q9 by 18 ps (2×) / 37 ps (3×)**: the bigger inverter is extra load on every carry, and the CLA output NANDs are the whole Q9 path.
- In every iteration Tmin fails first on the p0 vector (sequence index 27, s3).

### Hold check: shortest flip-flop-to-flip-flop path
Measured in the top-level runs: after every clock edge, the earliest time any output-DFF D input (adder output) crosses VDD/2.

| Iteration | Earliest change after edge (ps) | Path | thold (ps) | Margin (ps) | Date |
|---|---|---|---|---|---|
| 0 | 258.0 | c0 input DFF → s0 XOR (ss0) | 20 | +238.0 ✓ | 2026-11-13 |
| 1a / 1b | 258.0 | same | 20 | +238.0 ✓ | 2026-11-13 |
| 3a | 274.0 | same | 20 | +254.0 ✓ | 2026-11-13 |
| 3b | 292.0 | same | 20 | +272.0 ✓ | 2026-11-13 |

Shortest path = c0 DFF clock-to-Q (the c0 flip-flop drives 4 first-level NANDs + the s0 XOR) + one XOR. No hold risk: even the shortest path is > 10× thold. (No clock skew in the schematic; layout skew would have to exceed ≈ 238 ps to cause a violation.)

### Timing check against the formula (iteration 0)
Formula fmax = 1/(731 + 64 + 20 ps) = 1.227 GHz, but measured Tmin = 955 ps (1.047 GHz). The difference is clock-to-Q: the real condition is T ≥ tclk-q + tpd + tsetup = 151 + 731 + 64 = 946 ps ≈ 955 ps measured. The formula leaves out tclk-q (151 ps) and adds thold, which is a separate check (see hold table).

## Optimisation (summary in README.md), schematic
One row per iteration. All rows measured with the **same extended test set**: 24 delay vectors × 2 directions (every bit's a and b, g0/g1/g2 paths, t3 → c4, single-XOR "direct" paths, all-p) in `testbenches/cla4_delay.py`, and the 89-vector registered sequence in `testbenches/top_run.py` (Tmin, power). 1a was re-run on this set using `testbenches/legacy_1a.sp` (the pre-Change-B adder, kept for comparison only).
- **Formula fmax** = 1/(worst + tsetup + thold), with tsetup + thold = 64 + 20 ps.
- **Measured fmax** = 1/Tmin from the clock sweep: all 89 vectors correct at every period ≥ Tmin, 5 ps steps.
- The two differ mainly by clock-to-Q, which the formula leaves out.
- Power = VDD·|avg I(Vdd)| at Tmin, inputs switching; the clock source is listed separately.

| Iter. | Change | Q9 (ps) | Worst (ps) (vector) | tclk-q / tsetup (ps) (Q load) | Formula fmax (GHz) | Tmin (ps) | Measured fmax (GHz) | Pavg at Tmin (µW) (+ clock source) | Date |
|---|---|---|---|---|---|---|---|---|---|
| 1a | start point (p XORs of bits 1, 2 at 1.5×) | 242.4 | 716.1 (b0 0→1 reversed, s3) | 151.3 / 64 (NAND2 + XOR2) | 1.250 | 955 | 1.047 | 2262 (+164) | 2026-11-13 |
| A | DFF sizes from the original brief: **no change**, identical to `circuits/dff.sp` | (= 1a) | (= 1a) | (= 1a) | (= 1a) | (= 1a) | (= 1a) | (= 1a) | 2026-11-13 |
| B1 | OR-propagate: t = INV(NOR2(a,b)) to the carries, p = XOR to the sums only (1×); t inverter 2× (kt = 2) | 248.1 | 594.1 (b0 0→1 reversed, s3) | 172.5 / 64 (NAND2 + NOR2 + XOR2) | 1.475 | 850 | 1.176 | 2587 (+184) | 2026-11-13 |
| B2 | as B1, t inverter 3× (kt = 3) | 247.9 | 586.4 (b0 0→1 reversed, s3) | 172.5 / 64 | 1.492 | 845 | 1.183 | 2630 (+186) | 2026-11-13 |
| A1 | B2 + DFF output inverter 2× (20λ N / 40λ P) | 247.9 | 586.4 (unchanged: adder netlist unchanged) | 162.5 / 64 (hold 23) | 1.485 | 820 | 1.220 | 2819 (+190) | 2026-11-13 |
| A2 | A1 + DFF stage-2 series NMOS 20 → 40λ, stage-3 PMOS(b) 20 → 40λ | 247.9 | 586.4 (b0 1→0, s3) | 131.6 / 73 (hold 14) | 1.485 | 795 | 1.258 | 3334 (+247) | 2026-11-13 |
| **D** | A2 + first-level carry NANDs: **t0, t1, t2, t3 on the faster pins (t0 first), c0 on the last pin** (nearest GND); was c0 first | **299.2** | **575.5** (b2 0→1, s3) | 131.6 / 73 (hold 14) | **1.509** | **775** | **1.290** | **3415 (+254)** | 2026-11-13 |

Notes:
- 1a on the old 28-run set gave worst 705.5 ps and Tmin 940 ps (Step 6 table). The extended set found a slower b-side path (716.1 ps) and Tmin 955 ps. The b inputs enter the farther pins of the NAND2, NOR2 and XOR2, so they are slightly slower than a.
- Change B: worst −122 ps (−17 %), Tmin −105 ps (−11 %), Q9 +6 ps (the 1.5× p XORs of 1a are back at 1×; Q9 doesn't use P/G anyway), power +14 % at the higher clock rate (energy/cycle 2.16 → 2.20 pJ).
- kt = 3 vs 2: −8 ps worst case, −5 ps Tmin (one scan step), +1.7 % power.
- Change B's new slice structure: t (NOR2 + INV) arrives ≈ 160 ps into t1's 6 carry inputs, vs ≈ 304 ps for the old p (XOR, buffer mode) into 7 gates. p (XOR) now drives one sum XOR: 171 / 153 ps (`testbenches/tb_pg.sp`, 2026-11-13).
- Clock-to-Q grew from 151 to 172.5 ps because each input DFF now also drives a NOR2 input. Tmin ≈ tclk-q + worst + tsetup = 172.5 + 594 + 64 = 831 ps vs 850 measured; the rest is the DFFs' slower real edges (the delay vectors use ideal 50 ps steps). This motivates A1.
- Function: all 512 a/b/c0 combinations PASS for kt = 2 and kt = 3. All 48 delay runs end at correct values. The 89-vector top-level sequence PASSes at Tmin. Hold: shortest path still c0 DFF → s0 XOR, 258 ps vs thold 20 ps (+238 ps) in every row.
- **kt = 3 chosen** (2026-11-13, after Checkpoint B) and made the default in `circuits/pg.sp`, `cla4.sp`, `top.sp`.
- **DFF re-characterisation (A1, A2)** used the same method as Step 5 (one DFF copy per D offset, 1 ps steps over setup −90…−5 ps and hold −60…+40 ps, criterion: correct Q and clock-to-Q ≤ 1.1 × nominal), with the **real post-Change-B Q load: NAND2 + NOR2 + XOR2**. The function test (8 edges) PASSed for each. Reference: the B2 DFF (unchanged sizes) with this load gives clock-to-Q 172.3 / 122.5 ps (Q falls / rises), setup 64 ps, hold 21 ps (`results/measurements/dff_char_B2.txt`).

  | DFF | tclk-q Q falls / Q rises (ps) | tsetup (capture 0 / 1) (ps) | thold (capture 0 / 1) (ps) | tclk-q + tsetup (ps) | Files |
  |---|---|---|---|---|---|
  | B2 (original sizes) | 172.3 / 122.5 | 64 / 25 | 21 / −43 | 236.3 | results/measurements/dff_char_B2.txt |
  | A1 (output inv 2×) | 162.5 / 105.0 | 64 / 33 | 23 / −43 | 226.5 | results/measurements/dff_char_A1.txt |
  | A2 (A1 + stage 2/3) | 131.6 / 115.3 | 73 / 45 | 14 / −51 | 204.6 | results/measurements/dff_char_A2.txt |

- **A1 kept:** Tmin 845 → 820 ps (−25 ps), more than the 10 ps clock-to-Q gain, because the input DFFs' sharper Q edges also speed up the first adder gates. Power 2.63 → 2.82 mW, energy/cycle 2.22 → 2.31 pJ.
- **A2 kept:** Tmin 820 → 795 ps (−25 ps). Clock-to-Q −31 ps but setup +9 ps (b discharges sooner, so node a must settle earlier). **Cost: power 2.82 → 3.33 mW, energy/cycle 2.31 → 2.65 pJ (+15 %), clock source 190 → 247 µW**: the wider stage-2/3 devices switch every cycle.
- Formula fmax for A1 and A2 is the same (1.485 GHz) because worst + tsetup + thold = 586.4 + 64 + 23 = 586.4 + 73 + 14 = 673.4 ps; the formula can't see the clock-to-Q gain.
- Final check of the timing condition: tclk-q + worst + tsetup = 131.6 + 586.4 + 73 = 791 ps vs Tmin 795 ps measured.
- Hold after A2: shortest path c0 DFF → s0 XOR = 218 ps after the edge vs thold 14 ps → margin +204 ps (A1: 208 − 23 = +185 ps).
- **D kept:** Tmin 795 → 775 ps (−20 ps). Combinational worst case only −11 ps (586.4 → 575.5 ps), but the registered circuit gains more, because there c0 arrives at clock-to-Q while t arrives ≈ 164 ps later (NOR2 + inverter), so c0 can take the slow pin. **Cost: Q9 248 → 299 ps (+51 ps)**, because the Q9 vector is the one case where c0 is the late signal. That lowers the handout-formula number for Q9/Q10: 1/(Q9 + 87 ps) = 2.99 → 2.59 GHz. New worst vectors: b2 (t2 on the third pin) and g0-a slow (570 ps). Tmin fails first at 770 ps on g0_a_slow reversed and b2_slow reversed. Energy/cycle 2.65 pJ (unchanged). 512-case function PASS, 89-vector top level PASS at 775 ps, hold: shortest path 228 ps vs 14 ps (+214 ps). Previous order kept in `testbenches/out/cla_c0first_backup.sp`; delay report `results/measurements/d_C0L.txt`.
- Files: `results/measurements/d_1a.txt`, `d_B1.txt`, `d_B2.txt` (delay reports); `testbenches/out/tb_dff_Bload.sp` (clock-to-Q with the new load); `testbenches/tb_pg.sp`, `testbenches/tb_nor2.sp` (new P/G block and NOR2).


### Q7: floorplan (full registered 4-bit adder, `layouts/blocks/top4.mag`)
One abutted row of 57 leaf cells, 5628λ × 158λ = **506.5 µm × 14.2 µm** (7194 µm²). Power rails (metal-1, top VDD / bottom GND) and n-wells connect by abutment. Routing over the cells: metal-3 verticals from each pin, horizontal tracks in metal-4 (17 tracks) and in the free metal-2 bands above/below the cells' channels (10 tracks); 52 routed nets on 19 tracks.

| Region (left → right) | x (λ) | Width | Contents |
|---|---|---|---|
| Bit slice 0 | 0–660 | 660λ = 59.4 µm | DFF a0, DFF b0, NAND2 (g̅), INV (g), NOR2, t-INV, XOR2 (p) |
| Bit slice 1 | 660–1320 | 660λ | same |
| Bit slice 2 | 1320–1980 | 660λ | same |
| Bit slice 3 | 1980–2640 | 660λ | same |
| c0 DFF | 2640–2828 | 188λ | DFF c0 |
| Sum 0 | 2828–3168 | 340λ | XOR2 (s0), DFF s0, load INV |
| Carry group c1 | 3168–3596 | 428λ | NAND2, NAND2, XOR2 (s1), DFF, load INV |
| Carry group c2 | 3596–4100 | 504λ | NAND3, NAND2, NAND3, XOR2 (s2), DFF, load INV |
| Carry group c3 | 4100–4824 | 724λ | NAND4, NAND3, NAND2, NAND4, XOR2 (s3), DFF, load INV |
| Carry group c4 | 4824–5628 | 804λ | NAND5, NAND4, NAND3, NAND2, NAND5, DFF c4, load INV |

**Pitches (regular structures):**
| Pitch | Value |
|---|---|
| Horizontal pitch of the bit slice (input DFFs + P/G), repeated 4× | **660λ = 59.4 µm** |
| Vertical pitch (cell / row height, rail to rail) | **158λ = 14.2 µm** |
| Contact + gate column pitch inside every cell | 16λ = 1.44 µm |
| Metal-2 track pitch inside cells (6 tracks) | 9λ = 0.81 µm |
| Metal-4 routing track pitch / metal-3 vertical pitch | 9λ = 0.81 µm |
| Leaf-cell widths (multiples of the column pitch + 8λ) | INV 28, NAND2 44, NAND3 60, NAND4 140, NAND5 172, NOR2 44, t-INV 44, XOR2 124, DFF 188 λ |

Combinational adder alone (`layouts/blocks/cla4.mag`, same order without DFFs/loads): 38 cells, 2856λ × 158λ = 257.0 µm × 14.2 µm, 41 nets on 17 tracks.

### Q8: full layout, extraction, schematic vs post-layout
`top4`: **DRC 0 errors**; extracted with the section-6 settings: 476 transistors (= 284 adder + 14 DFFs × 13 + 5 load INVs × 2), ports `a0..a3 b0..b3 c0 clk s0..s3 c4 vdd gnd` (same order as `circuits/top.sp`). `cla4` layout: DRC 0, 284 transistors. Function: `cla4` layout PASSES all 512 a/b/c0 combinations (`testbenches/ltb_cla4.sp`); `top4` layout PASSES the 89-vector registered sequence at every period ≥ 985 ps.

| Quantity | Schematic | Post-layout | Δ | Method / file |
|---|---|---|---|---|
| Q9 vector, combinational block (ideal c0 step), slowest output s3 (tpHL) | 299.2 ps | 331.5 ps | +10.8 % | cla4_delay.py; results/measurements/d_L.txt |
| Q9 vector, c4 (tpLH), combinational | 248.3 ps | 271.6 ps | +9.4 % | same |
| Worst case of the 48-run vector set (combinational) | 575.5 ps (b2) | **693.4 ps** (g0-a slow, reversed) | +20.5 % | same |
| **Q9 vector on the registered adder** (from the c0 DFF output ic0 to the last 50 % crossing), s3 tpHL | 304.4 ps | **355.1 ps** | +16.7 % | testbenches/tb_q9_sch.sp, testbenches/tb_q9_L.sp |
| same, c4 tpLH | 250.8 ps | 293.2 ps | +16.9 % | same |
| same, s0 / s1 / s2 (tpHL) | 84.8 / 221.7 / 259.3 ps | 100.8 / 265.4 / 295.3 ps | | same |
| Reverse (c0 1 → 0), s3 tpLH / c4 tpHL | 362.6 / 343.2 ps | 424.9 / 393.9 ps | +17.2 % | testbenches/tb_q9rev_*.sp |
| c0 DFF clock-to-Q into the adder (ic0 rise) | 147.7 ps | 184.3 ps | +24.8 % | tb_q9_*.sp |
| DFF clock-to-Q / setup / hold (leaf cell) | 131.6 / 73 / 14 ps | 144.8 / 86 / 12 ps | | Q5 |
| **Measured Tmin (clock sweep, 89 vectors)** | 775 ps (1.290 GHz) | **985 ps (1.015 GHz)** | +27.1 % | top_run.py tmin; results/measurements/L_top4_tmin*.txt |
| Pavg at Tmin (VDD supply) | 3415 µW at 775 ps | 3272 µW at 985 ps | | top_run.py check |
| Energy per cycle (Pavg × Tmin) | 2.65 pJ | 3.22 pJ | +22 % | |
| Hold check: earliest adder-output change after an edge | 228 ps (thold 14 ps) | 280 ps (thold 12 ps): margin **+268 ps** | | top_run.py check |

Why post-layout is slower: every net now has wire capacitance (metal-3 verticals + metal-4/metal-2 tracks running along a 506 µm row) and the cells have extra diffusion/metal capacitance (Q5: +1–10 %). The registered numbers grow more (+17 %, Tmin +27 %) than the cell-level ones because the long input nets (DFF outputs a, b, c0 to the P/G and CLA gates) and t/g/p nets are on the critical paths. Tmin first fails at 980 ps on the g0-a slow vector (g0 runs from bit slice 0 to the c3/c4 groups, the longest wire on a critical path).

### Q9: post-layout critical path delay (final)
Vector A = 1111, B = 0000, c0 0 → 1 (S 1111 → 0000, C4 = 1), measured from the 50 % point of the rising c0 (at the adder input, i.e. the c0 DFF output) to the 50 % point of each output:

| Output | tpHL / tpLH | Post-layout delay |
|---|---|---|
| S0 | tpHL | 100.8 ps |
| S1 | tpHL | 265.4 ps |
| S2 | tpHL | 295.3 ps |
| **S3** | **tpHL** | **355.1 ps** (slowest output for c0 0 → 1) |
| C4 | tpLH | 293.2 ps |

Reverse transition, same A and B, c0 1 → 0 (S 0000 → 1111, C4 → 0): S3 tpLH **424.9 ps**, C4 tpHL 393.9 ps (`testbenches/tb_q9rev_L.sp`).

**tpd,max (post-layout) = 424.9 ps** (c0 1 → 0, S3 rising, tpLH). Decision 2026-12-01: the handout asks to check both tpLH and tpHL and to take the longest as tpd,max, so the slower toggle direction of c0 defines it. The 0 → 1 direction gives 355.1 ps (S3 falling) and is kept as the second number. For reference: with an ideal c0 step at the combinational block's input, 331.5 ps (0 → 1). Figures: `Q9_postlayout_q9vector.png`, `Q9_postlayout_q9reverse.png` (plot commands in `testbenches/tb_q9_L.sp`, `testbenches/tb_q9rev_L.sp`).

### Q10: post-layout maximum clock frequency
- **Handout formula:** fmax = 1 / (tpd,max + tsetup + thold) = 1 / (424.9 + 86 + 12 ps) = 1 / 522.9 ps = **1.912 GHz** (updated 2026-12-01 with tpd,max = 424.9 ps; with the 0 → 1 direction, 355.1 ps, it was 1 / 453.1 ps = 2.207 GHz).
- **Measured (clock sweep, 89 vectors incl. every critical transition both ways): Tmin = 985 ps → fmax = 1.015 GHz** (980 ps fails on the g0-a slow vector). Unchanged.
- Why they differ: the formula uses the Q9 vector (not the true worst case, 693 ps combinational) and leaves out clock-to-Q. Real condition: T ≥ tclk-q + tpd,worst + tsetup ≈ 185 (c0/a/b DFF outputs with their real load) + 693 + 86 ≈ 964 ps, vs 985 ps measured. At the formula's 523 ps the circuit fails at the very first vectors (`TOPMODEL=top4 top_run.py check 523`, 2026-12-01: vector 1 s0–s3 and vector 2 s2, s3 wrong); likewise at 453 ps.

### Q10: post-layout Tmin breakdown (copied from NOTES.md, 2026-11-16; source `testbenches/tb_tmin_breakdown.sp`, measured 2026-11-13)
Vector that fails first below 985 ps (vector 18): A 0111 → 0110 (a0 falls), B = 0001, c0 = 0; s3 must fall. 50 % → 50 %, from the launching clock edge, extracted layout.

| Segment | Gate / wire | Segment (ps) | Cumulative (ps) |
|---|---|---|---|
| clk → ia0 | a0 input DFF clock-to-Q (captures 0) | 153.3 | 153.3 |
| ia0 → g̅0 | NAND2 (P/G, bit 0) | 119.9 | 273.2 |
| g̅0 → g0 | INV driving the long g0 wire (bit slice 0 → carry groups c2, c3, c4) | 170.2 | 443.4 |
| g0 → n3b | NAND3(t2, t1, g0), carry group c3 | 179.0 | 622.4 |
| n3b → c3 | output NAND4 of c3 | 97.0 | 719.4 |
| c3 → ss3 | sum XOR s3, slow mode (p3 = 0) | 199.5 | **918.9** |
| ss3 → next edge | effective setup in the sweep: 985 − 918.9 | 66 | 985 |

With the characterised setup (86 ps): 153.3 + 765.6 + 86 = 1004.9 ps (conservative). Combinational part 765.6 ps = 78 % of the period.

### Transistor count per block (2026-11-16)
Schematic = MOSFETs in the netlists (`circuits/gates.sp`, `circuits/dff.sp`, `blocks/*.sp`); layout = devices in the extracted netlists (folded transistors count once per finger).

| Block | Gates | Schematic | Layout |
|---|---|---|---|
| P/G slice (× 4) | NAND2, INV, NOR2, 3× INV, XOR2 | 24 (× 4 = 96) | 26 (× 4 = 104) |
| Carry block | 14 NANDs (5 NAND2, 4 NAND3, 3 NAND4, 2 NAND5) | 88 | 132 |
| Sum block | 4 × XOR2 | 48 | 48 |
| **Adder (cla4)** | | **232** | **284** |
| TSPC DFF (× 14) | 9T + output INV | 11 (× 14 = 154) | 13 (× 14 = 182) |
| Load INV (× 5) | spec 20λ/10λ | 2 (× 5 = 10) | 2 (× 5 = 10) |
| **Registered adder (top4)** | | **396** | **476** |

### Q11: post-layout power and PDP
At the measured fmax (T = 985 ps, the fastest period at which the circuit works), inputs switching with the 89-vector sequence (one new vector per cycle), Pavg = VDD/T ∫ I_VDD dt over 88 whole cycles:

| Quantity | Value |
|---|---|
| **Pavg (VDD supply)** | **3.272 mW** |
| Clock source (not in I_VDD; charges the DFFs' clock gates) | 0.223 mW |
| Energy per cycle (Pavg × T) | 3.22 pJ |
| **PDP = Pavg × tpd,max = 3.272 mW × 424.9 ps** (updated 2026-12-01) | **1.390 pJ** |
| (PDP with the 0 → 1 direction, 355.1 ps: 1.162 pJ) | |
| (Reference only: at the formula fmax, T = 523 ps, the circuit fails; Pavg there = 6.003 mW, `top_run.py check 523`, 2026-12-01. At 453 ps: 6.92 mW.) | |

## Part II: SIMD-reconfigurable 8-bit adder — PRE-LAYOUT (schematic, frozen 4-bit design)
Circuits in `circuits/simd.sp`: **simd8** = CLA0 (bits 3..0) → carry-gating cell → CLA1 (bits 7..4); **base8** = CLA0's cout wired straight to CLA1's carry input. Both use the frozen `cla4`. Gating cell `simd_gate`: modeb = INV(simd_mode), nb = NAND2(cout0, modeb) (cout0 on the fast pin), cin1 = INV(nb); unit sizes. Loads: spec 20λ/10λ inverter on every sum bit s0..s7, unit inverter on cout1. Each DUT on its own supply. Script: `testbenches/simd_run.py`.

**Function:** base8, simd8 mode 0, simd8 mode 1 all PASS: 153 vectors (corners incl. 0x0F + 0x01, 0xFF + 0x00 ± cin, 0xFF + 0xFF + 1, and 140 random) × 10 outputs (s0..s7, cout0, cout1). Mode 1 expected = two independent 4-bit sums (upper carry-in 0). 2026-11-13.

**(a) Delay penalty** (spec vector A = 0xFF, B = 0x00, cin0 0 → 1, cin0 → S7; S7 falls):

| Circuit | tpd cin0 → S7 (ps) | Worst of the vector set (ps) (vector) | Date | File |
|---|---|---|---|---|
| base8 | **701.0** | 974.1 (B=00, A=7D, cin0=1, B 02 → 00 reversed: b1 → t1 → cout0 → CLA1 → s7 slow mode) | 2026-11-13 | results/measurements/simd_delay_report.txt |
| simd8, SIMD_MODE = 0 | **789.8** | 1111.2 (same vector) | 2026-11-13 | same |
| simd8, SIMD_MODE = 1 | (S7 doesn't switch: halves independent) | 575.5 (b2 in the low nibble = the 4-bit worst) | 2026-11-13 | same |

**Δtpd = 789.8 − 701.0 = 88.8 ps → delay penalty 12.67 %** (spec vector). On the worst vector: +137.1 ps (+14.07 %). The gating cell puts two gate stages (NAND2 + INV) on the inter-CLA carry. The reverse direction of the spec vector (cin0 1 → 0, S7 rises) is slower: base 793.1 ps, SIMD 925.4 ps.

**Measured Tmin of the registered 8-bit adders** (17 input DFFs → adder → 10 output DFFs, each Q driving a 20λ/10λ inverter; 47-vector sequence with every Part II delay transition in both directions + 16 random; clock sweep, 10 ps then 5 ps steps; `testbenches/simd_run.py tmin`, `testbenches/simd_top.sp`):

| Circuit | Tmin (ps) | Measured fmax (GHz) | First failure below Tmin | Date | File |
|---|---|---|---|---|---|
| base8 (registered) | **1200** | 0.833 | 1195 ps: vector 18 (b1 path → cout0 → CLA1 → s7) | 2026-11-13 | results/measurements/simd_tmin_base*.txt |
| simd8, mode 0 (registered) | **1335** | 0.749 | 1330 ps: vector 18 (same path) | 2026-11-13 | results/measurements/simd_tmin_s0*.txt |

Both fail first on the same vector as the combinational worst case. The 135 ps gap matches the gating cell's worst-case delay penalty (137 ps).

**(b) Power penalty** (Pavg over 10 clock cycles at the **common period T = 1335 ps** (= Tmin of simd8 mode 0, the slower one), identical inputs: 11 random vectors, seed 7, one change per cycle; combinational adders with ideal inputs, each on its own supply). All three registered circuits capture correctly at 1335 ps (`simd_run.py regcheck 1335`: base, mode 0, mode 1 PASS, 47 vectors each).

| Circuit | Pavg (µW) | vs baseline | Energy/cycle P·T (pJ) |
|---|---|---|---|
| base8 | 2317.8 | — | 3.094 |
| simd8, mode 0 | 2347.4 | **+1.28 %** (power penalty) | 3.134 |
| simd8, mode 1 | 2036.5 | -12.14 % (no carry ripples across the halves) | 2.719 |

**(c) EDP = Pavg × tpd²** (P at T = 1335 ps):

| Circuit | EDP with (a) tpd (×10⁻²⁴ J·s) | EDP with worst-case tpd (×10⁻²⁴ J·s) |
|---|---|---|
| base8 | 1139.0 | 2199.3 |
| simd8, mode 0 | 1464.3 (**+28.6 %**) | 2898.5 (+31.8 %) |
| simd8, mode 1 | — | 674.5 |

Superseded (first measurement, kept for the record): at the formula period 788 ps the powers were 3877.4 / 3912.0 / 3422.2 µW (penalty +0.89 %, EDP +28.1 %). That period is shorter than the registered circuits' Tmin, so the 1335 ps numbers above are the ones to report.

Figure: `report/figs/PartII_specvector_s7_prelayout.png` (cin0, S7 of base8 / simd8 mode 0 / mode 1, cout0).

## Part II — POST-LAYOUT
Layouts (generated by `layouts/gen_top.py`, same row template and over-the-cell routing as Part I):

| Layout | Cells | Size | Transistors | DRC | Ports |
|---|---|---|---|---|---|
| Carry-gating cell `gate` (INV on simd_mode, NAND2, INV) | 3 | 100λ × 158λ = 9.0 × 14.2 µm | 8 | 0 | cout0 simd_mode cin1 vdd gnd |
| base8 (CLA0 cells, then CLA1 cells, cout0 → CLA1 directly) | 76 | 5712λ × 158λ = 514.1 × 14.2 µm | 568 | 0 | as circuits/simd.sp |
| simd8 (CLA0, gating cell, CLA1) | 79 | 5812λ × 158λ = 523.1 × 14.2 µm | 576 | 0 | as circuits/simd.sp |

**Function (post-layout):** base8, simd8 mode 0 and simd8 mode 1 all PASS the 153-vector × 10-output check (`simd_run.py check L_simd_lib.sp`). Gating cell: mode 0 passes cout0 with full swing; mode 1 holds cin1 ≤ 2.2 mV (`testbenches/tb_gate.sp`).

**Gating cell, schematic vs layout** (cout0 → cin1, driving CLA1's carry-input load = c0 pins of its first-level NAND2/3/4/5 + s4 XOR; ideal 50 ps input):

| | Schematic | Layout | Δ |
|---|---|---|---|
| cout0 ↑ → cin1 ↑ (mode 0) | 195.5 ps | 211.9 ps | +8.4 % |
| cout0 ↓ → cin1 ↓ (mode 0) | 190.6 ps | 211.4 ps | +10.9 % |
| cin1 in mode 1 (max) | 2.1 mV | 2.2 mV | |

**Task 3 / (a) delays (post-layout, same vector set as pre-layout, `results/measurements/L_simd_delay_report.txt`):**

| Circuit | (a) cin0 → S7, A=FF B=00, cin0 0→1 (S7 falls) | Worst of the vector set |
|---|---|---|
| base8 | **773.5 ps** (pre-layout 701.0) | 1112.1 ps (A=FF cin0=0, B 01 → 00: b0 → g0 → cout0 → CLA1 → s7) |
| simd8, SIMD_MODE = 0 | **892.1 ps** (pre-layout 789.8) | 1291.6 ps (same vector) |
| simd8, SIMD_MODE = 1 | (S7 doesn't switch) | 680.7 ps (high nibble g4 path, = a 4-bit adder) |

**(a) Delay penalty, post-layout: Δtpd = 892.1 − 773.5 = 118.6 ps → +15.33 %** (pre-layout +88.8 ps, +12.67 %). On the worst vector: +179.5 ps (+16.1 %). The penalty grows after layout because the gating cell adds its own wiring (cout0 to the NAND2, cin1 back to CLA1's gates) on top of the two gate stages.

**Registered Tmin, post-layout** (extracted adders + extracted DFF layout `L_dff` for all 27 flip-flops, same 47-vector sequence; `DFFLIB=L_dffwrap.sp simd_run.py tmin … L_simd_lib.sp`):

| Circuit | Tmin post-layout | Measured fmax | Pre-layout Tmin | First failure below Tmin |
|---|---|---|---|---|
| base8 | **1430 ps** | 0.699 GHz | 1200 ps | 1425 ps: vector 9 (A=FF cin0=0, B 01 → 00: b0 → g0 → cout0 → CLA1 → s7) |
| simd8, mode 0 | **1615 ps** | 0.619 GHz | 1335 ps | 1610 ps: vector 9 (same path) |

**(b) Power penalty, post-layout** (Pavg over 10 cycles at the common period **T = 1615 ps** = Tmin of simd8 mode 0, the slower; identical inputs, 11 random vectors seed 7; all three registered post-layout circuits capture correctly at 1615 ps: `regcheck` base / mode 0 / mode 1 PASS):

| Circuit | Pavg (µW) | vs baseline | Energy/cycle (pJ) |
|---|---|---|---|
| base8 | 2281.0 | — | 3.684 |
| simd8, mode 0 | 2311.1 | **+1.32 %** | 3.732 |
| simd8, mode 1 | 2008.7 | -11.94 % | 3.244 |

**(c) EDP = Pavg × tpd², post-layout:**

| Circuit | EDP with (a) tpd (×10⁻²⁴ J·s) | EDP with worst-case tpd (×10⁻²⁴ J·s) |
|---|---|---|
| base8 | 1364.7 | 2821.1 |
| simd8, mode 0 | 1839.3 (**+34.8 %**) | 3855.4 (+36.7 %) |
| simd8, mode 1 | — | 930.7 |

**Summary of the SIMD penalties (mode 0 vs baseline):**

| | Pre-layout | Post-layout |
|---|---|---|
| (a) Δtpd, spec vector | +88.8 ps (+12.67 %) | **+118.6 ps (+15.33 %)** |
| Registered Tmin | 1200 → 1335 ps (+11.3 %) | 1430 → 1615 ps (+12.9 %) |
| (b) power penalty | +1.28 % | **+1.32 %** |
| (c) EDP penalty | +28.6 % | **+34.8 %** |

## Part III — Verilog (simulation; FPGA lab results at the end of this file)
Icarus Verilog 13.0 (`iverilog -g2012`), waveforms in GTKWave. Files in `verilog/`:
- `cla4.v`: structural model that mirrors the transistor circuit gate for gate: `pg_slice` (g̅ = NAND2, g = INV, t = INV(NOR2) = a + b, p = XOR2), `carry_block` (the frozen NAND-NAND equations with t, same pin order), `sum_block` (s = XOR2(c, p)), `cla4`; `dff` (behavioural positive-edge flip-flop, stand-in for the TSPC) and `cla4_reg` (Fig. 1(i): input DFFs → cla4 → output DFFs).
- `simd8.v`: `simd_gate` (INV, NAND2, INV), `simd8` (CLA0 → gating cell → CLA1), `base8` (cout0 wired to CLA1).
- Behavioural models (added 2026-11-15, Part III asks for behavioural Verilog): `cla4_beh` in `cla4.v` (`assign {c4, s} = a + b + c0;`) and `simd8_beh` in `simd8.v` (two `+` nibbles, `cin1 = cout0 & ~simd_mode`). Same testbenches, same vectors; each is checked against the expected sum **and** bit-for-bit against the structural model.
- Testbenches: `tb_cla4.v`, `tb_simd8.v` (self-checking, PASS/FAIL counts, VCD dump).

| Test | Vectors | Checked against | Result | Date |
|---|---|---|---|---|
| cla4, combinational | all 512 (a, b, c0) | {c4, s} = a + b + c0 | **512 PASS, 0 FAIL** | 2026-11-14 |
| cla4_reg, registered | all 512, one per clock | result of the vector captured at edge k appears after edge k+1 | **512 PASS, 0 FAIL** | 2026-11-14 |
| simd8, SIMD_MODE = 0 | 10 corner + 1000 random (seed 2025112004) | {cout1, s} = a + b + cin0, cout0 = low-nibble carry | **1010 PASS, 0 FAIL** | 2026-11-14 |
| simd8, SIMD_MODE = 1 | same 1010 | low: a[3:0] + b[3:0] + cin0; high: a[7:4] + b[7:4] + 0 | **1010 PASS, 0 FAIL** | 2026-11-14 |
| base8 | same 1010 | a + b + cin0 | **1010 PASS, 0 FAIL** | 2026-11-14 |
| cla4_beh (behavioural) | all 512 | {c4, s} = a + b + c0 | **512 PASS, 0 FAIL** | 2026-11-15 |
| cla4_beh vs cla4 (structural) | all 512 | identical {c4, s} | **512 MATCH, 0 MISMATCH** | 2026-11-15 |
| simd8_beh, SIMD_MODE = 0 | same 1010 | as simd8 mode 0 | **1010 PASS, 0 FAIL** | 2026-11-15 |
| simd8_beh, SIMD_MODE = 1 | same 1010 | as simd8 mode 1 | **1010 PASS, 0 FAIL** | 2026-11-15 |
| simd8_beh vs simd8 (structural) | 1010 × 2 modes | identical {cout1, cout0, s} | **2020 MATCH, 0 MISMATCH** | 2026-11-15 |

Testbench sanity check (2026-11-15): a deliberately broken `cla4_beh` (c0 dropped) gave 256 FAIL / 256 MISMATCH, and a broken `simd8_beh` (no mode gating) gave 514 FAIL in mode 1, so the checks do detect errors. Source: `vvp tb_cla4.vvp`, `vvp tb_simd8.vvp`.

Corner vectors include the Part II spec vector (FF + 00 + 1), the mode-1 example from the project plan (0F + 01 → low nibble 0000, cout0 = 1, high nibble unaffected), FF + FF + 1, 00 + 00. Figures: `report/figs/PartIII_gtkwave_cla4_registered.png`, `PartIII_gtkwave_simd8_modes.png`.

## Schematic vs post-layout (Q5, Q8)

### Q5: leaf cells (layout generated by `layouts/gen_cells.py`, 2026-11-13)
Template: cell height 158λ (14.2 µm), NMOS row ≤ 30λ, PMOS row ≤ 40λ (wider transistors folded into fingers), metal-1 vertical / metal-2 horizontal (6 tracks in the channel). Every cell: **DRC 0 errors**; extracted with the project extraction settings (`ext2spice scale off`, cthresh 0, rthresh 0, subcircuit top on); devices renamed to CMOSN/CMOSP; ports, transistor counts and total widths per gate input checked against the schematic. Function: every gate's exhaustive truth table PASS with the layout cell in the testbench (`testbenches/test_cells.py`: the DUTs in `tb_<gate>.sp` replaced by `L_<gate>`, everything else unchanged).

| Cell | Size (λ) | Size (µm) | DRC | Transistors | Function |
|---|---|---|---|---|---|
| INV (unit, also the spec load inverter) | 28 × 158 | 2.5 × 14.2 | 0 | 2 | PASS |
| NAND2 | 44 × 158 | 4.0 × 14.2 | 0 | 4 | PASS |
| NAND3 | 60 × 158 | 5.4 × 14.2 | 0 | 6 | PASS |
| NAND4 (NMOS 2 × 20λ, PMOS 2 × 10λ fingers) | 140 × 158 | 12.6 × 14.2 | 0 | 16 | PASS |
| NAND5 (NMOS 2 × 25λ, PMOS 2 × 10λ fingers) | 172 × 158 | 15.5 × 14.2 | 0 | 20 | PASS |
| NOR2 | 44 × 158 | 4.0 × 14.2 | 0 | 4 | PASS |
| t-INV 3× (NMOS 2 × 15λ, PMOS 2 × 30λ) | 44 × 158 | 4.0 × 14.2 | 0 | 4 | PASS (both edges full swing) |
| XOR2 (12T) | 124 × 158 | 11.2 × 14.2 | 0 | 12 | PASS |
| TSPC DFF (stage-2 NMOS 2 × 20λ fingers) | 188 × 158 | 16.9 × 14.2 | 0 | 13 | PASS (8 edges) |

**Delays, schematic vs layout:**

| Cell | Path (FO4 load, same testbench) | Schematic (ps) | Layout (ps) | Δ |
|---|---|---|---|---|
| INV | input → y fall | 64.0 | 68.3 | +6.8 % |
| INV | input → y rise | 76.1 | 81.0 | +6.4 % |
| NAND2 | a (nearest) → y fall | 75.4 | 81.1 | +7.5 % |
| NAND2 | b → y fall | 82.9 | 88.0 | +6.1 % |
| NAND2 | a (nearest) → y rise | 103.5 | 111.0 | +7.3 % |
| NAND2 | b → y rise | 119.1 | 125.9 | +5.7 % |
| NAND3 | a (nearest) → y fall | 87.7 | 92.7 | +5.7 % |
| NAND3 | c (farthest) → y fall | 108.9 | 112.7 | +3.5 % |
| NAND3 | a (nearest) → y rise | 130.7 | 138.1 | +5.6 % |
| NAND3 | c (farthest) → y rise | 176.5 | 182.2 | +3.3 % |
| NAND4 | a (nearest) → y fall | 98.6 | 103.9 | +5.4 % |
| NAND4 | d (farthest) → y fall | 140.0 | 142.9 | +2.1 % |
| NAND4 | a (nearest) → y rise | 157.9 | 169.3 | +7.3 % |
| NAND4 | d (farthest) → y rise | 247.9 | 256.5 | +3.5 % |
| NAND5 | a (nearest) → y fall | 107.3 | 113.1 | +5.4 % |
| NAND5 | e (farthest) → y fall | 176.1 | 178.5 | +1.4 % |
| NAND5 | a (nearest) → y rise | 185.1 | 197.2 | +6.5 % |
| NAND5 | e (farthest) → y rise | 333.4 | 342.1 | +2.6 % |
| NOR2 | a (nearest) → y fall | 99.5 | 105.0 | +5.6 % |
| NOR2 | b → y fall | 121.0 | 126.8 | +4.8 % |
| NOR2 | a (nearest) → y rise | 117.2 | 123.0 | +5.0 % |
| NOR2 | b → y rise | 130.1 | 136.1 | +4.6 % |
| XOR2 | a → y fall, b=0 (buffer) | 212.2 | 233.8 | +10.1 % |
| XOR2 | a → y fall, b=1 (inverting) | 123.2 | 127.7 | +3.6 % |
| XOR2 | a → y rise, b=0 (buffer) | 258.9 | 282.0 | +8.9 % |
| XOR2 | a → y rise, b=1 (inverting) | 147.6 | 151.7 | +2.8 % |
| t-INV (3×) | a → t fall, driving t1's 6 carry inputs | 64.9 | 65.1 | +0.4 % |
| t-INV (3×) | a → t rise | 68.0 | 68.4 | +0.6 % |

**TSPC DFF, schematic vs layout** (same method: 1 ps D-offset sweep, criterion correct Q and clock-to-Q ≤ 1.1 × nominal; Q load NAND2 + NOR2 + XOR2):

| Quantity | Schematic | Layout | Δ | Files |
|---|---|---|---|---|
| Clock-to-Q (Q falls / rises), characterisation | 131.6 / 115.3 ps | **144.8** / 128.0 ps | +10.0 % | results/measurements/dff_char_A2.txt, results/measurements/L_dff_char.txt |
| Clock-to-Q in the function test | 131.0 / 113.7 ps | 145.5 / 132.7 ps | +11.1 % | testbenches/tb_dff.sp, testbenches/ltb_dff.sp |
| Setup time | 73 ps | **86 ps** | +13 ps | |
| Hold time | 14 ps | **12 ps** | −2 ps | |

(Final cells: every port is a full-width metal-2 pin track, which the block router uses; numbers above are after that change, 2026-11-13.) Layout cells are 1–10 % slower than the schematic: wiring and extra diffusion capacitance (5λ contact-to-gate spacing, metal tracks). The largest gaps are the XOR2 in buffer mode (+9–10 %, its a̅/b̅ go along metal-2 tracks to the core gates) and the DFF setup (+12 ps, node a has more capacitance to charge through two series PMOS). The 3× t inverter is unchanged because its external load dominates.

### Q5: standalone block layouts (2026-12-01)
P/G slice, carry block and sum block generated as standalone layouts from the same leaf cells, with the same order and the same over-the-cell router as inside `cla4`/`top4` (`layouts/gen_top.py pgslice | carry | sumblk`). The frozen `top4`/`cla4` files were not touched (checksums identical before and after). Extracted with the section-6 settings; ports in the schematic subcircuit order.

| Block | Cells | Size | Transistors (schematic → layout) | DRC | Function |
|---|---|---|---|---|---|
| P/G slice `pgslice` (NAND2, INV, NOR2, t-INV 3×, XOR2) | 5 | 284λ × 158λ = 25.6 × 14.2 µm | 24 → 26 (t-INV folded) | 0 | 4 bits × 4 combinations PASS (`check_truth.py pg`) |
| Carry block `carry` (14 NANDs) | 14 | 1224λ × 158λ = 110.2 × 14.2 µm | 88 → 132 (NAND4/5 folded) | 0 | Step 2 vectors 1–5 PASS (`check_vectors.py`) |
| Sum block `sumblk` (4 × XOR2(c, p)) | 4 | 496λ × 158λ = 44.6 × 14.2 µm | 48 → 48 | 0 | 4 bits × 4 combinations PASS |

**Delays, schematic vs layout** (same testbench, DUT swapped; P/G: `testbenches/tb_pg.sp` vs `testbenches/ltb_pg.sp`, real fanout loads; carry: `testbenches/tb_cla.sp` vs `testbenches/ltb_cla.sp`, Q9 vector, sum-XOR/inverter loads; sum: `testbenches/out/tb_sumblk_cmp.sp`, spec 20λ/10λ load on every sum output). Script: `testbenches/test_blocks.py`, 2026-12-01.

| Block | Path | Schematic (ps) | Layout (ps) | Δ |
|---|---|---|---|---|
| P/G slice | a → g̅ fall (b = 1) | 54.8 | 62.5 | +14.0 % |
| P/G slice | a → g̅ rise (b = 1) | 74.6 | 85.7 | +14.9 % |
| P/G slice | a → g rise (b = 1) | 158.7 | 175.8 | +10.7 % |
| P/G slice | a → g fall (b = 1) | 182.1 | 202.9 | +11.4 % |
| P/G slice | a → t rise (b = 0, t1's load) | 154.4 | 169.1 | +9.6 % |
| P/G slice | a → t fall (b = 0) | 159.1 | 176.3 | +10.8 % |
| P/G slice | a → p fall (b = 1, inverting) | 64.8 | 69.7 | +7.5 % |
| P/G slice | a → p rise (b = 1, inverting) | 63.8 | 69.7 | +9.3 % |
| P/G slice | a → p rise (b = 0, buffer) | 171.4 | 194.6 | +13.5 % |
| P/G slice | a → p fall (b = 0, buffer) | 152.5 | 173.9 | +14.0 % |
| Carry block | c0 → c1 rise / fall | 122.8 / 128.2 | 143.1 / 150.4 | +16.6 / +17.3 % |
| Carry block | c0 → c2 rise / fall | 161.9 / 178.8 | 179.5 / 199.3 | +10.9 / +11.5 % |
| Carry block | c0 → c3 rise / fall | 206.8 / 241.0 | 235.1 / 271.2 | +13.7 / +12.5 % |
| Carry block | c0 → c4 rise / fall | 237.1 / 299.5 | 272.7 / 339.4 | +15.0 / +13.3 % |
| Sum block | c → s fall / rise, p = 1 (inverting) | 49.9 / 50.3 | 55.0 / 56.0 | +10.2 / +11.4 % |
| Sum block | c → s rise / fall, p = 0 (buffer) | 155.2 / 136.8 | 174.5 / 155.3 | +12.4 / +13.6 % |

The schematic P/G rows are also the **frozen P/G delay table** (OR-propagate, kt = 3), replacing the superseded Step 1 table. Blocks are 7–17 % slower after layout, more than the leaf cells (1–10 %), because the blocks add over-the-cell routing (metal-3 risers and metal-4/metal-2 tracks): e.g. c0 runs the whole 110 µm of the carry block, and c0 → c1 (+17 %) has the most wire relative to its gate delay. Figures: `Q5_layout_block_pgslice.png`, `Q5_layout_block_carry.png`, `Q5_layout_block_sum.png`.

### Worst-path breakdown after A2 (schematic, 2026-11-13) — before iteration D
(This breakdown motivated iteration D: t0 entered the first-level NAND4 on its slowest pin. After D, t0 is on the fastest pin and the worst vector is b2, 575.5 ps.)

Worst vector b0 1 → 0 with A = 0110, B0 = 1 → 0, c0 = 1 (s3 falls), total 585 ps (single adder copy, ideal input step; matches 586.4 ps in the delay set).

| Stage | Cumulative (ps) | Stage delay (ps) | Why |
|---|---|---|---|
| b0 → t0 (NOR2 + 3× inverter, 4 loads) | 164.4 | 164.4 | b is on the NOR2's farther PMOS pin |
| t0 → n3a = NAND4(c0, t2, t1, t0) | 343.7 | 179.3 | **t0 is the last (slowest) input of this NAND4**; rising output must charge the whole stack |
| n3a → c3 (output NAND4, first pin) | 420.3 | 76.6 | the c0 term enters on the fast pin |
| c3 → s3 (sum XOR, slow mode, p3 = 0) | 585.0 | 164.7 | XOR in buffer mode waits for its internal inverter |

(p0 itself settles at 170 ps, off the critical path.) File: `testbenches/tb_worst_breakdown.sp`.

## Part III-2 — FPGA tops, simulation only (2026-12-01; board and toolchain not known yet, no constraints)
`fpga/top_cla4.v`, `top_simd8.v`, `top_scope.v`, `common.v`; cores `verilog/cla4.v`, `verilog/simd8.v` unchanged. Testbench `fpga/tb_fpga.v` (CLK_HZ = 100 / SLOW_HZ = 5 / DB_N = 4 for the LED tops; CLK_HZ = 4 MHz for the scope top). Icarus 13.0.

| Top | Checks | Result |
|---|---|---|
| top_cla4 | 512 vectors free-running (result one adder clock after capture), latency, 4 single-step | **518 PASS, 0 FAIL** |
| top_simd8 | 10 corners + 200 random × 2 modes, cin0 alternating via toggle buttons, 1 single-step | **421 PASS, 0 FAIL** |
| top_scope | every adder-clock edge, 4 pattern/mode settings at 1 MHz, vs reference model; 1 kHz period | **11234 PASS, 0 FAIL** |

Mutation check: broken copies (output carry forced, SIMD mode forced to 0, scope c4 forced to 1) give 259 / 92 / 5617 FAIL. Figures: `PartIII2_gtkwave_fpga_cla4top.png`, `PartIII2_gtkwave_fpga_scope.png`.

## Part III-2 — Boolean Board design, simulation (2026-12-01, supersedes the board-independent tops above)
Board: Real Digital Boolean Board, xc7s50csga324-1, 100 MHz. Pins verbatim from the official master XDC (`fpga/boolean_master.xdc`); polarities from the board schematic (switches, buttons, LEDs active-high; 7-segment anodes and segments active-low; SEG[0..7] = CA..CG, DP). Files: `fpga/top_cla4.v`, `top_simd8.v`, `top_bist.v`, `common.v`, `boolean_cla4.xdc`, `boolean_simd8.xdc`, `build.tcl`, `schematic.tcl`, `program.tcl`. Icarus 13.0, `-Wall`: no warnings. Verilator not installed.

| Testbench | Checks | Result |
|---|---|---|
| tb_boolean.v, top_cla4 | 512 vectors single-step (LEDs + both displays decoded from the pins), worst case A 0111→0110 B 0001 c0 0 with latency, reset, 512 free-running | **1029 PASS, 0 FAIL** |
| tb_boolean.v, top_simd8 | BTN2/BTN3 loads; 6 run-sheet + 3 corner + 60 random vectors × 2 modes (LEDs + displays); free-running | **140 PASS, 0 FAIL** |
| tb_boolean.v, BIST | PASS view after a full round (512 + 2 × 131072 vectors) in both tops; injected fault → FAIL view, 100 errors | **4 PASS, 0 FAIL** |
| tb_scope.v, top_scope (unchanged, not built for this board: no header pins in the master XDC) | every adder-clock edge, 4 settings + 1 kHz period | **2002 PASS, 0 FAIL** |
| verilog/tb_cla4.v, tb_simd8.v (re-run) | as in Part III-1 | **ALL PASS** |

Mutation check: LED bits swapped in top_cla4 and the display digit order reversed in `sevenseg` → 785 / 133 / 4 FAIL. Vivado synthesis, implementation, reports and board tests: pending (lab PC).

### Part III-2 additions (2026-12-01, before the lab)
- `(* DONT_TOUCH = "true" *)` on `core` in both tops and on `u_s4`, `u_h4`, `u_s8`, `u_h8` in `bist`, so Vivado keeps them as separate blocks (cannot merge them with the reference arithmetic). Check in `util_hier.txt` (new: `report_utilization -hierarchical` in build.tcl).
- SW12 = BIST fault injection: flips sum bit 0 of both structural cores at the comparator. tb_boolean.v: SW12 on for 600 clocks (phase 0 → 1) → **600 errors** in each top, FAIL view, LED12 on; after SW12 off + BTN1, PASS again after a clean round. BIST checks now **9 PASS, 0 FAIL**; a copy with `inject` disconnected fails (0 errors counted). top_cla4 1029 / top_simd8 140 / top_scope 2002 / verilog tbs: ALL PASS; `-Wall` lint: 0 lines.

### Part III-2: simplified top_cla4 (2026-12-01, supersedes the top_cla4 rows above)
`fpga/top_cla4.v` replaced by the student's simplified version (no BIST; 3 sources: verilog/cla4.v, fpga/common.v, fpga/top_cla4.v). Same ports and pins. top_simd8 and its BIST unchanged.

| Test | Result |
|---|---|
| verilog/tb_cla4.v, all 512 (a, b, c0) | **512 / 512 / 512 PASS** (structural, behavioural, registered) |
| fpga/tb_boolean.v, top_cla4: reset, 9 run-sheet rows (LEDs + displays), 512 single-step, worst case A 0111→0110 B 0001 c0 0 with latency, reset, 512 free-running | **1039 PASS, 0 FAIL** |
| fpga/tb_boolean.v, top_simd8 / top_simd8 BIST | **140 PASS / 6 PASS, 0 FAIL** |
| same testbench against vivado_handoff/src, cla4-only version against vivado_cla4/src | ALL PASS |
| Icarus -Wall on cla4.v + common.v + top_cla4.v | **1 warning**: top_cla4.v has no `timescale (inherits it); 0 otherwise. Simulation-only; Vivado ignores timescales |

Mutation check: two sum bits swapped on the LEDs → 517 FAIL (incl. 2 of the 9 table rows). No board results yet.

- 2026-12-01: `` `timescale 1ns/1ps `` added as line 1 of top_cla4.v (all three copies, at your request). Icarus -Wall on cla4.v + common.v + top_cla4.v: **0 warnings**; tb_boolean ALL PASS.

### Part III-2: simplified top_simd8 (2026-12-01, supersedes the top_simd8 and BIST rows above)
`fpga/top_simd8.v` replaced by the student's simplified version (no BIST; 4 sources: verilog/cla4.v, verilog/simd8.v, fpga/common.v, fpga/top_simd8.v). Same ports and pins (61, one each). `top_bist.v` and the BIST version of the board testbench moved to `fpga/unused/`; deleted from `vivado_handoff/src/`.

| Test | Result |
|---|---|
| Icarus -Wall, top_cla4 (3 files) / top_simd8 (4 files) / all live sources + testbenches | **0 / 0 / 0 warnings** |
| fpga/tb_boolean.v, top_simd8: reset, 6 run-sheet rows × 2 modes + 3 corners + 60 random (BTN2/BTN3/BTN0, LEDs + displays), free-running in both modes | **141 PASS, 0 FAIL** |
| fpga/tb_boolean.v, top_cla4 | **1039 PASS, 0 FAIL** |
| verilog/tb_simd8.v (10 corners + 1000 random, both modes, structural + behavioural + baseline) | **1010 PASS × 5, ALL PASS** |
| verilog/tb_cla4.v (512) / fpga/tb_scope.v | ALL PASS / ALL PASS |

Mutation check: LED8/LED9 swapped → FAIL on every table row with cout0 ≠ cout1. No board results yet.

## Part III-2 — FPGA lab results (board run 2026-12-02; final tops with scope mode)
Source files: `results/fpga/` (scope photos `scope/`, readouts `notes.txt`, open items `QUESTIONS.md`). Board: Real Digital Boolean Board, xc7s50csga324-1, 100 MHz; Vivado 2023.2 (stated by the student).
Final tops `fpga/top_cla4.v`, `fpga/top_simd8.v` = the student's `results/fpga/final_src/top_*_s.v`: SW13 = scope mode (c0/cin toggles every 50 clocks = 1 MHz; registers enabled every 100 MHz clock); servo test points CLA J4 c0_reg, J5 c4_reg, J6 s_reg[3], J7 c0_in; SIMD J4 cin_reg, J5 co1_reg, J6 co0_reg, J7 s_reg[7].

**Synthesis / implementation** (only what was supplied; the Vivado report files were NOT in the project folder):
| Item | Value | Source |
|---|---|---|
| standalone cla4_reg run | **14 FF, 6 LUT, 0 errors** | student's message, 2026-12-02 |
| top_cla4 / top_simd8 utilisation, util_hier core rows, WNS, WHS, power | **missing** | reports not supplied (QUESTIONS.md #3) |

**Oscilloscope** (Keysight; manual-cursor readouts from the photos):
| Test | Scope settings (readout) | Readout | Observation |
|---|---|---|---|
| C1 CLA J4 c0_reg → J5 c4_reg, A=1111 B=0000 | CH1 2 V/div, CH2 200 mV/div, 50 ns/div, trig CH1 ↑ 1.69 V | X1 −3.800 ns, X2 6.200 ns, **ΔX 10.000 ns**, 1/ΔX 100.00 MHz | J5 rises one clock after J4 |
| C4 CLA carry → J6 s3 | CH1 2 V/div, CH2 100 mV/div, 100 ns/div, trig CH1 ↑ 1.65 V | **ΔX 10.000 ns** | J6 = inverse of CH1 |
| S1 SIMD mode 0, FF+00 | CH1 2 V/div, CH2 1 V/div, 10 ns/div, trig CH1 ↑ 1.56 V | X1 −5.300 ns, X2 4.700 ns, **ΔX 10.000 ns** | cout1 follows cin one clock later (CH2 = earlier trace) |
| S2 SIMD mode 1, FF+00 | CH1 1 V/div, CH2 100 mV/div, 200 ns/div, trig CH1 ↑ 1.64 V, 10:1 | — | cout1 flat; only coupling ringing at cin edges |
| S3 SIMD mode 1, FF+00 | CH1 1 V/div, CH2 1 V/div, 20 ns/div, trig CH1 ↑ 1.64 V | **ΔX 10.000 ns** | cout0 follows cin one clock later |
Graticule estimates (not measurements): cin period ≈ 1 µs (1 MHz), swing ≈ 3.2–3.4 V.

**Simulation of the final tops** (fpga/tb_boolean.v with SW13 checks, Icarus 13.0, 2026-12-02):
| Test | Result |
|---|---|
| Icarus -Wall top_cla4 / top_simd8 | **0 / 0 warnings** |
| top_cla4 (previous checks + 300 scope-mode clocks + edge timing) | **1343 PASS, 0 FAIL**; J7 half period 500 ns, J7→J4 10 ns, J4→J5 10 ns |
| top_simd8 (previous checks + 2 × 300 scope-mode clocks + edge timing) | **744 PASS, 0 FAIL**; mode 0 J4→J5 10 ns, J4→J6 10 ns; mode 1 J4→J6 10 ns, J5 never rises |
| verilog/tb_cla4.v, tb_simd8.v, fpga/tb_scope.v | ALL PASS |
| mutants: old tops (no SW13) / mode gating removed | 301 + 302 FAIL / 185 FAIL (detected) |
Board LED/display tests: results not supplied (no photos); Pass column open (QUESTIONS.md #1–2).
**Board photos, top_cla4 (2026-12-02, `results/fpga/board/`):** rows run on the board = 3, 5, 6 (student's choice).
| Row | Inputs | Expected | Board (display / LEDs) | Result |
|---|---|---|---|---|
| 3 | 1111 + 0000 + 1 | 1 0000 | inputs F 0 _ 1, result 1 0, LD4 only | **PASS** |
| 5 | 0110 + 0001 + 0 (worst case, 2nd press) | 0 0111 | inputs 6 1 _ 0, result 0 7, LD2–LD0 | **PASS** |
| 6 | 1111 + 1111 + 1 | 1 1111 | inputs F F _ 1, result 1 F, LD4–LD0 | **PASS** |
Result display D0 is physically the LEFT module (DISP1), inputs D1 the RIGHT (DISP2). SIMD board photos: not supplied.
**Board photos, top_simd8 (2026-12-02, `results/fpga/board/`; portrait photos rotated upright):** rows 1–3 run in both modes.
| Row | Inputs | Mode | Expected sum / cout1 / cout0 | Board (display / LEDs) | Result |
|---|---|---|---|---|---|
| 1 | 0F + 01 + 0 | 0 | 10 / 0 / 1 | 0 1 0 · 0F 01; LD9, LD4 | **PASS** |
| 1 | 0F + 01 + 0 | 1 | 00 / 0 / 1 | 0 0 0 · 0F 01; LD15, LD9 | **PASS** |
| 2 | FF + 00 + 1 | 0 | 00 / 1 / 1 | 1 0 0 · FF 00; LD9, LD8 | **PASS** |
| 2 | FF + 00 + 1 | 1 | F0 / 0 / 1 | 0 F 0 · FF 00; LD15, LD9, LD7–4 | **PASS** |
| 3 | FF + FF + 1 | 0 | FF / 1 / 1 | 1 F F · FF FF; LD9–0 | **PASS** |
| 3 | FF + FF + 1 | 1 | EF / 1 / 1 | 1 E F · FF FF; LD15, LD9–5, LD3–0 | **PASS** |
**Vivado, top_cla4 (Project Summary screenshot, 2026-12-02, `results/fpga/reports/cla_vivado_project_summary_WNS5.443ns.jpg`):**
| Item | Value |
|---|---|
| Synthesis | complete, 29 warnings (Vivado Synthesis Defaults), part xc7s50csga324-1 |
| Implementation | complete, no errors or warnings (Vivado Implementation Defaults) |
| DRC | no violations |
| Setup timing @ 100 MHz | **WNS = 5.443 ns**, TNS = 0 ns, 0 failing endpoints, 195 endpoints → slowest path uses 10 − 5.443 = 4.557 ns |
| WHS, power, utilisation | not in the screenshots |
Also: schematic (`cla_vivado_schematic_top_cla4.jpg`) and device view (`cla_vivado_device_view.jpg`, logic in clock region X1Y1).

**Vivado FINAL builds (2026-12-02, with scope mode + servo pins; supersede the earlier top_cla4 Project Summary values WNS 5.443 ns / 195 endpoints).** Screenshots in `results/fpga/reports/` (cla4_*, simd8_*).
| | top_cla4 | top_simd8 |
|---|---|---|
| WNS / WHS / WPWS | 5.493 / 0.159 / 4.500 ns | 4.827 / 0.158 / 4.500 ns |
| Failing / total endpoints | 0 / 218 | 0 / 413 |
| LUT / FF / IO / BUFG | 50 / 141 / 58 / 1 | 71 / 227 / 61 / 1 |
| Power, DRC | not recorded for the final build | 0.12 W total on-chip (mostly device static, confidence Low); no DRC violations |
"All user specified timing constraints are met" for both at 100 MHz. Adder core alone: 6 LUT + 14 FF (standalone cla4_reg synthesis, Vivado 2023.2). Board logic: debouncers with 32-bit counters (2 in top_cla4, 4 in top_simd8), switch synchroniser, 7-segment driver, scope-mode counter.
