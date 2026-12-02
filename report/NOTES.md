# NOTES: concepts, design decisions, viva questions

Running notes for the viva. Each entry is short: what, why, and a likely question with an answer.

## Setup and tool facts
- **Course files:** `models/TSMC_180nm.txt` (BSIM3v3, LEVEL 8; models `CMOSN`, `CMOSP`) and `models/SCN6M_DEEP.09.tech27` (Magic, λ = 0.09 µm). They are identical to the copies in the 2024 senior's project.
- **λ and L:** λ = 0.09 µm, so L = 2λ = 0.18 µm for every transistor.
- **Magic tech:** always load the course tech before opening a cell; check with `cif lambda out` ≈ 0.09.
- **Extraction:** `ext2spice scale off` gives real-unit netlists. Rename `nfet`/`pfet` → `CMOSN`/`CMOSP`.

## Design decisions
- **Gate library (Step 0):** `circuits/gates.sp` has INV, NAND2 to NAND5 and XOR2 in static CMOS. Sizes are subcircuit parameters in λ (`wn`, `wp`), so later resizing is one change per instance, e.g. `nand5 wn=60`.
- **NAND sizing rule:** each series NMOS is 10λ × (number in series), so the pull-down matches a 10λ unit inverter. Parallel PMOS stay 20λ, so one PMOS on matches the unit inverter's pull-up.
- **XOR2:** 12T = two input inverters + 8T core. Pull-down: (a·b) ∥ (ā·b̄), i.e. y = 0 when a = b. Pull-up: (P(ā) ∥ P(b̄)) in series with (P(a) ∥ P(b)), i.e. y = 1 only when a ≠ b.
- **Plots:** report figures are screenshots of the interactive NGSPICE plot window (white background via `color0 = white`). NGSPICE lowercases the title; accepted.

- **P/G block (Step 1):** per bit g̅ = NAND2(a,b), g = INV(g̅), p = XOR2(a,b). The NAND gives g̅ for free (the output NANDs of the CLA need g̅), and one inverter gives g for the first-level NANDs. Testbench loads every output with the exact gates it drives (`testbenches/pg_loads.sp`).
- **Fanout recount:** p1 and p2 both drive 7 gates (the first plan had p2 = 6). g3 drives nothing, so the CLA has no g3 port.
- **CLA block (Step 2):** two-level NAND-NAND (= AND-OR), so c0 reaches every carry through exactly 2 gates. The output NAND pin order was changed so the **c0 term enters the input nearest the output**. On the Q9 vector, c0 → c4 rise went from 307 ps to 169 ps.
- **Test vector 3 corrected:** "only g2 = 1" gives c3 = 1 but c4 = 0 (c4 = g3 + p3·c3 and p3 = 0). Using g2 = 1 with p3 = 1 makes c3 = c4 = 1 and exercises the g2 → c4 path.

## Step 1–2 observations (from results.md)
- **p is the slowest P/G output (304 ps).** An XOR in buffer mode (b = 0) has to wait for its internal inverter, and p1/p2 drive 7 gates. In the Q9 vector a and b don't change, so P/G isn't on that path, but it matters for a/b-change vectors and for Tmin.
- **The pin-order gain grows with stack height** (c1: 16 ps, c4: 138 ps). In the old order, the c0 term entered the bottom NMOS of the output stack. On a rising carry, that last NMOS turns off and the PMOS must charge the output **plus all the internal stack nodes** above it (up to 4 in a NAND5). With the c0 term on top, only the output node moves.
- **Why is the rising carry the slow one?** On the Q9 path the first-level NAND falls (fast, strong NMOS stack), then the output NAND rises through a single 20λ PMOS. Rising through one PMOS is the weak direction, so tpLH > tpHL for every carry.

## Step 3 observations (from results.md)
- **Sum block:** sᵢ = XOR2(pᵢ, cᵢ), four XORs, each driving the spec 20λ/10λ inverter. s0 uses c0 directly.
- **In the Q9 vector the sum XORs are in their fast mode.** All p = 1, so s = NOT c: the XOR acts as an inverter and uses c directly (≈ 50–65 ps). The slow buffer mode (p = 0, ≈ 150–160 ps) only happens when p = 0, i.e. vectors where a and b are equal.
- **Pin order matters less here than in the CLA.** Putting c on the input nearest the output saves ≈ 13 ps in the Q9 case and almost nothing in buffer mode. The XOR has only 2 transistors in series, versus up to 5 in the CLA's NAND5, so there are fewer internal nodes to charge.
- **Bigger glitch than the Step 0 XOR:** with p and c falling together, s spikes to ≈ 1.3 V. The load here is one small inverter instead of 4 XORs, so the output moves faster and the glitch is taller. It settles before any clock edge, but wastes switching energy (relevant to Q11 power).

## Step 4 observations (from results.md)
- **Sum block pin order changed** to XOR2(c, p) (your decision, 2026-11-13); all Sum tests re-run and pass.
- **The Q9 vector is not the true worst case of this design.** Q9 (c0 0→1, A=1111, B=0000) gives 248 ps because every p = 1: the sum XORs run in fast mode and P/G is idle. The true worst (731 ps) comes when **a or b changes**, so the slow P/G XOR is on the path, **and** the last switching sum bit has p = 0 (slow XOR mode).
- **Delay budget of the worst path (≈ 731 ps):** a1 → p1 ≈ 300 ps (XOR buffer mode, 7 loads) + CLA ≈ 170–250 ps (two NAND levels) + s3 XOR buffer mode ≈ 150 ps. Each piece is one of the slowest pieces found in Steps 1–3.
- **What this means for later:** Q9/Q10 use the spec's Q9 number (248 ps schematic). Q6 asks for the worst case and maximum clock speed, so Q6 uses 731 ps. The clock must allow the true worst, or some additions would be wrong at the capture edge.
- **Measurement method:** CROSS=LAST (last crossing of VDD/2) instead of the first crossing, because outputs can glitch through VDD/2 before settling.

## Likely viva questions (Step 4)
- **Why isn't the Q9 vector the worst case of your adder?** All p = 1, so the P/G block doesn't switch, and every sum XOR is in its fast (inverting) mode. The worst case needs a/b to change (adding the slow p XOR) and p = 0 at the last sum bit (slow XOR mode).
- **How did you find the worst case?** By path analysis: slowest P/G output (p, XOR buffer mode, heaviest fanout p1/p2) + longest carry chain + slow sum XOR mode. I simulated 14 vectors in both directions and took the slowest output.
- **How do you make sure a glitch isn't measured as the delay?** The target is the last crossing of VDD/2 (CROSS=LAST); a glitch crosses earlier and then comes back.

## Step 5: TSPC DFF
- **How it works (positive edge):**
  - **clk low:** stage 1 is transparent (a = D̅), stage 2 precharges b = 1, and stage 3 holds qb.
  - **clk rises:** stage 1 can now only pull a down, so a is frozen. Stage 2 evaluates b = a̅ = D, once. Stage 3 drives qb = b̅ = D̅, and Q = INV(qb) = D.
  - **While clk is high**, a later change of D can't get through: a can only fall, and b can only fall once.
- **Sizing:** every path matches a unit inverter, so two transistors in series are each double width (stage 1: PMOS 40λ; stages 2–3: NMOS 20λ).
- **Numbers:** tclk-q = 151 ps (Q falling; 100 ps rising), tsetup = 64 ps, thold = 20 ps. All three limits come from capturing a **0**.
- **Why capturing 0 is the slow/limiting case:** to capture 0, stage 1 must pull a **up** through two series PMOS before the edge (setup), and node b must discharge then qb rise through one PMOS (slow clock-to-Q). The hold limit is also a 0: if D rises just after the edge, stage 1's NMOS pulls a down while stage 2 is still deciding, so b may not discharge.
- **Hold time can be negative:** for capturing 1, D may change up to 43 ps *before* the edge and Q is still right. For capturing 0 it is +20 ps, and the reported hold is the worse of the two.
- **qb is a dynamic node.** While clk is low it isn't driven, so its high level sags to 1.6 V. Right after an edge that captures 0 again, it dips to 0.87 V. The output inverter cleans both up, so Q is fine. **Relevant to Step 6 option (2):** driving the XORs from qb would inject this dip and sag into the P/G block.
- **Setup/hold method:** one DFF copy per D offset, so the whole sweep is one simulation. Criterion: correct value **and** clock-to-Q ≤ 1.1 × nominal. 5 ps sweep, then 1 ps refinement at the boundary.
- **Timing preview (schematic):**
  - Q6 formula: 1 / (731 + 64 + 20 ps) = 1 / 815 ps ≈ 1.23 GHz.
  - Full condition: Tclk ≥ tclk-q + tpd + tsetup = 151 + 731 + 64 = 946 ps → ≈ 1.06 GHz.
  - Step 6 measures Tmin directly by sweeping the clock.

## Likely viva questions (Step 5)
- **Why TSPC?** One clock phase (no clk̅, so no skew between two clocks), only 9 transistors + output inverter, and fast. The cost is that it's dynamic: internal nodes hold charge, so it needs sharp clock edges and a minimum clock frequency.
- **What limits your setup time?** Capturing a 0: node a has to be charged high through two series PMOS (D and clk) before the clock rises.
- **Why is hold time positive here, and could it be negative?** For capturing 0 it's +20 ps, because D rising just after the edge discharges node a while stage 2 is still evaluating. For capturing 1 it's −43 ps.
- **What's the difference between the fmax formula and the real timing condition?** The project formula 1/(tpd + tsetup + thold) leaves out clock-to-Q. In reality, the data launched at one edge must arrive tsetup before the next edge: T ≥ tclk-q + tpd + tsetup. Hold is a separate check on the shortest path (tclk-q + tpd,min ≥ thold), not part of the period.

## Step 6: top level and sizing
- **Top level** = input register (9 TSPC DFFs) → adder → output register (5 DFFs), one clock. The result of the inputs captured at edge k is captured into the output DFFs at edge k+1. The testbench checks it just before edge k+2.
- **Tmin by sweeping the clock period** (all 59 vectors correct at every period ≥ Tmin). Baseline 955 ps. The first vector to fail is always the a0/p0 worst path, so the Step 4 worst-case analysis holds in the real registered circuit.
- **Formula vs reality:** 1/(tpd + tsetup + thold) = 1.23 GHz, but measured 1.05 GHz. The real condition is T ≥ tclk-q + tpd + tsetup (151 + 731 + 64 = 946 ps); hold isn't part of the period.
- **Sizing lessons:**
  - Upsizing only the slowest path's driver moves the bottleneck to the next path (p1/p2 → p0). That's why 2× wasn't better than 1.5×.
  - A bigger gate is also a bigger load for whatever drives it. Change (3) helped the slow sum-XOR mode but slowed every carry, so Q9 got worse.
  - Look at all paths and both metrics (Q9 and worst case) before keeping a change.
- **Hold:** shortest path = c0 DFF → s0 XOR, 258 ps ≫ thold (20 ps). Safe.
- **Power at Tmin ≈ 2.4–2.6 mW;** energy per cycle 2.3–2.45 pJ. The clock source adds ≈ 0.16 mW that isn't in I(Vdd).

## Likely viva questions (Step 6)
- **Why is your measured fmax lower than the formula's?** The formula omits clock-to-Q. Launch at edge k: data leaves the input DFF at tclk-q, crosses the adder (tpd), and must arrive tsetup before edge k+1.
- **What's the shortest path and why does it matter?** c0 DFF → s0 XOR (258 ps). If it were shorter than thold, the output DFF would capture the *new* data at the same edge (hold violation). That can't be fixed by slowing the clock.
- **Why didn't bigger always mean faster?** Larger gates load their drivers more; the worst path then shifts to another path that wasn't sized.

## Optimisation, Change B: OR-propagate
- **What changed:** each P/G slice now makes **t = a + b = INV(NOR2(a, b))** for the carry block and keeps **p = a ⊕ b** for the sum block only. The CLA is unchanged except that every p became t.
- **Why it's faster:** the old p (an XOR in buffer mode, ≈ 300 ps) drove up to 7 gates and started every worst path. Now t (NOR2 + inverter, ≈ 160 ps) drives the carries, and the XOR drives just one sum XOR (≈ 170 ps). Worst case 716 → 594 ps, Tmin 955 → 850 ps.
- **New bottleneck:** b-side vectors (b0, b1) through t and then s3 in the slow XOR mode. The b inputs sit on the farther pins of the NAND2/NOR2/XOR2. The flip-flop's clock-to-Q also grew to 172 ps, because Q now drives a NAND2 + NOR2 + XOR2.
- **Recount:** t0 = 4, t1 = 6, t2 = 6, t3 = 4 carry inputs; each p drives 1 sum XOR.

## Likely viva questions (Change B)
- **Why can you use t = a + b instead of p = a ⊕ b in the carry equations?** cᵢ₊₁ = gᵢ + pᵢcᵢ. t and p differ only when a = b = 1. Then gᵢ = 1, so cᵢ₊₁ = 1 whichever propagate is used (absorption: g + t·c = g + p·c, because t = p + g and g + g·c = g). So the carries are identical, but you still need the XOR p for the sum: sᵢ = pᵢ ⊕ cᵢ (with t, 1 + 1 would give s = 0 ⊕ c, which is wrong).
- **Why is OR faster than XOR here?** An OR is NOR + INV: two simple stages, and the inverter can be sized up to drive 6 loads. A static XOR needs its internal inverters and 2-high stacks in both networks, and in buffer mode it waits for an internal inverter.
- **What did it cost?** One NOR2 + one inverter per bit (6 transistors), more load on the input flip-flops (clock-to-Q 151 → 172 ps), and +14 % power at the higher clock rate (energy per cycle almost unchanged, 2.16 → 2.20 pJ).

## Optimisation, A1 + A2: flip-flop sizing
- **A1 (output inverter 2×):** Q drives NAND2 + NOR2 + XOR2 (≈ 3× a unit inverter input), so a unit output inverter was undersized. Clock-to-Q 172 → 163 ps, Tmin 845 → 820 ps. Tmin gained more than clock-to-Q (25 vs 10 ps) because sharper Q edges also speed up the first adder gates.
- **A2 (stage-2 NMOS and stage-3 PMOS 2×):** speeds up the capture-0 path (b discharges, qb rises). Clock-to-Q 163 → 132 ps, but setup 64 → 73 ps: b now discharges so fast that node a must be settled earlier. Net clock-to-Q + setup −22 ps, Tmin 820 → 795 ps.
- **Cost of A2:** +15 % energy per cycle (2.31 → 2.65 pJ). The wider stage-2/3 devices are clocked, so they switch every cycle whether or not data changes.
- **Hold got smaller but is still huge:** thold 14 ps, shortest path 218 ps.
- **The formula fmax can't see clock-to-Q:** A1 and A2 have the same formula fmax (1.485 GHz) but different measured Tmin (820 vs 795 ps).

## Likely viva questions (A1/A2)
- **Why did a bigger output inverter help more than its own delay gain?** The adder's first gates switch faster when their input edge is sharper, so the saving propagates into the next stages.
- **Why did A2 increase setup time?** Setup is set by the race between node a charging (stage 1) and node b discharging (stage 2) after the edge. Making stage 2 stronger means b reacts sooner, so a must be valid earlier.
- **Why does flip-flop sizing cost power even when data doesn't change?** In TSPC the clock drives stage-2 and stage-3 transistors directly, and node b is precharged high on every clock-low phase and discharged at every edge that captures a 0 (a = 1 turns the stage-2 NMOS on). So even a constant 0 input charges and discharges b every cycle. Bigger clocked devices = more switched capacitance per cycle.

## Iteration D: pin order by arrival time (kept, then sizes frozen)
- **The rule behind every pin-order decision:** a stacked gate's input nearest the output is its fastest input, because when it switches the nodes below it are already settled. So the **latest-arriving** signal should go on that pin, and the earliest one on the pin nearest GND.
- **What "latest" means depends on the circuit, not just the logic.** On the Q9 vector (c0 steps, everything else static) c0 is the late signal, which is why Step 2 put c0 first. In the registered adder every input comes out of a flip-flop at the same moment (clock-to-Q). From there, **c0 goes straight into the CLA, but each t first passes through a NOR2 and an inverter (≈ 164 ps)**. So at the first-level NANDs, c0 is the *earliest* signal and the t's are late.
- **Change D:** in every first-level NAND containing c0, the t inputs take the fast pins (t0 first, because the worst path ran through t0) and c0 takes the slowest pin.
- **Result:** Tmin 795 → 775 ps (kept). The combinational worst case improved only 11 ps, while Tmin improved 20 ps, because only the registered circuit has c0 arriving early. **Q9 got worse, 248 → 299 ps**, because Q9 is the one case where c0 is the late signal. This lowers the handout-formula number in Q9/Q10.
- **The trade-off to explain in the viva:** we optimised for the real clocked worst case (Tmin, Q6) at the cost of the spec's single Q9 vector. Both numbers are reported.
- **After D** the worst vector is b2 (t2 on the third pin), 575.5 ps, with g0-a paths close behind (570 ps). The paths are now well balanced, which is a sign there's little left to gain from pin order.

## Likely viva questions (iteration D)
- **Why did you put c0 on the slowest pin when the spec's critical path starts at c0?** Because in the registered circuit c0 isn't late: it leaves its flip-flop at the same time as a and b, while t needs two more gates. Pin order should follow arrival time. It cost 51 ps on the Q9 vector but improved the real clock period by 20 ps.
- **How do you know which input arrives last?** From the measured stage delays (`testbenches/tb_worst_breakdown.sp`): b0 → t0 took 164 ps, while c0 is available directly at clock-to-Q.

## Next bottleneck (after A2, not changed yet; superseded by iteration D)
Worst path (585 ps): b0 → t0 164 ps → first-level NAND4 **180 ps (t0 on its slowest, last pin)** → c3 77 ps → s3 sum XOR in slow mode 165 ps. Candidates, each a trade-off:
- Pin order of the first-level NANDs: the a/b-path worst case wants t0 on a fast pin, while Q9 wants c0 on the first pin.
- Sum XOR slow mode (kc): re-measure, since the carry loads changed.
- b on the NOR2's nearer pin (a and b swap places; helps b, slows a).

## Part III: Verilog (2026-11-14)
- **Structural, not behavioural:** `verilog/cla4.v` uses the same gates and pin order as the transistor circuit (NAND/NOR/NOT/XOR primitives), so a Verilog pass also checks the *logic* of the frozen design, including OR-propagate (t = a + b in the carries, p = a ⊕ b in the sums).
- **The flip-flop is behavioural** (`always @(posedge clk) q <= d`): Verilog can't model the TSPC's dynamic nodes; timing (clock-to-Q, setup, hold) comes from SPICE.
- **Testbench lessons (two bugs found and fixed in my own testbench, not the design):** two `initial` blocks shared one loop variable (they run concurrently), and the registered check compared against the vector two cycles back instead of one. Correct timing: a vector captured at edge k appears at the outputs after edge k+1 (Fig. 1(iii)).
- **FPGA synthesis is pending lab access:** Vivado/Quartus don't run on the M4 Mac; synthesis, implementation and oscilloscope measurements will be done on a lab or borrowed PC with the shared board (11 students per board). The Verilog is synthesisable (structural gates + `posedge` flip-flops); the top-level wrapper and pin constraints are still to be written once the board is known.

## Likely viva questions (Part III)
- **Why a structural model?** It matches the circuit, so the simulation checks the same equations and gate structure that were laid out, not just "a + b".
- **How do you know the test is complete?** The 4-bit adder is tested exhaustively (all 512 input combinations, combinational and registered). The 8-bit adder has 2¹⁷ combinations per mode, so it's tested with corner cases plus 1000 random vectors in both modes, and against the baseline.

## Decisions made while away (2026-11-13 evening)
1. **Part II common clock period = 1335 ps** (Tmin of registered simd8 mode 0, the slower; base8 Tmin = 1200 ps), as instructed. All three registered circuits capture correctly at 1335 ps. Power is still measured on the combinational adders with ideal inputs (same method as before, only T changed), so the comparison isolates the adders, not the flip-flops.
2. **Cell height 110λ → 158λ (14.2 µm).** The agreed 16λ channel had room for only one metal-2 track, but XOR2 needs 6 internal nets (a, b, a̅, b̅, y, PMOS middle node) and the DFF 4 (a, b, clk, qb). Rows, rails, finger limits (NMOS ≤ 30λ, PMOS ≤ 40λ) and folding are as agreed. The channel now holds an N poly-contact level, **6 metal-2 tracks** and a P poly-contact level. Routing rule: metal-1 only vertical (one strip per column), metal-2 only horizontal, so every cell is generated from a column list.
3. **Track pitch 9λ, not 8λ:** this tech's metal-2 spacing rule is 4λ (I had assumed 3λ; DRC caught it).
4. **Contact-to-gate spacing 5λ (16λ per contact+gate pair)** instead of the prototype's 3λ: needed so a 5λ via and a poly contact in neighbouring columns keep 3λ metal-1 spacing.
5. **Folded PMOS in NAND4/NAND5 use 2 × 10λ fingers per input** (total 20λ as in the schematic), so both rows share the same mirrored gate columns.
6. **Flip-flop and XOR2 use separate NMOS/PMOS gate orders where needed** (split poly in the channel), because their NMOS and PMOS networks aren't mirror images.
7. **Floorplan = one abutted row, routed over the cells** (metal3 vertical, metal4 + free metal2 bands horizontal). One row needs no row-to-row power routing or channels and could be routed by a simple left-edge algorithm; the cost is a long thin layout (506 µm × 14.2 µm for the registered 4-bit adder). Order is bit-sliced (input DFFs a/b + P/G per bit), then c0 DFF, then each carry group followed by its sum XOR, output DFF and load inverter, so most nets stay short (max 19 of 27 tracks used).
8. **Q9 post-layout is measured on the full registered layout**, from the c0 flip-flop's output (ic0, 50 %) to the last 50 % crossing of each adder output. The spec's Q9 definition applied with real input edges and real wiring. The combinational-block value (ideal c0 step, `cla4` layout alone) is also logged.
9. **Q11 power is reported at the measured post-layout Tmin** (the fastest clock at which every vector is captured correctly). The handout formula's fmax (from Q9) is far above Tmin; the circuit doesn't work there, so the power there is only logged for reference.
10. **Screenshots were blocked while the screen was locked** (window capture fails under the macOS login window). Once the screen was unlocked, all pending figures were captured (2026-11-13 evening, see report/figs/figures.md).
11. **Hard-coded hold reference in `top_run.py`:** for post-layout runs the margin is printed against the schematic thold (14 ps); the layout DFF's thold is 12 ps, so the real margin is 2 ps larger. Logged in results.md with the correct value.

## Post-layout Tmin breakdown (why Tmin ≈ 985 ps)
The extracted registered adder first fails at 980 ps (passes at 985 ps) on **vector 18**: A 0111 → 0110 (a0 falls), B = 0001, c0 = 0, so the sum goes 01000 → 00111 and **s3 must fall**. Measured on the extracted layout (`testbenches/tb_tmin_breakdown.sp`, 50 % → 50 %, from the launching clock edge):

| Segment | Gate / wire | Segment (ps) | Cumulative (ps) |
|---|---|---|---|
| Launch: clk → ia0 | a0 input DFF clock-to-Q (captures 0, Q falls; Q drives NAND2 + NOR2 + XOR2 of slice 0) | 153.3 | 153.3 |
| ia0 → g̅0 | NAND2 (P/G, bit 0) | 119.9 | 273.2 |
| g̅0 → g0 | INV driving g0's long wire (bit slice 0 → carry groups c2, c3, c4) | 170.2 | 443.4 |
| g0 → n3b | NAND3(t2, t1, g0) in carry group c3 | 179.0 | 622.4 |
| n3b → c3 | output NAND4 of c3 | 97.0 | 719.4 |
| c3 → ss3 | sum XOR s3 in its slow mode (p3 = 0, s3 = c3) | 199.5 | **918.9** |
| Capture: ss3 must arrive tsetup before the next edge | output DFF s3 (captures 0) | see below | |

**Adding it up:**
- With the characterised setup time (86 ps, which includes the "clock-to-Q ≤ 1.1 × nominal" criterion): 153.3 + 765.6 + 86 = **1004.9 ps**, i.e. ≈ 20 ps above the measured 985 ps. This is the conservative estimate (like the formula: it assumes the DFF must also stay fast).
- The clock sweep only checks that the **correct value** is captured and settled by the next edge. The layout DFF still captures a 0 correctly with D arriving down to ≈ 57 ps before the edge (`results/measurements/L_dff_char.txt`: at −60 ps Q is still correct, just with clock-to-Q 418 ps instead of 145 ps; at −57 ps still correct (clock-to-Q 658 ps); at −56 ps Q only reaches 0.25 V; at −55 ps it captures the wrong value). So the **effective setup in the sweep** is 985 − 918.9 = **66 ps** (980 − 918.9 = 61 ps fails, because the real ss3 edge is much slower than the 50 ps test edge in the characterisation).
- So: **Tmin ≈ tclk-q (153) + tpd,path (766) + t_setup,effective (≈ 66) ≈ 985 ps** ✓, and with the criterion setup (86 ps) the safe design value is ≈ 1005 ps.

**Where the time goes:** the combinational path (766 ps) is 78 % of the period. Its two biggest pieces are wire-related: g0 crossing from bit slice 0 to the carry groups (the INV → g0 stage takes 170 ps; for comparison, the FO4 inverter delay is 64–76 ps) and the slow sum-XOR mode (200 ps). This is the price of the one-row floorplan: g0 (and the t nets) travel ≈ 300 µm along the row.

**Viva question:** *Your measured Tmin is 985 ps, but clk-q + worst path + tsetup gives ≈ 1005 ps. Which is right?* Both, with different definitions: 1005 ps is the guaranteed-safe period with the DFF meeting its 10 % clock-to-Q criterion; 985 ps is where the circuit last captures every vector correctly, because the DFF still captures correctly (only slower) when D arrives 66 ps before the edge. The difference (≈ 20 ps) is the margin the setup criterion builds in.

## Part II (pre-layout): SIMD 8-bit adder
- **Why the gating cell costs ≈ 2 gate delays:** it sits in series on the CLA0 → CLA1 carry, and an AND in static CMOS is a NAND2 followed by an inverter: two stages, each ≈ 40–45 ps with its load, so ≈ 89 ps added on the spec vector.
- **Structure:** CLA0 (bits 3..0) → carry-gating cell → CLA1 (bits 7..4). Gating: cin1 = cout0 · SIMD_MODE̅ = INV(NAND2(cout0, INV(SIMD_MODE))). SIMD_MODE is a static control, so its inverter is off the timing path. cout0 is on the NAND2's fast pin.
- **Mode 0** = one 8-bit adder (cin1 = cout0). **Mode 1** = two independent 4-bit adders (cin1 = 0, so the upper nibble adds A[7:4] + B[7:4] + 0).
- **Results:** delay penalty +88.8 ps (+12.7 %) on the spec vector, power penalty +0.9 %, EDP penalty +28 %. Mode 1 uses 12 % less power than the baseline and has the 4-bit worst delay (575 ps).
- **Why the delay penalty is large and the power penalty small:** the gating cell adds two gate stages in series on the inter-CLA carry, which is on the critical path. But it's only three small gates, which switch only when cout0 changes, so it adds little switched capacitance.
- **Why EDP penalty ≈ 28 %:** EDP = P·tpd², so a 12.7 % delay increase counts twice: 1.127² × 1.009 ≈ 1.28.
- **Possible improvement (not done; would need your OK):** merge the gate into CLA1's first level, or drive CLA1's c0 inputs from a NOR(cout0̅, SIMD_MODE), so only one gate stage is added.

## Likely viva questions (Part II)
- **Why does SIMD mode 1 use less power than the baseline?** No carry ripples from the low nibble into the high one, so CLA1's carry logic switches less for the same inputs.
- **Why is the gating a NAND2 + INV and not just an AND?** In static CMOS an AND *is* a NAND + INV; the NAND gives the inversion for free and the INV restores polarity and drive.
- **How does the gating cell affect mode 1 timing?** It doesn't: cin1 is held at 0, so the upper half's carry starts from a constant and each half has the 4-bit worst delay.

## Step 0 observations (from results.md)
- **Rise is slower than fall for every NAND,** and the gap grows with inputs (NAND5: 185 vs 107 ps). Rising output needs one 20λ PMOS to charge the output plus the drain capacitance of all the other PMOS and the big NMOS.
- **The input nearest the output is fastest.** NAND5 rise: input a 185 ps vs input e 333 ps. When the bottom input switches, the output has to charge (or discharge) all the internal stack nodes too. When the top input switches, the nodes below it are already at the right voltage.
- **XOR2 has two speeds.** When b = 1 it acts as an inverter and uses `a` directly (148/123 ps). When b = 0 it acts as a buffer and must wait for the internal inverter ā (259/212 ps). So in the sum XOR, one polarity of the other input always costs an extra inverter delay.
- **XOR2 glitch (figure `Q3_gates_xor2_truth.png`, at 4 ns):** a and b both fall at the same moment (11 → 00), so y should stay 0, but it spikes to ≈ 0.5 V. The two inputs reach the core through different paths (direct vs through the input inverters), so for a short time the core briefly sees "a ≠ b" and starts pulling up. It's a hazard, not a logic error: y settles to 0 within ≈ 300 ps. It matters for power (glitches waste energy) and is why outputs are only read at the clock edge.
- **FO4 loads differ per gate,** so this table compares gates as "self-loaded", not under the same load. The real loads in the adder are mostly smaller (e.g. a sum XOR drives only the 20λ/10λ inverter).

## Likely viva questions
- **Why make the NMOS of a NAND wider?** Series transistors add resistance. Making each N times wider keeps the worst-case pull-down equal to the unit inverter.
- **Why is the input nearest the output faster?** The internal nodes below it are already charged or discharged, so only the output node has to move. The bottom input has to move every internal node as well.
- **Why put c0 on the input nearest the output?** c0 is the late-arriving signal on the critical path, so it should use the fastest input.
- **Why does XOR2 have different delays for b = 0 and b = 1?** With b = 0 the output follows a (buffer), which the core can only do using ā from the internal inverter. That adds one inverter delay.
- **Why is the CLA two-level NAND-NAND?** NAND-NAND equals AND-OR (De Morgan), so each carry's sum-of-products becomes two gate levels. Every carry is then 2 gates from c0, instead of a ripple chain of 2 gates per bit.
- **What did changing the output NAND pin order do, and why?** The c0 term arrives last on the Q9 path, so it goes on the input nearest the output. When it switches, the other stack nodes are already settled. c0 → c4 dropped from 307 to 169 ps (−45 %), with no extra transistors.
- **Why doesn't the CLA need g3?** c4 = g3 + p3·c3 is built as NAND5(…, g̅3), and g̅3 comes straight from the P/G NAND2. No later carry uses g3.
- **What is FO4 delay?** The delay of a gate driving four copies of itself. It's a technology-independent measure of gate speed (≈ 64 to 76 ps for our 180 nm inverter).

## Final-report decisions (1 Dec)
1. **Checklist** (`report/checklist.md`) done against the handout before writing. Gaps: no Q1 block diagram, no Q2 transistor schematics, no Q7 floorplan sketch, no stand-alone P/G/CLA/Sum block layouts (only inside cla4/top4), no behavioural-model waveform, Q6/Part III screenshots not annotated, FPGA pending.
2. **Plot titles:** all 33 NGSPICE screenshots checked; every one carries `sahej_goel-2025112004-<Q>-<part>` in the window title. Nothing to re-capture.
3. **Report toolchain:** no pandoc, LaTeX, LibreOffice or python-docx on this Mac. Chosen: HTML generated by a Python script, printed to PDF with headless Google Chrome (`--print-to-pdf`). Handles tables, embedded PNGs and SVG diagrams offline.
4. **Q5 standalone blocks (time-boxed 1.5 h, done in ≈ 15 min):** `pgslice`, `carry`, `sumblk` generated with `gen_top.py` from the existing cells; DRC 0, function PASS, layout 7–17 % slower than schematic (more than leaf cells because blocks add routing). `top4`/`cla4` untouched (checksums identical). Results in results.md "Q5: standalone block layouts".
5. **Frozen P/G delay table** now in results.md (schematic column of the Q5 block table).
6. **Diagrams:** Q1/Q2/Part II gating-cell figures to be reused from the mid-eval deck `report/mideval_v32.pptx` (your instruction); only the Q7 floorplan sketch is newly drawn.
7. **Appendix:** full schematic top netlist (`circuits/top.sp` and the subcircuits it includes) + excerpt of `extracted_netlists/blocks/top4.spice` with a pointer to the full file.
8. **Deck diagrams:** `report/mideval_v32.pptx` was not in report/ during the draft build (checked 12:21–12:33). Fallback for the draft: block diagram (slide 2), TSPC (slide 8), carry NAND–NAND table (slide 3, in place of the c3 diagram) and gating cell (slide 26) extracted from `mideval_v2.pptx` with `tools/extract_deck.py` (Keynote → PDF → 3× crop). P/G-slice and NAND2/NOR2/XOR2 schematics exist only in v32: placeholders in the draft. Rerun `extract_deck.py report/mideval_v32.pptx name=slide:box ...` then `make_report.py` once v32 is in place.
9. **Report build:** `tools/make_report.py` → `report/report.html` → headless Chrome → `report/SahejGoel_2025112004.pdf` (draft 1: 48 pages, 70 figures, 30 tables). Numbered red markers are drawn over unchanged screenshots as annotations (Q6, Q9, Part III).
10. **Q9 tpd,max = 424.9 ps** (your decision, 1 Dec): c0 1 → 0, S3 rising, because the handout says the longest transition defines tpd,max. 355.1 ps (c0 0 → 1, S3 falling) is kept as the other direction. Q10 formula → 1/(424.9 + 86 + 12) = 1.912 GHz; Q11 PDP → 3.272 mW × 424.9 ps = 1.390 pJ. Measured Tmin 985 ps / 1.015 GHz unchanged. Checked: the extracted adder fails at 523 ps (Pavg there 6.003 mW).
11. **g0-a slow vector, exact:** 570.1 ps (A 0111 → 0110, B = 0001, c0 = 0, s3 tpHL; `results/measurements/d_C0L.txt`).
12. **v32 deck:** still not on disk at the second build (searched Desktop, Downloads, Documents, Spotlight); P/G-slice and gate schematics remain placeholders.
13. **FPGA (Task 2), board unknown:** board-independent tops in `fpga/` (top_cla4, top_simd8, top_scope + common.v), adder clock as a clock ENABLE on the board clock (no derived clocks). SIMD top uses buttons as toggles for cin0 / mode / run-step because most boards have only 16 switches. All simulated (results.md Part III-2). Testbench bug found and fixed on the way: a Verilog task's `inout` argument is copied back only when the task ends, so `press(inout b)` never pulsed the button; one task per button now, and the testbench asserts the toggles took effect. Run sheet `fpga/LAB_RUNSHEET.md` covers Vivado and Quartus; pin columns blank until the board is known.
14. **Diagrams (1 Dec, final):** the six student-drawn diagrams in `report/figs/` replace the deck crops: block.png (Q1), tspc_tx.png, pg_slice.png, c3_nandnand.png, gates_tx.png (Q2), gating_cell.png (Part II-2). Checked against the frozen design (widths, topology, logic). c3_nandnand.png does not show pin order (NAND4 inputs drawn t2, t1, t0, c0), so its caption makes no pin-order claim; the text gives it. The old deck_*.png crops from mideval_v2 are no longer used. PDF: 51 pages, no MISSING boxes.
15. **Fixed diagrams (1 Dec, 13:11):** gating_cell.png no longer has crossing wires; c3_nandnand.png's c0-route NAND4 is now t0, t1, t2, c0 (= netlist). Its output NAND4 is still drawn in reverse pin order (g̅2 on top, c0 term at the bottom), so the caption says the first-level NANDs are in pin order and the output NAND is drawn in reverse. block.png went missing briefly during the copy and was restored. PDF: 51 pages, 0 MISSING boxes.
16. **FPGA board = Real Digital Boolean Board (xc7s50csga324-1, 100 MHz), 1 Dec.** Master XDC downloaded from realdigital.org (Boolean page, `.txt` link) into `fpga/boolean_master.xdc`; XDCs generated from it verbatim. Polarities and 7-segment order read from the board schematic PDF (same page): switches/buttons/LEDs active-high; 7-seg common-anode with PNP anode drivers → anodes and segments active-low; SEG[0..7] = CA..DP; AN3 = leftmost digit. Interpretations of the spec: simd8 uses the same clocking as cla4 (BTN0 step / SW14 100 MHz / BTN1 reset); LED8 = cout1, LED9 = cout0; BIST (top_bist.v, module `bist`) runs inside both tops, SW13 shows it, exhaustive per round. `write_schematic` needs the GUI, so build.tcl tries it and falls back to `schematic.tcl` in GUI mode (untested here: no Vivado on the Mac). Old generic tops and tb_fpga.v replaced; tb_scope.v keeps the scope-top test. Unverified until the lab: which display is physically left, and that build.tcl/program.tcl run cleanly in the lab's Vivado version.
17. **Pre-lab additions (1 Dec):** DONT_TOUCH on the tops' `core` instances and on all four BIST model instances (u_s4, u_h4, u_s8, u_h8); the tops have no `cla4_reg` (their registers are in the tops). SW12 = fault injection (sum bit 0 flipped at the BIST comparator; LED12 echoes it in the BIST view; FAIL sticky until BTN1). build.tcl also writes util_hier.txt. LAB_RUNSHEET.md: GUI fallback (section 1.4) and cable-driver troubleshooting.
18. **Simplified top_cla4 (1 Dec, your code, installed verbatim):** no BIST, 3 sources (cla4.v, common.v, top_cla4.v). build.tcl (fpga/, vivado_handoff/, vivado_cla4/) now uses per-top source lists; fpga/build.tcl also got the [list] XDC fix. vivado_cla4/src no longer contains simd8.v / top_bist.v. XDC: pins unchanged, BIST comments removed. Docs: cla4 self-test removed, simd8 self-test kept and made self-contained. Report Part III-2 rewritten: verification = tb_cla4 (512) + board-top simulation; explicitly no board results yet. Open point: the new file has no `timescale line → 1 Icarus -Wall warning (harmless for Vivado); adding `timescale 1ns/1ps as line 1 removes it — not done, since the code was to be used exactly as written.
19. **`timescale added to top_cla4.v (1 Dec, your OK):** lint now 0 warnings; docs and report updated to say -Wall clean.
20. **Simplified top_simd8 (1 Dec, your code, verbatim):** no BIST anywhere now. top_simd8 = cla4.v, simd8.v, common.v, top_simd8.v + boolean_simd8.xdc. top_bist.v and the BIST testbench version moved to fpga/unused/ (with a README); deleted from vivado_handoff/src/. There was no separate BIST-only testbench: the BIST checks were sections of tb_boolean.v, saved as unused/tb_boolean_with_bist.v (needs the old tops). XDC pins unchanged; BIST comments removed; LED15 = mode. Docs and report: no BIST, SW12, SW13 or DONT_TOUCH left; GUI fallback says to use a separate Vivado project per top.
21. **FPGA lab done (2 Dec): final tops = your `_s` versions with scope mode SW13** (c0/cin toggles every 50 clocks = 1 MHz, all registers enabled every 100 MHz clock; CLA J7 now = c0 before the register, not the raw switch). Installed as fpga/top_*.v and vivado_handoff/src/top_*.v; the lab's renamed copies in vivado_handoff (`top_*_s.v`, `boolean_*_s.xdc`, old pre-scope code) moved to backups/vivado_handoff_lab_copies_2026-12-02/ because build.tcl expects the standard names. Lab files sorted into results/fpga/ (scope/, final_src/, notes.txt, QUESTIONS.md). Only 5 scope photos arrived: no board photos, no Vivado reports → report placeholders. Viva points: (a) every scope ΔX = 10.000 ns = one clock: launch → capture, the registered single-cycle timing of Fig. 1; (b) it is NOT the adder delay (FPGA = LUTs + routing; the adder's delay shows only as slack in the timing report); (c) S2 = the SIMD key test: cout1 flat in mode 1 while cout0 (S3) still toggles; (d) S1 has the probes the other way round (CH2 leads).
22. **Final report = IEEE conference paper (2 Dec):** `report/tex/main.tex` (IEEEtran, built with tectonic: `cd report/tex && tectonic main.tex`), copied to `report/SahejGoel_2025112004.pdf`. Every question section uses Asked / Did / Result / Why. The old HTML generator (`tools/make_report.py`) and the 60-page PDF (`report/backup_60pages.pdf`) are kept as backups only. Final Vivado numbers: cla4 WNS 5.493 / WHS 0.159 ns, 50 LUT / 141 FF; simd8 WNS 4.827 / WHS 0.158 ns, 71 LUT / 227 FF, 0.12 W. C2 dropped (only one launch/capture capture, called C1).
