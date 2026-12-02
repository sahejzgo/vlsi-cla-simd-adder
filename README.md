# VLSI Design Course Project: 4-bit CLA and SIMD 8-bit Adder

**Sahej Goel, Roll No. 2025112004**, VLSI Design, Monsoon 2026, IIIT Hyderabad.
Final report: [`report/SahejGoel_2025112004.pdf`](report/SahejGoel_2025112004.pdf) (IEEE conference format, 19 pages).

A registered 4-bit carry-lookahead adder and a SIMD-reconfigurable 8-bit adder in 180 nm static CMOS (VDD = 1.8 V):
transistor-level netlists (NGSPICE), scripted MAGIC layouts with extraction and post-layout simulation, Verilog models
with self-checking testbenches, and an FPGA implementation tested on a Real Digital Boolean Board with an oscilloscope.

## Specification (summary of the handout)

- **Part I:** 4-bit CLA. Inputs a[3:0], b[3:0], c0 are captured by D flip-flops on a rising clock edge; sum[3:0] and
  cout must be correct at the next rising edge (output DFFs). Each sum output drives an inverter Wp/Wn = 20λ/10λ.
  pᵢ = aᵢ ⊕ bᵢ, gᵢ = aᵢbᵢ, cᵢ₊₁ = gᵢ + pᵢcᵢ, sᵢ = pᵢ ⊕ cᵢ. Questions Q1–Q11: structure, sizing, block simulations, DFF
  setup/hold/clock-to-Q, layouts, full circuit and fmax, floorplan, post-layout comparison, post-layout critical path
  (A = 1111, B = 0000, c0 toggling), post-layout fmax = 1/(tpd,max + tsetup + thold), post-layout power and PDP.
- **Part II:** two 4-bit CLAs joined by a carry-gating cell: SIMD_MODE = 0 → one 8-bit adder, SIMD_MODE = 1 → two
  independent 4-bit adders. Compare with a direct 8-bit baseline: delay, power and EDP penalties.
- **Part III:** behavioural Verilog of both adders with self-checking testbenches; FPGA synthesis, implementation and
  board/oscilloscope tests.
- Technology: course 180 nm BSIM3v3 models (CMOSN/CMOSP), MAGIC tech `SCN6M_DEEP.09.tech27`, λ = 0.09 µm, L = 2λ.

## Key design decisions

- **Static complementary CMOS only** (INV, NAND2–NAND5, NOR2, XOR2) plus the TSPC flip-flop. Domino rejected (precharge
  uses part of the single-cycle window; XOR sums would need dual rail); pass-transistor logic rejected (no restoring
  output, slow under fanout).
- **OR-propagate:** the carries use tᵢ = aᵢ + bᵢ = INV(NOR2(aᵢ, bᵢ)) instead of pᵢ = aᵢ ⊕ bᵢ (they differ only when
  gᵢ = 1, which forces the carry anyway). The true XOR pᵢ drives only the sum XOR. The t inverter is 3×.
- **Two-level NAND–NAND carry block:** every carry is NAND(NAND terms), so c0 reaches any carry through two gates
  (10 first-level + 4 output NANDs). Pin order follows arrival time: the latest signal goes on the NMOS nearest the
  output (c0's term first in the output NANDs; c0 last in the first-level NANDs because in the clocked circuit it
  arrives first). Sum = XOR2(c, p) with the carry on the fast input.
- **TSPC D flip-flop** (Yuan & Svensson, JSSC 1989): 9 transistors + output inverter, one clock wire.
- **Sizing rule:** every gate's worst pull-up/pull-down equals the unit inverter (NMOS 10λ, PMOS 20λ): NMOS width =
  10λ × number in series, parallel PMOS 20λ, NOR2 series PMOS 40λ. Extra upsizing only where it measurably reduced the
  clock period (t inverter 3×, DFF output inverter 2×, DFF stage-2 NMOS and stage-3 PMOS 2×).
- **One-row floorplan:** 57 abutted standard cells of height 158λ (14.2 µm), four identical bit slices (pitch 660λ =
  59.4 µm), then the carry groups with their sum XORs and output DFFs; all routing over the cells. Cout is on the right
  edge so two copies form the 8-bit adder.
- **Gating cell:** cin1 = cout0 · NOT(SIMD_MODE) = INV(NAND2(cout0, INV(SIMD_MODE))).

## Optimisation history (schematic, measured minimum clock period Tmin)

- **955 → 845 ps** (B1, B2): OR-propagate t = INV(NOR2) to the carries instead of the slow XOR p; t inverter 3×.
- **845 → 820 ps** (A1): DFF output inverter 2×.
- **820 → 795 ps** (A2): DFF stage-2 NMOS and stage-3 PMOS 2× (clock-to-Q −31 ps; +15 % energy per cycle).
- **795 → 775 ps** (D): first-level carry NANDs with t on the fast pins and c0 last (arrival-time pin order).

Full table in `results/results.md` ("Optimisation").

## Key results

| Quantity | Value |
|---|---|
| DFF clock-to-Q / setup / hold (schematic → layout) | 131.6 / 73 / 14 ps → 144.8 / 86 / 12 ps |
| Schematic worst-case adder delay; measured Tmin | 575.5 ps; 775 ps (1.290 GHz) |
| **Q9 post-layout tpd,max** (S3, c0 1 → 0) | **424.9 ps** |
| **Q10 post-layout fmax** = 1/(424.9 + 86 + 12 ps) | **1.912 GHz** (measured Tmin 985 ps = 1.015 GHz) |
| **Q11 post-layout Pavg at 985 ps; PDP** | **3.272 mW; 1.390 pJ** |
| Part II delay / power / EDP penalty (post-layout) | +15.33 % / +1.32 % / +34.8 % |
| Verilog | cla4 512/512 PASS; simd8 1010 PASS per check, both modes |
| FPGA (Vivado 2023.2, 100 MHz) top_cla4 / top_simd8 | WNS 5.493 / 4.827 ns, WHS 0.159 / 0.158 ns, 50 / 71 LUT, 141 / 227 FF |
| Board and oscilloscope | all tested rows PASS; launch → capture 10.000 ns (one clock); cout1 flat in SIMD mode 1 |

All measured numbers, with dates and source files, are in [`results/results.md`](results/results.md); concepts,
decisions and likely viva questions in [`report/NOTES.md`](report/NOTES.md); paper notes in
[`report/literature.md`](report/literature.md).

## Folder guide

| Folder | Contents |
|---|---|
| [`circuits/`](circuits/) | Schematic SPICE netlists: gate library `gates.sp` (INV, NAND2–5, NOR2, XOR2), TSPC DFF `dff.sp`, P/G `pg.sp`, carry `cla.sp`, sum `sum.sp`, combinational adder `cla4.sp`, registered adder `top.sp`, **Part II** `simd.sp` (gating cell `simd_gate`, `simd8`, `base8`) |
| [`extracted_netlists/`](extracted_netlists/) | MAGIC-extracted netlists: `cells/L_*.spice` (leaf cells), `blocks/*.spice` (P/G slice, carry, sum blocks, `cla4`, full registered adder `top4`, Part II `simd8`, `base8`, `gate`) |
| [`layouts/`](layouts/) | MAGIC layouts `cells/L_*.mag` and `blocks/*.mag`, the generator scripts `gen_cells.py` / `gen_top.py` (and the MAGIC `.tcl` / `.ext` files they write), `shot.sh`, [`OPEN_IN_MAGIC.md`](layouts/OPEN_IN_MAGIC.md) |
| [`testbenches/`](testbenches/) | NGSPICE testbenches: pre-layout `tb_*.sp`, post-layout `ltb_*.sp`, `tb_q9_L.sp`, `tb_q9rev_L.sp`; runner scripts `top_run.py` (`TOPMODEL=top4` = extracted), `simd_run.py`, `test_cells.py`, `test_blocks.py`, `check_*.py`, `dff_char.py`, `cla4_delay.py`; `out/` = generated testbench variants and the extracted-adder wrappers `L_top4.sp`, `L_cla4.sp` |
| [`verilog/`](verilog/) | `cla4.v`, `simd8.v` (structural + behavioural), testbenches `tb_cla4.v`, `tb_simd8.v`, GTKWave save files |
| [`fpga/`](fpga/) | Board tops `top_cla4.v`, `top_simd8.v`, `common.v`, XDCs, Vivado scripts `build.tcl` / `program.tcl` / `schematic.tcl`, board testbench `tb_boolean.v`, [`LAB_RUNSHEET.md`](fpga/LAB_RUNSHEET.md) |
| [`models/`](models/) | Course 180 nm model file `TSMC_180nm.txt` and MAGIC tech file `SCN6M_DEEP.09.tech27` |
| [`results/`](results/) | [`results.md`](results/results.md) (every measured number), `measurements/` (NGSPICE measurement reports, `.txt` / `.tsv`), `fpga/` (board photos `board/`, oscilloscope captures `scope/` + `scope_notes.txt`, Vivado screenshots `reports/`) |
| [`report/`](report/) | [`SahejGoel_2025112004.pdf`](report/SahejGoel_2025112004.pdf), LaTeX source `tex/main.tex`, figures `figs/` (index `figs/figures.md`), `scripts/` (`gen_stick.py`: stick diagrams from the `.mag` files; `winid.py`: window-ID helper for the tool screenshots), `NOTES.md`, `literature.md` |

**Part II** is not a separate folder: its netlists are in `circuits/simd.sp`, its layouts in `layouts/blocks/`
(`simd8`, `base8`, `gate`) and its extracted netlists in `extracted_netlists/blocks/`. The **post-layout** testbenches
are in `testbenches/` and include the netlists from `extracted_netlists/`.

## How to run (every command from the repository root)

Tools: `ngspice`, `magic` (XQuartz), `iverilog`/`vvp`, `gtkwave`, `tectonic`; Vivado on a lab PC for the FPGA part.

```bash
# Pre-layout: inverter truth table + FO4 delay
(cd testbenches && ngspice -b tb_inv.sp && python3 check_truth.py inv out/inv_truth.txt 1e-9)

# Post-layout: Q9 critical path on the extracted registered adder
(cd testbenches && ngspice -b tb_q9_L.sp)

# Layout: regenerate cells / blocks (MAGIC batch mode, course tech); view a layout
(cd layouts && python3 gen_cells.py all && python3 gen_top.py top4)
(cd layouts/blocks && magic -T ../../models/SCN6M_DEEP.09.tech27 top4.mag)   # see layouts/OPEN_IN_MAGIC.md

# Part III Verilog
(cd verilog && iverilog -g2012 -o tb_cla4.vvp cla4.v tb_cla4.v && vvp tb_cla4.vvp)
(cd verilog && iverilog -g2012 -o tb_simd8.vvp cla4.v simd8.v tb_simd8.v && vvp tb_simd8.vvp)
(cd fpga && iverilog -g2012 -o tb_boolean.vvp ../verilog/cla4.v ../verilog/simd8.v common.v \
                     top_cla4.v top_simd8.v tb_boolean.v && vvp tb_boolean.vvp)

# FPGA build (Vivado, lab PC; Boolean Board xc7s50csga324-1)
(cd fpga && vivado -mode batch -source build.tcl -tclargs top_cla4)      # or top_simd8
(cd fpga && vivado -mode batch -source program.tcl -tclargs top_cla4)

# Report (if a leaf cell changed, first: python3 report/scripts/gen_stick.py)
(cd report/tex && tectonic main.tex && cp main.pdf ../SahejGoel_2025112004.pdf)
```

## Acknowledgement

AI tools (Claude Code) were used to assist with scripting, layout generation, simulation automation and report
preparation; all design decisions and results were verified by the author.
