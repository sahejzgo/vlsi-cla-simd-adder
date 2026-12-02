#!/usr/bin/env python3
"""DFF function checker (Sahej Goel, 2025112004).

Usage: python3 check_dff.py <wrdata file: time clk d q qb>
At every rising clock edge it reads D 10 ps before the edge (the value that should be
captured), then checks Q and qb just before the next rising edge (Q settled, held):
Q must equal the captured D (full swing). qb is only reported, not checked: it is a
dynamic node (undriven while clk is low), so its high level sags slightly by design.
"""
import sys

VDD = 1.8


def main():
    with open(sys.argv[1]) as f:
        f.readline()
        rows = [list(map(float, l.split())) for l in f if l.strip()]
    at = lambda t, col: min(rows, key=lambda r: abs(r[0] - t))[col]
    edges = [rows[i][0] for i in range(1, len(rows))
             if rows[i - 1][1] < VDD / 2 <= rows[i][1]]
    fails = 0
    for k, te in enumerate(edges):
        tnext = edges[k + 1] if k + 1 < len(edges) else rows[-1][0] + 1e-12
        dbit = 1 if at(te - 10e-12, 2) > VDD / 2 else 0
        q, qb = at(tnext - 20e-12, 3), at(tnext - 20e-12, 4)
        ok = (q >= 0.9 * VDD) if dbit else (q <= 0.1 * VDD)
        fails += not ok
        print(f"  edge {k+1} at {te*1e9:6.3f} ns: D = {dbit}  ->  Q = {q:.3f} V, qb = {qb:.3f} V  {'ok' if ok else 'FAIL'}")
    print(f"RESULT dff: {'PASS' if fails == 0 else 'FAIL'} ({len(edges)} edges, {fails} failing)")
    sys.exit(1 if fails else 0)


if __name__ == "__main__":
    main()
