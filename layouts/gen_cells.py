#!/usr/bin/env python3
"""Leaf-cell layout generator for MAGIC (Sahej Goel, 2025112004).

  python3 gen_cells.py <cell> [<cell> ...]     (or "all")

For each cell: writes layouts/cells/<cell>.tcl, runs MAGIC in batch mode with the course tech
loaded explicitly, saves layouts/cells/L_<cell>.mag, reports DRC, extracts with the project
extraction settings (layouts/OPEN_IN_MAGIC.md, section 5) and writes extracted_netlists/cells/L_<cell>.spice (nfet/pfet renamed to CMOSN/CMOSP).

TEMPLATE (λ = 0.09 µm):
  GND rail  metal1 y 0..6 (substrate taps under it)
  NMOS row  y 9 .. 9+Wn          (Wn <= 30, bottom-aligned)
  N poly-contact level  y 42..46 (gate inputs of NMOS-only / full columns)
  metal2 tracks j = 0..5: via y 48+9j .. 53+9j (horizontal only; metal2 spacing rule is 4λ)
  P poly-contact level  y 101..105 (PMOS-only gates)
  PMOS row  y 148-Wp .. 148      (Wp <= 40, top-aligned)
  VDD rail  metal1 y 152..158 (n-well taps under it);  n-well x -3..W+3, y 50..161
Cell height 158λ. Columns alternate contact (4λ wide) / gate (poly 2λ wide), 5λ apart
(16λ per contact+gate pair). Metal1 only vertical (one strip per column), metal2 only horizontal.

COLUMN DESCRIPTION: list alternating C(...), G(...), C(...), ..., C(...).
  C(n, p): contact column; n / p = net name (diffusion contact), '-' (plain diffusion, no
           contact), or None (no diffusion in that row here).
  G(n, p, wn, wp): gate column; n / p = gate net of the NMOS / PMOS under this poly column, or
           None (no transistor in that row). wn / wp = transistor widths in λ.
TRACKS: dict net -> track index; every terminal of a tracked net gets a via to that track.
Untracked nets must have all their terminals in one column (joined by the column's metal1).
"""
import os
import re
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
TECH = os.path.join(HERE, "..", "models", "SCN6M_DEEP.09.tech27")
OUT = os.path.join(HERE, "cells")
NETS = os.path.join(HERE, "..", "extracted_netlists", "cells")   # extracted .spice netlists
RAILS = ("gnd", "vdd")

# ---- template constants (λ)
NBOT, PTOP = 9, 148
NPC = (42, 46)
PPC = (101, 105)
TRK0, TRKP, NTRK = 48, 9, 6
GRAIL, VRAIL = (0, 6), (152, 158)
WELL = (50, 161)
CW, GW, GAP = 4, 2, 5


def C(n, p):
    return {"t": "c", "n": n, "p": p}


def G(n, p, wn=0, wp=0):
    return {"t": "g", "n": n, "p": p, "wn": wn, "wp": wp}


def track_y(j):
    return TRK0 + TRKP * j


class Cell:
    def __init__(self, name, ports, cols, tracks, pins=None):
        self.name, self.ports, self.cols, self.tracks = name, ports, cols, tracks
        self.pins = pins or {}
        self.pinfo = {}

    # -------------------------------------------------------------- geometry
    def build(self):
        cols = self.cols
        for n in self.ports:
            assert n in RAILS or n in self.tracks, f"{self.name}: port {n} needs a track"
        assert cols[0]["t"] == "c" and cols[-1]["t"] == "c", "must start and end with a contact column"
        for i, c in enumerate(cols):
            assert c["t"] == ("c" if i % 2 == 0 else "g"), f"column {i}: must alternate C/G"
        x = 4
        for c in cols:
            c["x"] = x
            x += (CW if c["t"] == "c" else GW) + GAP
        self.W = cols[-1]["x"] + CW + 4
        P = []                      # (layer, x1, y1, x2, y2)
        L = []                      # labels (name, layer, x1, y1, x2, y2)
        W = self.W
        P += [("nwell", -3, WELL[0], W + 3, WELL[1]), ("metal1", 0, GRAIL[0], W, GRAIL[1]),
              ("metal1", 0, VRAIL[0], W, VRAIL[1])]
        for tx in range(6, W - 8, 30):          # taps under the rails
            P += [("psubstratepcontact", tx, 1, tx + 4, 5), ("nsubstratencontact", tx, 153, tx + 4, 157)]
        # ---- diffusion segments per row
        for row in ("n", "p"):
            i = 0
            while i < len(cols):
                if cols[i][row] is None:
                    i += 2
                    continue
                j = i
                widths = []
                while j + 2 < len(cols) and cols[j + 1][row] is not None:
                    g = cols[j + 1]
                    widths.append(g["wn" if row == "n" else "wp"])
                    assert cols[j + 2][row] is not None, f"{self.name}: gate {j+1} row {row} needs diffusion on both sides"
                    j += 2
                if not widths:              # isolated contact column with no transistor
                    raise ValueError(f"{self.name}: column {i} row {row} has diffusion but no gate")
                assert len(set(widths)) == 1, f"{self.name}: unequal widths in one {row} segment: {widths}"
                w = widths[0]
                x1, x2 = cols[i]["x"], cols[j]["x"] + CW
                y1, y2 = (NBOT, NBOT + w) if row == "n" else (PTOP - w, PTOP)
                P.append(("ndiffusion" if row == "n" else "pdiffusion", x1, y1, x2, y2))
                for k in range(i, j + 1, 2):
                    cols[k]["h" + row] = (y1, y2)
                for k in range(i + 1, j, 2):
                    cols[k]["h" + row] = (y1, y2)
                i = j + 2
        # ---- columns
        term = {}                    # net -> list of (col index, 'lo'/'hi', y of terminal edge)
        for i, c in enumerate(cols):
            x = c["x"]
            if c["t"] == "c":
                for row in ("n", "p"):
                    net = c[row]
                    if net in (None, "-"):
                        continue
                    y1, y2 = c["h" + row]
                    P.append(("ndcontact" if row == "n" else "pdcontact", x, y1, x + CW, y2))
                    if net == "gnd":
                        assert row == "n", f"{self.name}: gnd on a PMOS contact"
                        P.append(("metal1", x, GRAIL[1], x + CW, y1))
                    elif net == "vdd":
                        assert row == "p", f"{self.name}: vdd on an NMOS contact"
                        P.append(("metal1", x, y2, x + CW, VRAIL[0]))
                    else:
                        term.setdefault(net, []).append((i, "lo" if row == "n" else "hi",
                                                         y2 if row == "n" else y1))
            else:
                gn, gp = c["n"], c["p"]
                if gn is None and gp is None:
                    continue
                if gn is not None and gn == gp:                 # full column, one poly line
                    P += [("poly", x, NBOT - 3, x + GW, PTOP + 3), ("polycontact", x - 1, NPC[0], x + 3, NPC[1])]
                    term.setdefault(gn, []).append((i, "lo", NPC[1]))
                else:
                    if gn is not None:
                        P += [("poly", x, NBOT - 3, x + GW, NPC[1]), ("polycontact", x - 1, NPC[0], x + 3, NPC[1])]
                        term.setdefault(gn, []).append((i, "lo", NPC[1]))
                    if gp is not None:
                        P += [("poly", x, PPC[0], x + GW, PTOP + 3), ("polycontact", x - 1, PPC[0], x + 3, PPC[1])]
                        term.setdefault(gp, []).append((i, "hi", PPC[0]))
        # ---- metal1 verticals + vias + metal2 tracks
        occ = {}                     # col -> {'lo': (y1, y2, net), 'hi': ...}
        for net, ts in term.items():
            if net in self.tracks:
                ty = track_y(self.tracks[net])
                xs = []
                for (i, side, ye) in ts:
                    c = cols[i]
                    x = c["x"] if c["t"] == "c" else c["x"] - 1
                    if side == "lo":
                        y1, y2 = ye, ty + 5
                    else:
                        y1, y2 = ty, ye
                    occ.setdefault(i, {})
                    prev = occ[i].get(side)
                    if prev:
                        y1, y2 = min(y1, prev[0]), max(y2, prev[1])
                    occ[i][side] = (y1, y2, net)
                    P.append(("metal1", x, y1, x + 4, y2))
                    P.append(("m2contact", x, ty, x + 5, ty + 5))
                    xs.append(x)
                x1, x2 = min(xs), max(xs) + 5
                if net in self.ports:                     # pin: whole cell width (2λ margin)
                    x1, x2 = min(x1, 2), max(x2, self.W - 2)
                    self.pinfo[net] = {"ty": ty, "x1": x1, "x2": x2, "vias": sorted(xs)}
                P.append(("metal2", x1, ty, x2, ty + 5))
                lab = ("metal2", x1, ty, x2, ty + 5)
            else:
                idx = {i for (i, s, y) in ts}
                assert len(idx) == 1, f"{self.name}: net {net} spans columns {sorted(idx)} but has no track"
                i = idx.pop()
                c = cols[i]
                x = c["x"] if c["t"] == "c" else c["x"] - 1
                sides = {s: y for (i_, s, y) in ts}
                if "lo" in sides and "hi" in sides:
                    y1, y2 = sides["lo"], sides["hi"]
                    occ.setdefault(i, {})["lo"] = (y1, y2, net)
                    occ[i]["hi"] = (y1, y2, net)
                    P.append(("metal1", x, y1, x + 4, y2))
                    lab = ("metal1", x, 70, x + 4, 74)
                elif "lo" in sides:
                    y = sides["lo"]
                    lab = ("metal1", x, NPC[0], x + 4, NPC[1]) if c["t"] == "g" else ("metal1", x, y - 4, x + 4, y)
                else:
                    y = sides["hi"]
                    lab = ("metal1", x, PPC[0], x + 4, PPC[1]) if c["t"] == "g" else ("metal1", x, y, x + 4, y + 4)
            self.pins.setdefault(net, lab)
        for i, o in occ.items():                       # one column: low and high strips must not touch
            if "lo" in o and "hi" in o and o["lo"][2] != o["hi"][2]:
                assert o["lo"][1] + 3 <= o["hi"][0], (f"{self.name}: column {i}: {o['lo'][2]} (lo) and "
                                                       f"{o['hi'][2]} (hi) overlap; reorder tracks")
        L = [(n, *self.pins[n]) for n in self.ports if n not in RAILS]
        L += [("vdd", "metal1", 0, VRAIL[0], W, VRAIL[1]), ("gnd", "metal1", 0, GRAIL[0], W, GRAIL[1])]
        self.paint, self.labels = P, L
        return self

    # -------------------------------------------------------------- MAGIC
    def tcl(self):
        s = ['tech load "../../models/SCN6M_DEEP.09.tech27"',   # relative to layouts/cells (MAGIC runs there) f"load L_{self.name}",
             "proc p {l x1 y1 x2 y2} { box $x1 $y1 $x2 $y2; paint $l }"]
        s += [f"p {l} {x1} {y1} {x2} {y2}" for (l, x1, y1, x2, y2) in self.paint]
        order = {n: k + 1 for k, n in enumerate(self.ports)}
        for (n, layer, x1, y1, x2, y2) in self.labels:
            s.append(f"box {x1} {y1} {x2} {y2}; label {n} c {layer}; port make {order[n]}")
        s += ["select top cell", "drc catchup", 'puts "DRCRESULT [drc listall count]"',
              'puts "DRCWHY [drc listall why]"', f"save L_{self.name}", "extract all",
              "ext2spice format ngspice", "ext2spice cthresh 0", "ext2spice rthresh 0",
              "ext2spice scale off", "ext2spice subcircuit top on", "ext2spice", "quit -noprompt"]
        return "\n".join(s) + "\n"

    def run(self):
        os.makedirs(OUT, exist_ok=True)
        fn = os.path.join(OUT, f"{self.name}.tcl")
        for ext in (".mag", ".ext", ".spice"):          # never paint over an old version of the cell
            old = os.path.join(OUT, f"L_{self.name}{ext}")
            if os.path.exists(old):
                os.remove(old)
        open(fn, "w").write(self.tcl())
        env = dict(os.environ, TK_LIBRARY="/opt/local/lib/tk8-x11/tk8.6")
        r = subprocess.run(["perl", "-e", "alarm 120; exec @ARGV", "/opt/local/bin/magic", "-dnull",
                            "-noconsole", "-rcfile", "/dev/null", os.path.basename(fn)],
                           cwd=OUT, env=env, capture_output=True, text=True, stdin=subprocess.DEVNULL)
        log = r.stdout + r.stderr
        open(os.path.join(OUT, f"{self.name}.log"), "w").write(log)
        m = re.search(r"DRCRESULT (.*)", log)
        why = re.search(r"DRCWHY (.*)", log)
        sp = os.path.join(OUT, f"L_{self.name}.spice")
        if os.path.exists(sp):
            t = open(sp).read().replace(" nfet ", " CMOSN ").replace(" pfet ", " CMOSP ")
            os.makedirs(NETS, exist_ok=True)
            open(os.path.join(NETS, f"L_{self.name}.spice"), "w").write(t)
            os.remove(sp)                                   # the netlist lives in extracted_netlists/cells
        clean = m is not None and (m.group(1).strip() in ("", f"{{L_{self.name} 0}}")) and \
            (why is None or why.group(1).strip() == "")
        print(f"{self.name:8s} W = {self.W:4d}λ x {VRAIL[1]}λ  DRC: {'CLEAN' if clean else 'ERRORS ' + (why.group(1)[:300] if why else log[-300:])}")
        return clean


# ======================================================================= cell library
def cells():
    D = {}
    D["inv"] = Cell("inv", ["a", "y", "vdd", "gnd"],
                    [C("gnd", "vdd"), G("a", "a", 10, 20), C("y", "y")], {"a": 0, "y": 5})
    D["nand2"] = Cell("nand2", ["a", "b", "y", "vdd", "gnd"],
                      [C("y", "y"), G("a", "a", 20, 20), C("-", "vdd"), G("b", "b", 20, 20), C("gnd", "y")],
                      {"a": 0, "b": 1, "y": 5})
    D["nand3"] = Cell("nand3", ["a", "b", "c", "y", "vdd", "gnd"],
                      [C("y", "y"), G("a", "a", 30, 20), C("-", "vdd"), G("b", "b", 30, 20), C("-", "y"),
                       G("c", "c", 30, 20), C("gnd", "vdd")], {"a": 0, "b": 1, "c": 2, "y": 5})

    def nand_folded(k, wn, wp):
        ins = "abcde"[:k]
        cols, pnet = [C("y", "y")], ["vdd", "y"]
        seq = list(ins) + list(reversed(ins))          # a..k then k..a (mirrored stack)
        for idx, g in enumerate(seq):
            cols.append(G(g, g, wn, wp))
            last = idx == len(seq) - 1
            mid = idx == k - 1
            ncont = "y" if last else ("gnd" if mid else "-")
            cols.append(C(ncont, pnet[idx % 2]))
        tr = {g: i for i, g in enumerate(ins)}
        tr["y"] = 5
        return cols, tr
    c4, t4 = nand_folded(4, 20, 10)
    D["nand4"] = Cell("nand4", ["a", "b", "c", "d", "y", "vdd", "gnd"], c4, t4)
    c5, t5 = nand_folded(5, 25, 10)
    D["nand5"] = Cell("nand5", ["a", "b", "c", "d", "e", "y", "vdd", "gnd"], c5, t5)
    D["nor2"] = Cell("nor2", ["a", "b", "y", "vdd", "gnd"],
                     [C("gnd", "y"), G("a", "a", 10, 40), C("y", "-"), G("b", "b", 10, 40), C("gnd", "vdd")],
                     {"a": 0, "b": 1, "y": 3})
    D["tinv"] = Cell("tinv", ["a", "y", "vdd", "gnd"],
                     [C("gnd", "vdd"), G("a", "a", 15, 30), C("y", "y"), G("a", "a", 15, 30), C("gnd", "vdd")],
                     {"a": 0, "y": 5})
    D["xor2"] = Cell("xor2", ["a", "b", "y", "vdd", "gnd"],
                     [C("ab", "ab"), G("a", "a", 10, 20), C("gnd", "vdd"), G("b", "b", 10, 20), C("bb", "bb"),
                      G(None, None),
                      C("y", "m"), G("a", "a", 20, 40), C("-", "y"), G("b", "b", 20, 40), C("gnd", "m"),
                      G("bb", "bb", 20, 40), C("-", "vdd"), G("ab", "ab", 20, 40), C("y", "m")],
                     {"a": 0, "b": 1, "ab": 2, "bb": 3, "y": 4, "m": 5})
    D["dff"] = Cell("dff", ["d", "clk", "q", "qb", "vdd", "gnd"],
                    [C("gnd", "vdd"), G("d", "d", 10, 40), C("a", "-"), G(None, "clk", 0, 40), C(None, "a"),
                     G(None, None),
                     C("b", None), G("a", None, 20, 0), C("-", "vdd"), G("clk", "clk", 20, 20), C("gnd", "b"),
                     G("clk", None, 20, 0), C("-", None), G("a", None, 20, 0), C("b", None),
                     G(None, None),
                     C("qb", "qb"), G("b", "b", 20, 40), C("-", "vdd"), G("clk", None, 20, 0), C("gnd", "vdd"),
                     G("qb", "qb", 20, 40), C("q", "q")],
                    {"a": 0, "b": 1, "clk": 2, "qb": 3, "d": 4, "q": 5})
    return D


if __name__ == "__main__":
    lib = cells()
    names = list(lib) if sys.argv[1:] == ["all"] else sys.argv[1:]
    ok = True
    for n in names:
        try:
            ok &= lib[n].build().run()
        except (AssertionError, ValueError) as e:
            print(f"{n:8s} GENERATOR ERROR: {e}")
            ok = False
    import json
    pf = os.path.join(OUT, "pins.json")
    allp = json.load(open(pf)) if os.path.exists(pf) else {}
    for n in names:
        c = lib[n]
        if hasattr(c, "W"):
            allp[f"L_{n}"] = {"W": c.W, "H": VRAIL[1], "ports": c.ports, "pins": c.pinfo}
    json.dump(allp, open(pf, "w"), indent=1)
    sys.exit(0 if ok else 1)
