# Literature: papers that support the design decisions

Sahej Goel, 2025112004. Written 2026-11-14 for the mid-eval. Every "key idea" below was checked against the paper text in `Reference Papers/`. The quotes are the paper's own words. Where a paper does **not** fully support a decision, or points the other way, that is stated too.

---

## 1. Zimmermann & Fichtner (1997): static CMOS instead of pass-transistor or dynamic logic

**Citation.** R. Zimmermann and W. Fichtner, "Low-Power Logic Styles: CMOS Versus Pass-Transistor Logic," *IEEE J. Solid-State Circuits*, vol. 32, no. 7, pp. 1079–1090, July 1997.

**Key idea.** Complementary static CMOS beats pass-transistor logic (CPL) "in all respects with only few exceptions": speed, area, power, PDP, and robustness to transistor sizing.

**Decision it supports.** The logic style: static complementary CMOS everywhere, with no pass-transistor gates (README, design decisions).
- On dynamic logic, the paper says dynamic gates are fast, but they have "large clock loads", high transition activity from precharging, and "robustness is considerably degraded".
- The paper's own 32-bit adder: CMOS has "a power-delay product of less than half that of the CPL version".
- Limitation: the paper is about **low-power** design. It excluded dynamic logic for power reasons, not speed. It does not say dynamic logic is slower.

## 2. Yuan & Svensson (1989): the TSPC flip-flop

**Citation.** J. Yuan and C. Svensson, "High-Speed CMOS Circuit Technique," *IEEE J. Solid-State Circuits*, vol. 24, no. 1, pp. 62–70, Feb. 1989.

**Key idea.** A true single-phase clock "is never inverted. Therefore, no clock skew exists except for clock delay problems." This means latches need only one clock wire.

**Decision it supports.** The DFF is exactly the paper's Fig. 13(a): a 9-transistor positive-edge D flip-flop.
- The paper describes it as "a P-C²MOS stage, an N-precharge stage and an N-C²MOS stage, and the input data will be latched by the positive transition of the clock signal."
- Our output inverter is also from the paper: "If we want a noninverting output an extra inverter can be placed at the output, which gives the circuit driving ability."
- The paper notes that TSPC works with both static and dynamic logic between the latches. Here it is used only as a register around static logic.
- The paper uses a 3 µm process at 5 V, so its MHz numbers don't transfer to our design. Our 180 nm numbers come from our own measurements (clk-q 131.6 ps schematic, 144.8 ps layout).

## 3. Nagendra, Irwin & Owens (1996): pin ordering, and how to measure the worst case

**Citation.** C. Nagendra, M. J. Irwin and R. M. Owens, "Area-Time-Power Tradeoffs in Parallel Adders," *IEEE Trans. Circuits Syst. II*, vol. 43, no. 10, pp. 689–702, Oct. 1996.

**Key idea.** Their tool "reorders transistors such that series transistors are arranged in the order of their input arrival times so that the latest-arriving input is assigned to the transistor closest to the output node."

**Decisions it supports.**
- **Pin ordering:**
  - In the output carry NANDs, the c0 term goes first, nearest the output. In isolation this cut c0 → c4 from 307 to 169 ps.
  - In the first-level NANDs, c0 goes on the last pin, because in the registered circuit t arrives after c0. This cut measured Tmin from 795 to 775 ps.
  - In the sum gates, s = XOR2(c, p) puts the carry first.
  - Our measurements showed the latest-arriving input differs between the isolated Q9 vector and the registered circuit. That is why the c0 rule is different in the two NAND levels.
- **Static CMOS for adders:** the paper uses "a uniform static CMOS layout strategy" for every adder it compares.
- **Worst-case delay method:** it measures worst-case delay with inputs "which cause the carry to ripple from the least significant bit position to the most significant bit position", the same idea as the Q9 vector.
- Our caution: in our circuit, that vector is **not** the slowest one overall. The g0 path is slower: 693.4 ps post-layout, against 331.5 ps for the Q9 vector, both measured on the combinational layout. So both are reported.

## 4. Ko, Balsara & Lee (1995): size only the critical path; rejection of pass-transistor logic

**Citation.** U. Ko, P. T. Balsara and W. Lee, "Low-Power Design Techniques for High-Performance CMOS Adders," *IEEE Trans. VLSI Syst.*, vol. 3, no. 2, pp. 327–333, June 1995.

**Key idea.** The paper compares one 32-bit CLA built in five circuit styles. It finds the speed-critical paths to be the nets "from carry-in to carries", and uses high-performance gates only on those paths and low-power gates elsewhere.

**Decisions it supports.**
- **Optimisation method:** upsize only the slowest gates on the critical path, then re-measure (README, optimisation history: iterations B → A1 → A2 → D).
- **Rejecting pass-transistor logic:** in CPL, "the partial swing at the intermediate nodes results in more than 50% of the power being wasted."
- **Being honest:**
  - In this paper, **single-rail domino gave the best performance**, and DPL was the most energy-efficient.
  - So this paper does not show that static CMOS is faster.
  - Our reasons for rejecting domino are different, and are our own analysis:
    - With edge-to-edge single-cycle timing, the precharge phase uses up part of the cycle.
    - The XOR sums would need dual-rail domino.
    - A simple, robust design was the project's priority.

## 5. Li & Huang: SIMD / reconfigurable CLA (Part II), and the OR-propagate signal

**Citation.** J.-F. Li and Y.-J. Huang, "A Design Methodology for Carry-Lookahead Adders with Reconfigurability," Advanced Reliable Systems Lab., National Central University, Taiwan. The venue and year are not printed on our PDF copy; it was supported by NSC grant 93-2215-E-008-017. Look up the full reference before the final report.

**Key idea.** A large CLA can be split into independent smaller adders with a control signal α.
- When α = 0, the block propagate is forced to 0 and the upper block gets its own carry-in.
- This adds a small penalty: 2.7% delay and 4.7% area in their 64-bit design.

**Decisions it supports.**
- **The Part II gating cell:** cin1 = cout0 · NOT(SIMD_MODE). As in the paper, a control signal ANDs off the carry between blocks, so mode 1 gives two independent 4-bit adders.
- **The OR-propagate in the carry block:**
  - The paper defines the propagate signal as Pᵢ = aᵢ + bᵢ (OR), not XOR.
  - It uses Pᵢ·Gᵢ = Gᵢ, the same absorption that makes our t = a + b correct in the carries (g + t·c = g + p·c).
- **Why our penalty is larger:**
  - Ours is +15.3% post-layout (+12.7% pre-layout), against their 2.7%.
  - They gate block-level P/G signals inside a multi-level 64-bit tree. We put a whole gating cell (INV + NAND2 + INV) in series on the only carry path between two 4-bit blocks.
  - So the extra gate delay is a much larger fraction of a much shorter adder. This is our reasoning, not a claim from the paper.

## 6. Zlatanovici, Kao & Nikolić (2009): layout parasitics, wires and sizing in CLA adders

**Citation.** R. Zlatanovici, S. Kao and B. Nikolić, "Energy–Delay Optimization of 64-Bit Carry-Lookahead Adders With a 240 ps 90 nm CMOS Design Example," *IEEE J. Solid-State Circuits*, vol. 44, no. 2, pp. 569–583, Feb. 2009.

**Key idea.**
- A datapath adder should "have a small layout footprint in order to minimize interconnect delays".
- "The bitslice height and adder topology determine the length of the long carry wires", so wire load must be part of the sizing.

**Decisions it supports.**
- **Reading our layout results:**
  - Post-layout tpd rose 16.7%, from 304.4 to 355.1 ps.
  - The worst path in our single-row layout is the long g0 wire (fanout 3, crossing the carry group). This is the paper's point: floorplan and bitslice pitch set the wire lengths.
  - It is why "shorten the g0 wire / two-row floorplan" is listed as a next step.
- **Its domino guideline doesn't decide our case:**
  - It finds static CMOS uses less power than domino only "for delay requirements longer than 12.5 FO4". Its fastest 64-bit adder is domino.
  - Our 4-bit adder is much shorter, so the guideline doesn't decide our case either way.
  - We cite this paper for wires and sizing, **not** as proof that static CMOS is faster.

---

## Background (cited, not a design justification)

- C.-C. Wang, C.-J. Huang and K.-C. Tsai, "A 1.0-GHz 0.6-µm 8-bit Carry Lookahead Adder Using PLA-Styled All-N-Transistor Logic," *IEEE Trans. Circuits Syst. II*, vol. 47, no. 2, pp. 133–135, Feb. 2000.
  - It reaches 1.0 GHz using "two-phase clocking dynamic CMOS logic", but "the output of the addition … is completed in two cycles".
  - So it doesn't meet our spec, which needs single-cycle registered timing: result at the next edge.
- Brent & Kung (1982) and Han & Carlson (prefix trees) are background on regular CLA layouts. Prefix trees weren't used, because for 4 bits a two-level NAND-NAND gives every carry in 2 gate levels from c0.

## Quick map: decision → paper

| Decision | Paper(s) |
|---|---|
| Static complementary CMOS, no pass-transistor logic | Zimmermann & Fichtner 1997; Ko et al. 1995 |
| No domino (our own timing argument; the papers are mixed) | Zimmermann & Fichtner 1997 (clock load, robustness); Wang et al. 2000 (needs 2 phases, 2-cycle latency). Against: Ko et al. 1995, Zlatanovici et al. 2009 (domino fastest) |
| TSPC 9T DFF + output inverter | Yuan & Svensson 1989 (Fig. 13(a)) |
| Pin order: latest-arriving input nearest the output | Nagendra, Irwin & Owens 1996 |
| Upsize only critical-path gates | Ko et al. 1995 |
| OR-propagate t = a + b in the carries | Li & Huang (Pᵢ = aᵢ + bᵢ, Pᵢ·Gᵢ = Gᵢ) |
| SIMD carry-gating cell | Li & Huang |
| Wires / floorplan dominate the post-layout worst path | Zlatanovici et al. 2009 |
