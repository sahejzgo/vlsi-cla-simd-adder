# Opening the layouts in MAGIC (GUI)

Sahej Goel, 2025112004. Tested 1 Dec 2026 on macOS (Magic 8.3 rev 508, MacPorts, XQuartz).

## 0. One-time setup

1. **XQuartz** must be installed (Applications → Utilities → XQuartz). Magic opens it automatically if it isn't running; if a window never appears, start XQuartz by hand and try again. If XQuartz isn't installed: `sudo port install xorg-server` (MacPorts) or the installer from xquartz.org, then log out and back in.
2. **Tk fix.** MacPorts' Magic uses the X11 Tk in `/opt/local/lib/tk8-x11/tk8.6`. Without `TK_LIBRARY` set, `magic` fails with *"Can't find a usable tk.tcl"* and no window opens. Your login shell is **bash**, so put the fix in `~/.bash_profile` (your `~/.zshrc` already has it, but bash doesn't read that file):
   ```
   echo 'export TK_LIBRARY=/opt/local/lib/tk8-x11/tk8.6' >> ~/.bash_profile
   ```
   Then open a new Terminal window. (Without this line, prefix every command below with `TK_LIBRARY=/opt/local/lib/tk8-x11/tk8.6 `.)
3. **Always load the course tech file** with `-T`. Otherwise Magic silently uses its built-in scmos rules (wrong λ, wrong DRC). The project folder name contains spaces, which Magic's paths can't handle, so `cd` into the layout folder first and give the tech file as a **relative** path, as below.

The trailing `&` keeps Magic running in the background so the terminal stays usable. Two windows open: the layout window (`layout1`) and the Tcl console (`tkcon`), where the console commands of sections 4–6 are typed.

## 1. Full registered 4-bit adder (one row, 57 cells, 506.5 × 14.2 µm)

```
cd layouts/blocks          # from the repository root
magic -T ../../models/SCN6M_DEEP.09.tech27 top4.mag &
```
This is the command used on 1 Dec. `top4.mag` refers to its cells as `../cells/L_*.mag`, so it must be opened from `layouts/blocks/`.

The row is very long and thin. To look at it:
- `view` (or press **v**): fit the whole cell in the window;
- draw a box with the left and right mouse buttons and press **z** to zoom into it; **Z** zooms out;
- `select top cell` then `expand` (or **x**): show the transistors inside the cells; `unexpand` (**X**) back to boxes;
- labels: `see labels` / `see no labels`.

Other block layouts in the same folder (same command, different file):

| File | What |
|---|---|
| `top4.mag` | full registered 4-bit adder (Q7/Q8) |
| `cla4.mag` | combinational 4-bit adder only (257 × 14.2 µm) |
| `pgslice.mag` | Q5 block: one P/G slice |
| `carry.mag` | Q5 block: carry block (14 NANDs) |
| `sumblk.mag` | Q5 block: sum block (4 × XOR2) |
| `gate.mag` | Part II carry-gating cell |
| `simd8.mag`, `base8.mag` | Part II SIMD and baseline 8-bit adders |

```
cd layouts/blocks          # from the repository root
magic -T ../../models/SCN6M_DEEP.09.tech27 pgslice.mag &
magic -T ../../models/SCN6M_DEEP.09.tech27 carry.mag &
magic -T ../../models/SCN6M_DEEP.09.tech27 sumblk.mag &
```

## 2. Leaf cells (Q5)

```
cd layouts/cells           # from the repository root
magic -T ../../models/SCN6M_DEEP.09.tech27 L_inv.mag &      # INV (also the 20λ/10λ load)
magic -T ../../models/SCN6M_DEEP.09.tech27 L_nand2.mag &    # NAND2
magic -T ../../models/SCN6M_DEEP.09.tech27 L_nand3.mag &    # NAND3
magic -T ../../models/SCN6M_DEEP.09.tech27 L_nand4.mag &    # NAND4 (folded NMOS)
magic -T ../../models/SCN6M_DEEP.09.tech27 L_xor2.mag &     # XOR2, static 12T
magic -T ../../models/SCN6M_DEEP.09.tech27 L_dff.mag &      # TSPC DFF
```
Also in this folder: `L_nand5.mag`, `L_nor2.mag`, `L_tinv.mag` (3× t inverter).

To switch cells without restarting, in the console: `load L_nand3` (from the cells folder) or File → Open.

## 3. Check that the right tech is loaded

In the console:
```
cif lambda out
```
must print **0.09** (λ = 0.09 µm). (`tech name` prints `scmos`: that is the internal name inside the course file, not the built-in tech; λ is the real check.)

## 4. DRC

```
drc check                    ;# re-check the whole cell
drc catchup                  ;# wait until the background checker has finished
drc count                    ;# number of errors per cell (prints nothing / 0 when clean)
drc listall count total      ;# total error count as a number (0 for every layout in this project)
drc why                      ;# reason for any error inside the current box
drc find                     ;# move the box to the next error
```
The DRC button in the menu bar turns background checking on/off; errors show as white dotted areas.

## 5. Extraction (exactly the project settings)

**Careful:** `extract all` rewrites the `.ext` files in the layout folder, and `ext2spice` writes `<cell>.spice` there; the project's extracted netlists (with the CMOSN/CMOSP renaming) are kept in `extracted_netlists/` and are rewritten by `gen_cells.py` / `gen_top.py`. To experiment, work on a copy:
```
mkdir -p ~/layout_copy && cp -R layouts ~/layout_copy/ && cp -R models ~/layout_copy/   # from the repository root
cd ~/layout_copy/layouts/blocks
magic -T ../../models/SCN6M_DEEP.09.tech27 top4.mag &
```

Then in the console, each option on its own line:
```
extract all
ext2spice format ngspice
ext2spice cthresh 0
ext2spice rthresh 0
ext2spice scale off
ext2spice subcircuit top on
ext2spice
```
This writes `top4.spice` (flat, real units). Magic names the devices `nfet`/`pfet`; the course model file calls them `CMOSN`/`CMOSP`, so after extraction, in a terminal:
```
sed -i '' 's/ nfet / CMOSN /; s/ pfet / CMOSP /' top4.spice
```

## 6. Counting transistors

From a terminal, in `extracted_netlists/blocks/` (every transistor line starts with `M`):
```
grep -c '^M' top4.spice          # 476  (full registered adder)
grep -c '^M' cla4.spice          # 284  (combinational adder)
grep -c '^M' pgslice.spice       # 26
grep -c '^M' carry.spice         # 132
grep -c '^M' sumblk.spice        # 48
```
For a single leaf cell you can also count in its `.ext` file (after `extract all`), where each transistor is one `fet` line:
```
cd layouts/cells
grep -c '^fet ' L_nand2.ext      # 4    (L_inv 2, L_nand3 6, L_nand4 16, L_nand5 20, L_nor2 4, L_tinv 4, L_xor2 12, L_dff 13)
```
Split by type: `grep -c ' CMOSN ' top4.spice` and `grep -c ' CMOSP ' top4.spice`.

Folded transistors count once per finger, so the layout counts are higher than the schematic ones (registered adder 476 vs 396; see results.md, "Transistor count per block").
