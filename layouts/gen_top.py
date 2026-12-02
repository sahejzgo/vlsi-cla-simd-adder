#!/usr/bin/env python3
"""Block layout generator: places leaf cells in one row and routes them over the cells.
(Sahej Goel, 2025112004)

  python3 gen_top.py <design>      design = cla4 | top4 | base8 | simd8 | gate

FLOORPLAN: all cells in ONE row, abutted (rails and n-well connect by abutment), bit-sliced
order (see the design functions). ROUTING (over the cells, in layers the cells don't use):
  - every cell pin is a full-width metal2 track inside the cell (gen_cells.py);
  - from each pin a metal3 VERTICAL (5λ wide, ≥ 9λ pitch) runs at a chosen x to the net's
    horizontal track; via m3contact on the pin;
  - horizontal tracks: metal4 at y = 4 + 9k (17 tracks), and metal2 in the free bands of the
    cells: y = 7, 16, 25, 34 (below the cell channel) and 102 .. 147 (above it). Left-edge
    track assignment; m4contact / m3contact where a vertical meets its track.
Output: layout/blocks/<design>.tcl -> MAGIC batch -> <design>.mag, DRC, flat extraction
(<design>.spice, nfet/pfet renamed), with top-level ports labelled in netlist order.
"""
import json
import os
import re
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, "blocks")
NETS = os.path.join(HERE, "..", "extracted_netlists", "blocks")  # extracted .spice netlists
PINS = json.load(open(os.path.join(HERE, "cells", "pins.json")))
TECH = os.path.abspath(os.path.join(HERE, "..", "models", "SCN6M_DEEP.09.tech27"))

VW, VP = 5, 9                         # metal3 vertical width, minimum pitch
TRACKS = [("metal4", 4 + 9 * k) for k in range(17)]
TRACKS += [("metal2", y) for y in (7, 16, 25, 34, 102, 111, 120, 129, 138, 147)]


class Design:
    def __init__(self, name, ports):
        self.name, self.ports = name, ports
        self.insts = []               # (inst name, cell, {port: net})

    def add(self, inst, cell, **conn):
        self.insts.append((inst, cell, conn))

    # ------------------------------------------------------------------ place + route
    def build(self):
        x = 0
        self.place = {}
        for inst, cell, conn in self.insts:
            self.place[inst] = x
            x += PINS[cell]["W"]
        self.W = x
        nets = {}
        for inst, cell, conn in self.insts:
            for port, net in conn.items():
                if net is None or port in ("vdd", "gnd"):
                    continue
                assert port in PINS[cell]["pins"], f"{inst}: {cell} has no pin {port}"
                nets.setdefault(net, []).append((inst, cell, port))
        self.nets = nets
        # ---- choose an access x for every pin of a multi-pin net (left to right, pitch >= VP)
        acc = {}
        last = -100
        for inst, cell, conn in self.insts:
            x0 = self.place[inst]
            used = [(p, n) for p, n in conn.items() if n in nets and len(nets[n]) > 1 and p not in ("vdd", "gnd")]
            for port, net in used:
                pi = PINS[cell]["pins"][port]
                lo, hi = x0 + pi["x1"], x0 + pi["x2"] - VW
                bad = [(x0 + v - VW - 1, x0 + v + VW + 1) for v in pi["vias"]]   # keep off the cell's own vias
                cand = max(lo, last + VP)
                while cand <= hi and any(a < cand < b for a, b in bad):
                    cand += 1
                if cand > hi:
                    raise RuntimeError(f"no room for an access point: {inst}.{port} (cell {cell})")
                acc[(inst, port)] = (cand, pi["ty"])
                last = cand
        self.acc = acc
        # ---- left-edge track assignment
        spans = []
        for net, pins in nets.items():
            if len(pins) < 2:
                continue
            xs = [acc[(i, p)][0] for (i, c, p) in pins]
            pys = {acc[(i, p)][1] for (i, c, p) in pins}
            spans.append((min(xs), max(xs) + VW, net, pys))
        spans.sort()
        free = {t: -100 for t in TRACKS}
        self.trk = {}
        for x1, x2, net, pys in spans:
            for t in TRACKS:
                # a metal4 track must be >= 9λ from every pin height of the net, so the pin's m3contact
                # and the track's m4contact never overlap partially
                if t[0] == "metal4" and any(abs(t[1] - py) < 9 for py in pys):
                    continue
                if free[t] + 4 <= x1:
                    self.trk[net] = (t, x1, x2)
                    free[t] = x2
                    break
            else:
                raise RuntimeError(f"out of horizontal tracks at net {net} (x {x1}..{x2})")
        self.maxdens = len({t for (t, a, b) in self.trk.values()})
        return self

    # ------------------------------------------------------------------ MAGIC
    def tcl(self):
        s = ['tech load "../../models/SCN6M_DEEP.09.tech27"',   # relative to layouts/blocks (MAGIC runs there) "addpath ../cells", f"load {self.name}",
             "proc p {l x1 y1 x2 y2} { box $x1 $y1 $x2 $y2; paint $l }", "box 0 0 0 0"]
        for inst, cell, conn in self.insts:
            s.append(f"getcell {cell} child 0 0 parent {self.place[inst]} 0")
            s.append(f"identify {inst}")
        for net, ((layer, ty), x1, x2) in self.trk.items():
            s.append(f"p {layer} {x1} {ty} {x2} {ty + 5}")
            for (inst, cell, port) in self.nets[net]:
                ax, py = self.acc[(inst, port)]
                s.append(f"p m3contact {ax} {py} {ax + VW} {py + 5}")              # pin (m2) -> m3
                y1, y2 = min(py, ty), max(py, ty) + 5
                s.append(f"p metal3 {ax} {y1} {ax + VW} {y2}")
                s.append(f"p {'m4contact' if layer == 'metal4' else 'm3contact'} {ax} {ty} {ax + VW} {ty + 5}")
        # ---- name every routed internal net (no port), so extracted node names match the schematic
        for net, ((layer, ty), x1, x2) in self.trk.items():
            if net not in self.ports:
                s.append(f"box {x1} {ty} {x1 + 5} {ty + 5}; label {net} c {layer}")
        # ---- top-level port labels
        for k, port in enumerate(self.ports, 1):
            if port in ("vdd", "gnd"):
                y = (152, 158) if port == "vdd" else (0, 6)
                s.append(f"p metal1 0 {y[0]} {self.W} {y[1]}")          # parent paint, so the label attaches
                s.append(f"box 0 {y[0]} {self.W} {y[1]}; label {port} c metal1; port make {k}")
            elif port in self.trk:
                (layer, ty), x1, x2 = self.trk[port]
                s.append(f"box {x1} {ty} {x2} {ty + 5}; label {port} c {layer}; port make {k}")
            else:                                   # single-pin net: label the cell pin itself
                inst, cell, p = self.nets[port][0]
                pi = PINS[cell]["pins"][p]
                x0 = self.place[inst]
                # paint metal2 in THIS cell under the label: a label only attaches to paint in its own cell
                s.append(f"p metal2 {x0 + pi['x1']} {pi['ty']} {x0 + pi['x1'] + 5} {pi['ty'] + 5}")
                s.append(f"box {x0 + pi['x1']} {pi['ty']} {x0 + pi['x1'] + 5} {pi['ty'] + 5}; "
                         f"label {port} c metal2; port make {k}")
        s += ["select top cell", "drc catchup", 'puts "DRCRESULT [drc listall count total]"',
              'puts "DRCWHY [drc listall why]"', f"save {self.name}", "extract all",
              "ext2spice format ngspice", "ext2spice cthresh 0", "ext2spice rthresh 0", "ext2spice scale off",
              "ext2spice subcircuit top on", "ext2spice", "quit -noprompt"]
        return "\n".join(s) + "\n"

    def run(self):
        os.makedirs(OUT, exist_ok=True)
        for ext in (".mag", ".ext", ".spice"):
            f = os.path.join(OUT, self.name + ext)
            if os.path.exists(f):
                os.remove(f)
        for f in os.listdir(OUT):                      # child .ext files are rewritten by extract
            pass
        fn = os.path.join(OUT, self.name + ".tcl")
        open(fn, "w").write(self.tcl())
        env = dict(os.environ, TK_LIBRARY="/opt/local/lib/tk8-x11/tk8.6")
        r = subprocess.run(["perl", "-e", "alarm 1800; exec @ARGV", "/opt/local/bin/magic", "-dnull", "-noconsole",
                            "-rcfile", "/dev/null", os.path.basename(fn)], cwd=OUT, env=env,
                           capture_output=True, text=True, stdin=subprocess.DEVNULL)
        log = r.stdout + r.stderr
        open(os.path.join(OUT, self.name + ".log"), "w").write(log)
        why = re.search(r"DRCWHY (.*)", log)
        cnt = re.search(r"DRCRESULT (.*)", log)
        sp = os.path.join(OUT, self.name + ".spice")
        if os.path.exists(sp):
            t = open(sp).read().replace(" nfet ", " CMOSN ").replace(" pfet ", " CMOSP ")
            os.makedirs(NETS, exist_ok=True)
            open(os.path.join(NETS, self.name + ".spice"), "w").write(t)
            os.remove(sp)                                   # the netlist lives in extracted_netlists/blocks
        clean = why is not None and why.group(1).strip() == ""
        print(f"{self.name}: {len(self.insts)} cells, W = {self.W}λ ({self.W*0.09:.1f} µm) x 158λ, "
              f"{len(self.trk)} routed nets on {self.maxdens} tracks; DRC: "
              f"{'CLEAN' if clean else 'ERRORS ' + (why.group(1)[:600] if why else log[-600:])}")
        return clean


# ======================================================================= designs
def pg_slice(d, i, a, b, p, t, g, gb, tag=""):
    d.add(f"Xgb{tag}{i}", "L_nand2", a=a, b=b, y=gb)
    d.add(f"Xg{tag}{i}", "L_inv", a=gb, y=g)
    d.add(f"Xnr{tag}{i}", "L_nor2", a=a, b=b, y=f"tb{tag}{i}")
    d.add(f"Xt{tag}{i}", "L_tinv", a=f"tb{tag}{i}", y=t)
    d.add(f"Xp{tag}{i}", "L_xor2", a=a, b=b, y=p)


def adder_core(d, A, B, c0, S, c4, tag="", with_dff=False, clk="clk"):
    """A, B: input nets (DFF outputs if registered); S: sum nets; c0 / c4 nets.
    Order: bit slices (P/G), then per carry group: CLA gates, sum XOR (+ output DFF + load)."""
    t = lambda k: f"t{tag}{k}"
    g = lambda k: f"g{tag}{k}"
    gb = lambda k: f"gb{tag}{k}"
    p = lambda k: f"p{tag}{k}"
    n = lambda s_: f"n{tag}{s_}"
    c = {0: c0, 1: f"c{tag}1", 2: f"c{tag}2", 3: f"c{tag}3", 4: c4}
    for i in range(4):
        if with_dff:
            d.add(f"XIa{tag}{i}", "L_dff", d=with_dff["a"][i], clk=clk, q=A[i], qb=None)
            d.add(f"XIb{tag}{i}", "L_dff", d=with_dff["b"][i], clk=clk, q=B[i], qb=None)
        pg_slice(d, i, A[i], B[i], p(i), t(i), g(i), gb(i), tag)
    if with_dff:
        d.add(f"XIc{tag}", "L_dff", d=with_dff["c0"], clk=clk, q=c0, qb=None)

    def out(i, net):
        if with_dff:
            d.add(f"XO{tag}{i}", "L_dff", d=net, clk=clk, q=with_dff["s"][i], qb=None)
            d.add(f"XL{tag}{i}", "L_inv", a=with_dff["s"][i], y=None)
    d.add(f"Xs{tag}0", "L_xor2", a=c[0], b=p(0), y=S[0]); out(0, S[0])
    # c1
    d.add(f"X1a{tag}", "L_nand2", a=t(0), b=c0, y=n("1a"))
    d.add(f"X1o{tag}", "L_nand2", a=n("1a"), b=gb(0), y=c[1])
    d.add(f"Xs{tag}1", "L_xor2", a=c[1], b=p(1), y=S[1]); out(1, S[1])
    # c2
    d.add(f"X2a{tag}", "L_nand3", a=t(0), b=t(1), c=c0, y=n("2a"))
    d.add(f"X2b{tag}", "L_nand2", a=t(1), b=g(0), y=n("2b"))
    d.add(f"X2o{tag}", "L_nand3", a=n("2a"), b=n("2b"), c=gb(1), y=c[2])
    d.add(f"Xs{tag}2", "L_xor2", a=c[2], b=p(2), y=S[2]); out(2, S[2])
    # c3
    d.add(f"X3a{tag}", "L_nand4", a=t(0), b=t(1), c=t(2), d=c0, y=n("3a"))
    d.add(f"X3b{tag}", "L_nand3", a=t(2), b=t(1), c=g(0), y=n("3b"))
    d.add(f"X3c{tag}", "L_nand2", a=t(2), b=g(1), y=n("3c"))
    d.add(f"X3o{tag}", "L_nand4", a=n("3a"), b=n("3b"), c=n("3c"), d=gb(2), y=c[3])
    d.add(f"Xs{tag}3", "L_xor2", a=c[3], b=p(3), y=S[3]); out(3, S[3])
    # c4
    d.add(f"X4a{tag}", "L_nand5", a=t(0), b=t(1), c=t(2), d=t(3), e=c0, y=n("4a"))
    d.add(f"X4b{tag}", "L_nand4", a=t(3), b=t(2), c=t(1), d=g(0), y=n("4b"))
    d.add(f"X4c{tag}", "L_nand3", a=t(3), b=t(2), c=g(1), y=n("4c"))
    d.add(f"X4d{tag}", "L_nand2", a=t(3), b=g(2), y=n("4d"))
    d.add(f"X4o{tag}", "L_nand5", a=n("4a"), b=n("4b"), c=n("4c"), d=n("4d"), e=gb(3), y=c4)


def design(name):
    if name == "cla4":           # combinational adder, ports as circuits/cla4.sp
        A = [f"a{i}" for i in range(4)]; B = [f"b{i}" for i in range(4)]; S = [f"s{i}" for i in range(4)]
        d = Design("cla4", A + B + ["c0"] + S + ["c4", "vdd", "gnd"])
        adder_core(d, A, B, "c0", S, "c4")
        return d
    if name == "top4":           # registered adder + output loads, ports as circuits/top.sp
        A = [f"a{i}" for i in range(4)]; B = [f"b{i}" for i in range(4)]; S = [f"s{i}" for i in range(4)]
        d = Design("top4", A + B + ["c0", "clk"] + S + ["c4", "vdd", "gnd"])
        adder_core(d, [f"ia{i}" for i in range(4)], [f"ib{i}" for i in range(4)], "ic0",
                   [f"ss{i}" for i in range(4)], "sc4",
                   with_dff={"a": A, "b": B, "c0": "c0", "s": S})
        d.add("XOc4", "L_dff", d="sc4", clk="clk", q="c4", qb=None)
        d.add("XLc4", "L_inv", a="c4", y=None)
        return d
    # ---- standalone blocks for Q5 (added 2026-12-01; same cells and order as inside cla4/top4)
    if name == "pgslice":        # one P/G slice, ports as pg_slice in circuits/pg.sp
        d = Design("pgslice", ["a", "b", "p", "t", "g", "gbar", "vdd", "gnd"])
        pg_slice(d, "", "a", "b", "p", "t", "g", "gbar")
        return d
    if name == "carry":          # carry block, ports as cla_block in circuits/cla.sp
        T = [f"t{i}" for i in range(4)]; G = [f"g{i}" for i in range(3)]; GB = [f"gbar{i}" for i in range(4)]
        d = Design("carry", T + G + GB + ["c0", "c1", "c2", "c3", "c4", "vdd", "gnd"])
        n = lambda s_: f"n{s_}"
        d.add("X1a", "L_nand2", a="t0", b="c0", y=n("1a"))
        d.add("X1o", "L_nand2", a=n("1a"), b="gbar0", y="c1")
        d.add("X2a", "L_nand3", a="t0", b="t1", c="c0", y=n("2a"))
        d.add("X2b", "L_nand2", a="t1", b="g0", y=n("2b"))
        d.add("X2o", "L_nand3", a=n("2a"), b=n("2b"), c="gbar1", y="c2")
        d.add("X3a", "L_nand4", a="t0", b="t1", c="t2", d="c0", y=n("3a"))
        d.add("X3b", "L_nand3", a="t2", b="t1", c="g0", y=n("3b"))
        d.add("X3c", "L_nand2", a="t2", b="g1", y=n("3c"))
        d.add("X3o", "L_nand4", a=n("3a"), b=n("3b"), c=n("3c"), d="gbar2", y="c3")
        d.add("X4a", "L_nand5", a="t0", b="t1", c="t2", d="t3", e="c0", y=n("4a"))
        d.add("X4b", "L_nand4", a="t3", b="t2", c="t1", d="g0", y=n("4b"))
        d.add("X4c", "L_nand3", a="t3", b="t2", c="g1", y=n("4c"))
        d.add("X4d", "L_nand2", a="t3", b="g2", y=n("4d"))
        d.add("X4o", "L_nand5", a=n("4a"), b=n("4b"), c=n("4c"), d=n("4d"), e="gbar3", y="c4")
        return d
    if name == "sumblk":         # sum block, ports as sum_block in circuits/sum.sp
        d = Design("sumblk", [f"p{i}" for i in range(4)] + [f"c{i}" for i in range(4)]
                   + [f"s{i}" for i in range(4)] + ["vdd", "gnd"])
        for i in range(4):
            d.add(f"X{i}", "L_xor2", a=f"c{i}", b=f"p{i}", y=f"s{i}")
        return d
    if name == "gate":           # Part II carry-gating cell: cin1 = cout0 AND NOT(simd_mode)
        d = Design("gate", ["cout0", "simd_mode", "cin1", "vdd", "gnd"])
        d.add("Xm", "L_inv", a="simd_mode", y="modeb")
        d.add("Xn", "L_nand2", a="cout0", b="modeb", y="nb")
        d.add("Xo", "L_inv", a="nb", y="cin1")
        return d
    if name in ("base8", "simd8"):   # Part II, ports as circuits/simd.sp; two adders + (gating) in one row
        A = [f"a{i}" for i in range(8)]; B = [f"b{i}" for i in range(8)]; S = [f"s{i}" for i in range(8)]
        ports = A + B + ["cin0"] + (["simd_mode"] if name == "simd8" else []) + S + ["cout0", "cout1", "vdd", "gnd"]
        d = Design(name, ports)
        adder_core(d, A[:4], B[:4], "cin0", S[:4], "cout0", tag="L")
        if name == "simd8":
            d.add("XGm", "L_inv", a="simd_mode", y="modeb")
            d.add("XGn", "L_nand2", a="cout0", b="modeb", y="gnb")
            d.add("XGo", "L_inv", a="gnb", y="cin1")
            c1 = "cin1"
        else:
            c1 = "cout0"
        adder_core(d, A[4:], B[4:], c1, S[4:], "cout1", tag="H")
        return d
    raise SystemExit(f"unknown design {name}")


if __name__ == "__main__":
    for nm in sys.argv[1:]:
        d = design(nm).build()
        ok = d.run()
        sys.exit(0 if ok else 1)
