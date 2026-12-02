# FPGA lab run sheet (Part III-2): Real Digital Boolean Board

Sahej Goel, 2025112004. Board: **Real Digital Boolean Board**, FPGA **xc7s50csga324-1** (Spartan-7), **100 MHz** clock. Tool: Vivado (any version that supports Spartan-7; tested scripts use only standard batch commands).

Pins come from the official Boolean master XDC (realdigital.org, saved as `fpga/boolean_master.xdc`). Polarities checked against the board schematic (Boolean V2I1, sheets 3, 4 and 12):
- switches, buttons and LEDs: active-high;
- 7-segment displays: active-low anodes (PNP drivers) and active-low segments; `D*_SEG[0..7]` = CA, CB, CC, CD, CE, CF, CG, DP; `D*_AN[3]` = leftmost digit.

## 0. Files

| File | What |
|---|---|
| `verilog/cla4.v`, `verilog/simd8.v` | cores, unchanged (structural `cla4`, `simd8`; behavioural `cla4_beh`, `simd8_beh`) |
| `fpga/common.v` | `debounce`, `sync`, `sevenseg` (and `clkgen`, `toggle`, unused by the two tops) |
| `fpga/top_cla4.v`, `fpga/top_simd8.v` | the two board tops |
| `fpga/boolean_cla4.xdc`, `fpga/boolean_simd8.xdc` | constraints (pin lines copied verbatim from the master XDC) |
| `fpga/build.tcl` | batch build: project, synthesis, implementation, bitstream, reports |
| `fpga/schematic.tcl` | schematic PDF in GUI mode (fallback, see 1.3) |
| `fpga/program.tcl` | program the board |
| `fpga/tb_boolean.v` | Icarus testbench (not for synthesis) |

Simulated on 2 Dec 2026 with the final board tops (scope mode SW13 added; Icarus 13.0, `-Wall`: no warnings): top_cla4 1343 PASS (reset, the 9 table rows below, servo launch/capture, all 512 inputs single-step incl. both displays, worst case + latency, reset, all 512 free-running, 300 clocks of SW13 scope mode on J4–J7 + edge timing), top_simd8 744 PASS (reset, the 6 table rows below in both modes plus corners and random vectors, entered with BTN2/BTN3/BTN0, incl. both displays; free-running; 300 clocks of SW13 scope mode in each SIMD mode + edge timing), 0 FAIL. Deliberately broken copies of the tops (old tops without scope mode; mode gating removed) fail the testbench.

## 1. Exact commands (lab PC, from a terminal with Vivado on the PATH)

On Windows use the "Vivado 20xx.x Tcl Shell" or a command prompt after `settings64.bat`; on Linux `source <Vivado>/settings64.sh`.

```
cd <unzipped bundle>/fpga

vivado -mode batch -source build.tcl -tclargs top_cla4
vivado -mode batch -source program.tcl -tclargs top_cla4
   (run the cla4 tests, section 2)

vivado -mode batch -source build.tcl -tclargs top_simd8
vivado -mode batch -source program.tcl -tclargs top_simd8
   (run the simd8 tests, section 3)
```

### 1.1 What build.tcl produces (in `fpga/out/<top>/`)
| File | Contents |
|---|---|
| `<top>.bit` | bitstream |
| `utilization.txt` | LUTs, FFs, I/O (report_utilization) |
| `util_hier.txt` | utilisation per instance (report_utilization -hierarchical): top_cla4 has rows for `adder` (the CLA), `db_rst`, `db_step`, `sync_sw`, `disp`; top_simd8 for `adder` (simd8: `cla0`, `gate`, `cla1`), `db_rst`, `db_step`, `db_lda`, `db_ldb`, `sync_sw`, `disp` |
| `timing_summary.txt` | WNS / TNS / WHS at 100 MHz (report_timing_summary); WNS and WHS must be ≥ 0 |
| `power.txt` | report_power (on-chip power estimate) |
| `drc.txt` | report_drc |
| `schematic.pdf` | RTL schematic (or `schematic_NOTE.txt`, see 1.3) |
| `proj/` | the Vivado project (open it in the GUI if needed) |

The console ends with `WNS (setup) = … ns, WHS (hold) = … ns at 100 MHz`: write both down.

### 1.2 If something fails
- `ERROR: synthesis failed` / `implementation failed`: open `out/<top>/proj/proj_<top>.runs/synth_1/runme.log` (or `impl_1/runme.log`) and read the first ERROR.
- Critical warning "port not found" for a pin: the XDC and the top must use the same port names (`clk`, `sw`, `btn`, `led`, `D0_AN`, `D0_SEG`, `D1_AN`, `D1_SEG`); they do as delivered.
- `program.tcl`: "no JTAG target": check the USB cable, the power switch, and that the board's driver is installed (Vivado's cable drivers).
- **Hardware Manager (script or GUI) doesn't see the board:** install the cable drivers from `<Vivado install>/data/xicom/cable_drivers/` (Windows: run `nt64\install_drivers_wrapper.bat` in that folder from an administrator command prompt; Linux: `cd <Vivado install>/data/xicom/cable_drivers/lin64/install_script/install_drivers && sudo ./install_drivers`), then unplug and replug the board.
- If `build.tcl` itself fails in the lab's Vivado version, use the GUI flow in section 1.4.

### 1.3 Schematic PDF
`write_schematic` exports an open schematic window, which needs the Vivado GUI. `build.tcl` tries it in batch mode; if it fails it writes `schematic_NOTE.txt` and continues. Then run:
```
vivado -mode gui -source schematic.tcl -tclargs top_cla4      (and top_simd8)
```
It opens the project, writes `out/<top>/schematic.pdf` and exits. (Manual alternative: open the project in the GUI → Open Elaborated Design → Schematic → File → Export → Export Schematic… → PDF.)

### 1.4 GUI fallback (if build.tcl fails in the lab's Vivado version)
Do this once per top, **in a separate Vivado project for each**: first `gui_top_cla4` for top_cla4, then a new project `gui_top_simd8` for top_simd8 (do not add the simd8 files to the cla4 project, or the other way round):
1. **File → Project → New… → Next.** Project name `gui_top_cla4` (or `gui_top_simd8`), location anywhere outside the bundle, *Create project subdirectory* ticked. **Next.**
2. **RTL Project**, *Do not specify sources at this time* unticked. **Next.**
3. **Add Sources → Add Files**, select (and leave *Copy sources into project* unticked):
   - for **top_cla4** (3 files): `verilog/cla4.v`, `fpga/common.v`, `fpga/top_cla4.v`
   - for **top_simd8** (4 files): `verilog/cla4.v`, `verilog/simd8.v`, `fpga/common.v`, `fpga/top_simd8.v`
   
   Add only the list for the top you are building. Do **not** add `tb_boolean.v`. **Next.**
4. **Add Constraints → Add Files:** `fpga/boolean_cla4.xdc` (for top_cla4) **or** `fpga/boolean_simd8.xdc` (for top_simd8). **Next.**
5. **Default Part → Parts:** type `xc7s50csga324-1` in the search box and select it (Spartan-7, package csga324, speed -1). **Next → Finish.**
6. **Set the top:** in *Sources*, right-click `top_cla4` (or `top_simd8`) → **Set as Top** (it must be in bold).
7. **Flow Navigator → Generate Bitstream** → Yes to run synthesis and implementation first. Wait for "Bitstream Generation successfully completed".
8. **Reports** (implemented design open: *Open Implemented Design*): Tcl Console, type
   ```
   report_utilization -file util.txt
   report_utilization -hierarchical -file util_hier.txt
   report_timing_summary -file timing_summary.txt
   report_power -file power.txt
   ```
   (files land in the project directory; the GUI report windows can also be exported with the save icon). Schematic: *Open Elaborated Design → Schematic → File → Export → Export Schematic… → PDF*.
9. **Flow Navigator → Open Hardware Manager → Open Target → Auto Connect.** The device `xc7s50_0` appears.
10. Right-click `xc7s50_0` → **Program Device…** → the bitstream field points to `<project>/<project>.runs/impl_1/<top>.bit` → **Program**.
11. If no target appears in step 9: install the cable drivers (troubleshooting, 1.2) and replug the board.

## 2. top_cla4: controls and tests

| Control | Function |
|---|---|
| SW3..SW0 | A |
| SW7..SW4 | B |
| SW8 | c0 |
| BTN0 | one adder-clock edge per press (debounced, 10 ms) |
| SW14 | 1 = free-running: the adder clock is the 100 MHz board clock (every cycle) |
| SW13 | 1 = scope mode: c0 toggles by itself every 50 clocks (1 MHz square wave, SW8 ignored); registers enabled every 100 MHz clock |
| BTN1 | reset (all registers 0) |

| Output | Meaning |
|---|---|
| LED3..LED0 | s (output register) |
| LED4 | c4 (output register) |
| LED14 | SW14 echo (free-running) |
| Display 1 (SSEG1) | A, B, blank, c0 (input register, hex) |
| Display 0 (SSEG0) | blank, blank, {c4, s} as 2 hex digits |

**Registered behaviour (Fig. 1):** in step mode, the first BTN0 press captures the switches into the input register (display 1 changes, LEDs do not); the second press puts the result on the LEDs. Each row below therefore needs **two presses**, except where the latency itself is being checked.

| # | A | B | c0 | Expected LED4..0 | Display 0 | Note | Seen ✓ |
|---|---|---|---|---|---|---|---|
| 1 | 0000 | 0000 | 0 | 0 0000 | `00` | zero | |
| 2 | 1111 | 0000 | 0 | 0 1111 | `0F` | Q9 vector, c0 = 0 | |
| 3 | 1111 | 0000 | 1 | 1 0000 | `10` | Q9 vector, c0 → 1 (carry through all 4 bits) | |
| 4 | 0111 | 0001 | 0 | 0 1000 | `08` | worst-case vector, before | |
| 5 | 0110 | 0001 | 0 | 0 0111 | `07` | worst case: A 0111 → 0110 (a0 falls). **Press once: LEDs must still show 0 1000; press again: 0 0111** | |
| 6 | 1111 | 1111 | 1 | 1 1111 | `1F` | maximum (31) | |
| 7 | 1011 | 0110 | 0 | 1 0001 | `11` | 11 + 6 = 17 | |
| 8 | 0101 | 1010 | 1 | 1 0000 | `10` | 5 + 10 + 1 = 16 (all propagate) | |
| 9 | 1001 | 0011 | 1 | 0 1101 | `0D` | 9 + 3 + 1 = 13 | |

Then:
- **Reset:** press BTN1: LEDs 0, displays `00 _0` / `__00`.
- **Free-running (SW14 = 1):** flip any of SW0–SW8; the LEDs follow immediately (two 100 MHz clocks after the switch is synchronised). Repeat rows 3 and 6.

## 3. top_simd8: controls and tests

| Control | Function |
|---|---|
| SW7..SW0 | 8-bit value |
| BTN2 | load the value into A |
| BTN3 | load the value into B |
| SW8 | c0 (cin0) |
| SW15 | SIMD_MODE (0: one 8-bit adder, 1: two 4-bit adders) |
| BTN0 / SW14 / BTN1 | step / free-running / reset, as for cla4 |
| SW13 | scope mode, as for cla4: cin toggles by itself at 1 MHz (SW8 ignored) |

| Output | Meaning |
|---|---|
| LED7..LED0 | sum |
| LED8 | cout1 (carry out of bit 7) |
| LED9 | cout0 (carry out of the low nibble) |
| LED15 | SIMD_MODE in the input register |
| Display 1 | A (2 hex digits), B (2 hex digits): the loaded values |
| Display 0 | blank, cout1, sum (2 hex digits): the 9-bit result in mode 0; in mode 1 the two sum digits are the two independent nibble sums |

Procedure per row: set SW7..0 = A, press BTN2; set SW7..0 = B, press BTN3; set SW8 and SW15; press BTN0 twice.

| # | A | B | c0 | Mode | Expected LED7..0 (sum) | LED8 cout1 | LED9 cout0 | Display 0 | Seen ✓ |
|---|---|---|---|---|---|---|---|---|---|
| 1 | 0F | 01 | 0 | 0 | 0001 0000 (10) | 0 | 1 | `_010` | |
| 1 | 0F | 01 | 0 | 1 | 0000 0000 (00) | 0 | 1 | `_000` | |
| 2 | FF | 00 | 1 | 0 | 0000 0000 (00) | 1 | 1 | `_100` | |
| 2 | FF | 00 | 1 | 1 | 1111 0000 (F0) | 0 | 1 | `_0F0` | |
| 3 | FF | FF | 1 | 0 | 1111 1111 (FF) | 1 | 1 | `_1FF` | |
| 3 | FF | FF | 1 | 1 | 1110 1111 (EF) | 1 | 1 | `_1EF` | |
| 4 | 88 | 88 | 0 | 0 | 0001 0000 (10) | 1 | 1 | `_110` | |
| 4 | 88 | 88 | 0 | 1 | 0000 0000 (00) | 1 | 1 | `_100` | |
| 5 | 55 | AA | 1 | 0 | 0000 0000 (00) | 1 | 1 | `_100` | |
| 5 | 55 | AA | 1 | 1 | 1111 0000 (F0) | 0 | 1 | `_0F0` | |
| 6 | 7F | 01 | 0 | 0 | 1000 0000 (80) | 0 | 1 | `_080` | |
| 6 | 7F | 01 | 0 | 1 | 0111 0000 (70) | 0 | 1 | `_070` | |

What to look for: in rows 1, 2, 5 and 6 the low-nibble carry (LED9 = 1) reaches the upper nibble in mode 0 only. Row 2 is the Part II spec vector (A = FF, B = 00, cin0 = 1): the carry ripples through all 8 bits in mode 0, and is blocked by the gating cell in mode 1. Then repeat row 2 with **SW14 = 1** and toggle SW15 and SW8: the result follows instantly.

All expected values above were computed from a + b (+ the mode rule) and are the vectors simulated in `tb_boolean.v` (`table1`–`table6`).

## Scope tests (servo headers)

The servo headers **J4–J7** carry 4 scope test points (port `servo[3:0]`, both designs). Each header is 3 pins: **pin 3 = signal** (through a 510 Ω series resistor), **pin 1 = GND** (probe ground clip), **pin 2 = VS** (servo supply, up to 5 V: do not touch with the probe tip). Use a 10× probe.

| Header | Port / FPGA pin | top_cla4 | top_simd8 |
|---|---|---|---|
| J4 | servo[0] / M14 | c0 input register (launch) | cin input register (launch) |
| J5 | servo[1] / M16 | c4 output register (capture) | cout1 output register (capture) |
| J6 | servo[2] / L15 | sum bit 3 (output register) | cout0 (output register) |
| J7 | servo[3] / L16 | c0 before the input register (synchronised SW8, or the 1 MHz toggle in scope mode) | sum bit 7 (output register) |

**Scope mode (SW13 = 1, used in the lab on 2 Dec 2026).** c0/cin toggles by itself every 50 clocks (a 1 MHz square wave) and every register is clocked at 100 MHz, so the scope sees a clean repeating edge without touching a switch. Trigger on CH1 rising, ≈ 1.6 V. Use 10 ns/div to 50 ns/div for the edge-to-edge delay (cursors), 200 ns/div to see the 1 MHz period.

| Test | Design / inputs | Probes | Expected (simulation, tb_boolean.v) |
|---|---|---|---|
| C1 | top_cla4, A = 1111 (SW3–0), B = 0000, SW13 = 1 | J4 (c0_reg) → J5 (c4_reg) | J5 = J4 one clock later: **10 ns** launch → capture |
| C4 | same | J4 (c0_reg), J6 (s3) | J6 = NOT J4, one clock later (1111 + 0000 + c0: s3 = NOT c0) |
| — | same | J7 (c0 before the register) → J4 | J4 = J7 one clock later (10 ns); J7 half period 500 ns |
| S1 | top_simd8, A = FF (BTN2), B = 00 (BTN3), SW15 = 0, SW13 = 1 | J4 (cin_reg) → J5 (cout1) | J5 = J4 one clock later (10 ns): carry through all 8 bits |
| S2 | same, **SW15 = 1** | J4, J5 | **J5 stays low (flat)**: carry blocked by the gating cell; J7 (s7) stays high |
| S3 | same, SW15 = 1 | J4 → J6 (cout0) | J6 = J4 one clock later (10 ns): the low nibble still overflows |

Without SW13 (step mode, SW14 = 0) the same headers show the two-press behaviour: with A = 1111, B = 0000, flip SW8 0 → 1, press BTN0: J4 goes high, J5 stays low; press BTN0 again: J5 goes high, J6 goes low.

Results from the lab: `results/fpga/` (scope photos in `scope/`, values read off the screens in `notes.txt`).

These times are the FPGA's register timing at 100 MHz (10 ns per clock), not the 180 nm adder delay. Photograph each capture with the channel labels visible.

## 4. Checklist: photos and screenshots to bring back

Photos: hold the phone straight above the board, with the LEDs and both displays in frame and readable; include the switch positions.

- [ ] Board photo: top_cla4 programmed, row 3 (A = 1111, B = 0000, c0 = 1 → LED4..0 = 1 0000, display `F 0 _ 1` / `_ _ 1 0`).
- [ ] Board photos: worst-case row 5, **three photos**: after the first press (LEDs still 0 1000, display 1 shows A = 6), after the second press (0 0111), and with the switches visible.
- [ ] Board photo: top_cla4 row 6 (1F) and row 1 (00).
- [ ] Board photos: top_simd8 row 2 (spec vector) in **mode 0 and mode 1** (00 / cout1 = 1 vs F0 / cout1 = 0).
- [ ] Board photos: top_simd8 row 1 (0F + 01) in mode 0 and mode 1.
- [ ] Screenshot or copy: console line `WNS (setup) = … , WHS (hold) = …` for both tops.
- [ ] Files: `fpga/out/top_cla4/` and `fpga/out/top_simd8/`: `utilization.txt`, `util_hier.txt`, `timing_summary.txt`, `power.txt`, `drc.txt`, `schematic.pdf`, `<top>.bit` (copy the whole `out/` folder to a USB stick).
- [ ] Screenshot of the Vivado GUI device view or implemented design (optional, for the report).
- [ ] Note: Vivado version, board serial (sticker) if required by the course, and which 7-segment display (SSEG0 or SSEG1) is physically on the left.

**Note for the report:** the FPGA implements the same logic (structural gates and registers) and runs it at 100 MHz, so it validates function and the registered "result at the next edge" behaviour at speed. Its timing is set by LUTs and routing, not by the 180 nm transistors: the FPGA slack says nothing about the ASIC tpd or fmax.
