#!/usr/bin/env python3
"""Truth-table checker for the gate and block testbenches (Sahej Goel, 2025112004).

Usage:  python3 check_truth.py <function> <wrdata file> <slot time in s>

The testbench steps through every input combination; combination k is held
during slot k (k*T .. (k+1)*T). The script samples each slot at 80 % of the
slot, so the outputs have settled. It reads the input levels from the waveform
itself (threshold VDD/2), computes the expected outputs and checks that every
output is a full logic level:
  logic 1  ->  v >= 0.9*VDD,   logic 0  ->  v <= 0.1*VDD
Columns expected in the file: time, inputs..., outputs...  (one header line).
"""
import sys

VDD = 1.8
# name: (number of inputs, function of the input bits -> list of output bits)
SPECS = {
    "inv":   (1, lambda x: [1 - x[0]]),
    "nand2": (2, lambda x: [1 - (x[0] & x[1])]),
    "nand3": (3, lambda x: [1 - (x[0] & x[1] & x[2])]),
    "nand4": (4, lambda x: [1 - (x[0] & x[1] & x[2] & x[3])]),
    "nand5": (5, lambda x: [1 - (x[0] & x[1] & x[2] & x[3] & x[4])]),
    "xor2":  (2, lambda x: [x[0] ^ x[1]]),
    "nor2":  (2, lambda x: [1 - (x[0] | x[1])]),
    # P/G slice (OR-propagate, Change B): inputs a, b -> outputs p, t, g, gbar
    "pg":    (2, lambda x: [x[0] ^ x[1], x[0] | x[1], x[0] & x[1], 1 - (x[0] & x[1])]),
    # 4-bit adder: inputs a0..a3, b0..b3, c0 -> outputs s0..s3, c4
    "cla4":  (9, lambda x: [((_sum(x) >> i) & 1) for i in range(5)]),
}


def _sum(x):
    a = sum(x[i] << i for i in range(4))
    b = sum(x[4 + i] << i for i in range(4))
    return a + b + x[8]


def main():
    name, path, slot = sys.argv[1], sys.argv[2], float(sys.argv[3])
    n_in, func = SPECS[name]
    with open(path) as f:
        header = f.readline().split()
        rows = [list(map(float, line.split())) for line in f if line.strip()]
    names = header[1:]
    fails = 0
    print(f"{name}: {2**n_in} combinations, sampled at 80% of each {slot*1e9:g} ns slot")
    print("  " + " ".join(f"{n:>8}" for n in names) + "   expected  result")
    for k in range(2 ** n_in):
        t = (k + 0.8) * slot
        row = min(rows, key=lambda r: abs(r[0] - t))  # nearest time point
        ins = [1 if v > VDD / 2 else 0 for v in row[1:1 + n_in]]
        outs = row[1 + n_in:]
        exp = func(ins)
        ok = all((v >= 0.9 * VDD) if e else (v <= 0.1 * VDD) for v, e in zip(outs, exp))
        fails += not ok
        vals = " ".join(f"{i:>8}" for i in ins) + " " + " ".join(f"{v:8.3f}" for v in outs)
        print(f"  {vals}   {''.join(map(str, exp)):>8}  {'ok' if ok else 'FAIL'}")
    print(f"RESULT {name} ({path}): {'PASS' if fails == 0 else 'FAIL'} ({fails} failing rows)")
    sys.exit(1 if fails else 0)


if __name__ == "__main__":
    main()
