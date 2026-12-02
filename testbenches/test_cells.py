#!/usr/bin/env python3
"""Post-layout check of the leaf cells (Q5) (Sahej Goel, 2025112004).

  python3 test_cells.py            all cells

For every gate testbench tb_<g>.sp, makes ltb_<g>.sp in which the device(s) under test use the
extracted layout cell L_<g> (../extracted_netlists/cells/L_<g>.spice) instead of the schematic subckt; the
loads, stimuli and checks are unchanged. Runs both, checks the truth table of the layout cell,
and prints the schematic vs post-layout delays side by side.
"""
import re
import subprocess
import sys

GATES = {  # tb, cell, DUT instance prefixes, truth-checker spec
    "inv":   ("tb_inv.sp", "inv", ("Xdut",), "inv"),
    "nand2": ("tb_nand2.sp", "nand2", ("Xdut", "Xda", "Xdb"), "nand2"),
    "nand3": ("tb_nand3.sp", "nand3", ("Xdut", "Xda", "Xdc"), "nand3"),
    "nand4": ("tb_nand4.sp", "nand4", ("Xdut", "Xda", "Xdd"), "nand4"),
    "nand5": ("tb_nand5.sp", "nand5", ("Xdut", "Xda", "Xde"), "nand5"),
    "nor2":  ("tb_nor2.sp", "nor2", ("Xdut", "Xda", "Xdb"), "nor2"),
    "xor2":  ("tb_xor2.sp", "xor2", ("Xdut", "Xd0", "Xd1"), "xor2"),
}


def meas(log):
    return {m.group(1): float(m.group(2)) for m in
            re.finditer(r"^(\w+)\s*=\s*([-+0-9.eE]+)\s+targ", log, re.M)}


def run(fn):
    return subprocess.run(["ngspice", "-b", fn], capture_output=True, text=True).stdout


def make_layout_tb(tb, cell, duts):
    s = open(tb).read()
    s = s.replace(".include ../circuits/gates.sp", f".include ../circuits/gates.sp\n.include ../extracted_netlists/cells/L_{cell}.spice")
    out = []
    for line in s.splitlines():
        tok = line.split()
        if tok and tok[0] in duts and tok[-1] == cell:
            line = " ".join(tok[:-1] + [f"L_{cell}"])
        out.append(line)
    s = "\n".join(out) + "\n"
    s = re.sub(r"wrdata out/(\w+)_truth.txt", r"wrdata out/L_\1_truth.txt", s)
    s = re.sub(r"(?ms)^set color0.*?^\.endc", ".endc", s)          # no plots in batch
    fn = "l" + tb
    open(fn, "w").write(s)
    return fn


def main():
    rows = []
    for g, (tb, cell, duts, spec) in GATES.items():
        sch = meas(run(tb))
        fn = make_layout_tb(tb, cell, duts)
        lay = meas(run(fn))
        chk = subprocess.run(["python3", "check_truth.py", spec, f"out/L_{g}_truth.txt", "1e-9"],
                             capture_output=True, text=True).stdout.strip().splitlines()[-1]
        print(f"{g}: {chk}")
        for k in sorted(sch):
            if k in lay:
                d = (lay[k] / sch[k] - 1) * 100
                rows.append((g, k, sch[k] * 1e12, lay[k] * 1e12, d))
                print(f"   {k:10s} schematic {sch[k]*1e12:7.1f} ps   layout {lay[k]*1e12:7.1f} ps   {d:+5.1f} %")
    open("out/q5_cells.tsv", "w").write("\n".join("\t".join(map(str, r)) for r in rows) + "\n")


if __name__ == "__main__":
    main()
