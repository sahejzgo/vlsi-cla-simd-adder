#!/usr/bin/env python3
"""Check signal levels at one time point (Sahej Goel, 2025112004).

Usage:  python3 check_vectors.py <wrdata file> <time in s> <signal>=<bit> ...
  e.g.  python3 check_vectors.py out/cla_vectors.txt 2.5e-9 "v(v2c1)=1" "v(v2c2)=1"

Reads the value of each named column at the time point nearest <time> and checks
it is a full logic level: 1 -> v >= 0.9*VDD, 0 -> v <= 0.1*VDD.
"""
import sys

VDD = 1.8


def main():
    path, t = sys.argv[1], float(sys.argv[2])
    with open(path) as f:
        header = f.readline().split()
        rows = [list(map(float, line.split())) for line in f if line.strip()]
    row = min(rows, key=lambda r: abs(r[0] - t))
    fails = 0
    for spec in sys.argv[3:]:
        name, bit = spec.split("=")
        v = row[header.index(name)]
        ok = (v >= 0.9 * VDD) if bit == "1" else (v <= 0.1 * VDD)
        fails += not ok
        print(f"  t={t*1e9:.2f} ns  {name:>10} = {v:6.3f} V  expected {bit}  {'ok' if ok else 'FAIL'}")
    print(f"RESULT: {'PASS' if fails == 0 else 'FAIL'} ({fails} failing)")
    sys.exit(1 if fails else 0)


if __name__ == "__main__":
    main()
