#!/usr/bin/env python3
"""Stick diagrams of the leaf cells, drawn from the real MAGIC layouts (Sahej Goel, 2025112004).

  python3 report/scripts/gen_stick.py          (standard library only)

Reads layouts/cells/L_<cell>.mag (geometry) and L_<cell>.ext (transistor gate nets) and writes
report/tex/stick_cells.tex, a TikZ picture included by report/tex/main.tex. Every line in the
diagram comes from the .mag rectangles:
  diffusion rows  = union of n/p diffusion + transistor + diffusion-contact rects (green / brown line)
  poly gates      = polysilicon + transistor + poly-contact rects, merged per column (red line)
  metal1          = metal1 + contact + via rects, merged per column (blue line); rails drawn full width
  metal2          = metal2 + via rects, merged per track (purple line)
  contacts / vias = black X;  n-well = dashed outline
x is true to scale (λ); y is compressed (×SY) because only the vertical order matters in a stick diagram.
Internal nets (extracted as a_15_9# etc.) get their schematic names from the column description in
layouts/gen_cells.py, matched by x position. The script also prints, per cell, the gate order read from the
.ext transistors and the gate order found geometrically in the drawn sticks (poly crossing diffusion), and
stops if they differ.
"""
import os
import re
import sys
from collections import defaultdict

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
CELLS = os.path.join(ROOT, "layouts", "cells")
OUT = os.path.join(ROOT, "report", "tex", "stick_cells.tex")
sys.path.insert(0, os.path.join(ROOT, "layouts"))
import gen_cells  # noqa: E402  (column descriptions; nothing is generated on import)

ORDER = [("inv", "INV"), ("nand2", "NAND2"), ("nor2", "NOR2"), ("nand3", "NAND3"), ("xor2", "XOR2 (12T)"),
         ("dff", "TSPC DFF")]
ROWS = [["inv", "nand2", "nor2", "nand3"], ["xor2", "dff"]]
SY = 0.55                  # vertical compression
YN, YP = 14, 143           # diffusion stick heights (inside every NMOS / PMOS row of the template)
LEFT = 30                  # λ reserved left of each cell for labels
GAP = 22                   # λ between cells
ROWH = 158 * SY + 62       # row pitch in drawing units (cell + text below)


def parse_mag(cell):
    rects, labels, layer = defaultdict(list), [], None
    for line in open(os.path.join(CELLS, f"L_{cell}.mag")):
        line = line.strip()
        m = re.match(r"<< (\S+) >>", line)
        if m:
            layer = m.group(1)
            continue
        if line.startswith("rect "):
            rects[layer].append(tuple(int(v) for v in line.split()[1:5]))
        elif line.startswith("rlabel "):
            f = line.split()
            labels.append((f[1], int(f[2]), int(f[3]), int(f[4]), int(f[5]), f[7]))
    return rects, labels


def parse_ext(cell):
    fets = []
    for line in open(os.path.join(CELLS, f"L_{cell}.ext")):
        if line.startswith("fet "):
            f = line.split()
            fets.append((f[1], int(f[2]), int(f[3]), f[9].strip('"')))
    return fets


def names_from_generator(cell):
    """x of each gate column -> (nmos gate net, pmos gate net), same arithmetic as gen_cells.Cell.build."""
    cols = gen_cells.cells()[cell].cols
    x, out = 4, {}
    for c in cols:
        if c["t"] == "g":
            out[x] = (c["n"], c["p"])
        x += (gen_cells.CW if c["t"] == "c" else gen_cells.GW) + gen_cells.GAP
    return out, cols, gen_cells.cells()[cell].tracks


def union(iv):
    iv = sorted(iv)
    out = []
    for a, b in iv:
        if out and a <= out[-1][1] + 1:
            out[-1][1] = max(out[-1][1], b)
        else:
            out.append([a, b])
    return out


def cluster(rects, key):
    """group rects whose centre (along key axis) is within 3λ -> {centre: [rects]}"""
    groups = []
    for r in sorted(rects, key=key):
        c = key(r)
        if groups and abs(c - groups[-1][0]) <= 3:
            groups[-1][1].append(r)
        else:
            groups.append([c, [r]])
    return groups


def analyse(cell):
    R, labels = parse_mag(cell)
    W = max(r[2] for r in R["metal1"])
    gmap, cols, tracks = names_from_generator(cell)
    fets = parse_ext(cell)
    # .ext gate order, named via the generator columns (and checked against the extracted net names)
    ext = {"n": [], "p": []}
    for t, x, y, g in sorted(fets, key=lambda f: f[1]):
        row = "n" if t == "nfet" else "p"
        name = gmap[x][0 if row == "n" else 1]
        assert name is not None, f"{cell}: .ext {t} at x={x} has no generator column"
        if not g.startswith("a_"):
            assert g == name, f"{cell}: .ext gate {g} at x={x} but generator says {name}"
        ext[row].append((x, name))
    # diffusion segments
    diff = {}
    for row, layers, band in (("n", ("ndiffusion", "ntransistor", "ndcontact"), lambda r: r[3] <= 50),
                              ("p", ("pdiffusion", "ptransistor", "pdcontact"), lambda r: r[1] >= 100)):
        diff[row] = union([(r[0], r[2]) for L in layers for r in R[L] if band(r)])
    # poly: vertical strips (width <= 4) merged per column; wider rects are horizontal jogs
    poly_rects = R["polysilicon"] + R["ntransistor"] + R["ptransistor"] + R["polycontact"]
    vpoly = [r for r in poly_rects if r[2] - r[0] <= 4]
    hpoly = [r for r in poly_rects if r[2] - r[0] > 4]
    poly = []
    for c, rs in cluster(vpoly, key=lambda r: (r[0] + r[2]) / 2):
        for a, b in union([(r[1], r[3]) for r in rs]):
            poly.append((c, a, b))
    # stick gate order: poly column crossing a diffusion stick inside a diffusion segment
    stick = {"n": [], "p": []}
    for x, a, b in poly:
        for row, yd in (("n", YN), ("p", YP)):
            if a <= yd <= b and any(s <= x <= e for s, e in diff[row]):
                gx = int(round(x - 1))
                name = gmap.get(gx, (None, None))[0 if row == "n" else 1]
                stick[row].append((x, name))
    for row in stick:
        stick[row].sort()
    # metal1 verticals (contacts and vias included), rails excluded
    m1like = R["metal1"] + R["ndcontact"] + R["pdcontact"] + R["polycontact"] + R["m2contact"]
    m1 = []
    for c, rs in cluster([r for r in m1like if not (r[1] >= 152 or r[3] <= 6)], key=lambda r: (r[0] + r[2]) / 2):
        for a, b in union([(r[1], r[3]) for r in rs]):
            if b - a >= 3:
                m1.append((c, a, b))
    # metal2 tracks
    m2 = []
    for c, rs in cluster(R["metal2"] + R["m2contact"], key=lambda r: (r[1] + r[3]) / 2):
        for a, b in union([(r[0], r[2]) for r in rs]):
            m2.append((c, a, b))
    contacts = [((r[0] + r[2]) / 2, (r[1] + r[3]) / 2) for L in ("ndcontact", "pdcontact", "polycontact", "m2contact",
                                                                   "psubstratepcontact", "nsubstratencontact")
                for r in R[L]]
    nwell = R["nwell"][0]
    ports = {lab[5]: (lab[2] + lab[4]) / 2 for lab in labels if lab[0] == "metal2"}
    internal = {n: gen_cells.track_y(j) + 2.5 for n, j in tracks.items() if n not in ports}
    return dict(W=W, ext=ext, stick=stick, diff=diff, poly=poly, hpoly=hpoly, m1=m1, m2=m2, contacts=contacts,
                nwell=nwell, ports=ports, internal=internal)


def order_str(seq, diff):
    """gate names left to right, '|' where the diffusion stick is broken between two gates"""
    out, prev_seg = [], None
    for x, name in seq:
        seg = next(i for i, (s, e) in enumerate(diff) if s <= x <= e)
        if prev_seg is not None and seg != prev_seg:
            out.append("|")
        out.append(name)
        prev_seg = seg
    return out


def tex_name(n):
    return {"clk": "clk"}.get(n, n).replace("_", r"\_")


def draw(cell, title, letter, d, ox, oy):
    X = lambda x: ox + x
    Y = lambda y: oy + y * SY
    s = []
    n = d["nwell"]
    s.append(rf"\draw[well] ({X(n[0])},{Y(n[1])}) rectangle ({X(n[2])},{Y(n[3])});")
    for row, yd, sty in (("n", YN, "ndiff"), ("p", YP, "pdiff")):
        for a, b in d["diff"][row]:
            s.append(rf"\draw[{sty}] ({X(a)},{Y(yd)}) -- ({X(b)},{Y(yd)});")
    for c, a, b in d["m2"]:
        s.append(rf"\draw[mtwo] ({X(a)},{Y(c)}) -- ({X(b)},{Y(c)});")
    for c, a, b in d["m1"]:
        s.append(rf"\draw[mone] ({X(c)},{Y(a)}) -- ({X(c)},{Y(b)});")
    for yr in (3, 155):
        s.append(rf"\draw[rail] ({X(0)},{Y(yr)}) -- ({X(d['W'])},{Y(yr)});")
    for x, a, b in d["poly"]:
        s.append(rf"\draw[poly] ({X(x)},{Y(a)}) -- ({X(x)},{Y(b)});")
    for r in d["hpoly"]:
        yc = (r[1] + r[3]) / 2
        s.append(rf"\draw[poly] ({X(r[0])},{Y(yc)}) -- ({X(r[2])},{Y(yc)});")
    for x, y in d["contacts"]:
        s.append(rf"\node[cx] at ({X(x)},{Y(y)}) {{}};")
    s.append(rf"\node[lab,anchor=east] at ({X(-5)},{Y(155)}) {{VDD}};")
    s.append(rf"\node[lab,anchor=east] at ({X(-5)},{Y(3)}) {{GND}};")
    for name, y in d["ports"].items():
        s.append(rf"\node[plab,anchor=east] at ({X(-5)},{Y(y)}) {{{tex_name(name)}}};")
    for name, y in d["internal"].items():
        s.append(rf"\node[ilab,anchor=west] at ({X(d['W'] + 5)},{Y(y)}) {{{tex_name(name)}}};")
    # gate names under the GND rail (NMOS gates, plus PMOS-only gates)
    done = set()
    for row in ("n", "p"):
        for x, name in d["stick"][row]:
            if round(x) in done:
                continue
            done.add(round(x))
            s.append(rf"\node[glab] at ({X(x)},{Y(-9)}) {{{tex_name(name)}}};")
    no = order_str(d["stick"]["n"], d["diff"]["n"])
    po = order_str(d["stick"]["p"], d["diff"]["p"])
    fmt = lambda seq: r"\,$\to$\,".join(tex_name(t) for t in seq).replace(r"\,$\to$\,|\,$\to$\,", r"\,$\|$\,")
    if no == po:
        euler = r"Euler path: " + fmt(no)
    else:
        euler = r"Euler: N " + fmt(no) + r"; P " + fmt(po)
    cx = X(d["W"] / 2)
    s.append(rf"\node[title] at ({cx},{Y(-24)}) {{({letter}) {title}}};")
    s.append(rf"\node[euler] at ({cx},{Y(-24) - 6.5}) {{{euler}}};")
    return s, no, po


def main():
    data = {c: analyse(c) for c, _ in ORDER}
    titles = dict(ORDER)
    letters = {c: "abcdef"[i] for i, (c, _) in enumerate(ORDER)}
    body, ok = [], True
    print(f"{'cell':6s} | {'row':3s} | gate order from .mag/.ext (left to right) | gate order in the stick diagram")
    for r, row in enumerate(ROWS):
        widths = [LEFT + data[c]["W"] + GAP for c in row]
        ox = (480 - sum(widths)) / 2
        for c in row:
            ox += LEFT
            d = data[c]
            s, no, po = draw(c, titles[c], letters[c], d, ox, -r * ROWH)
            body += s
            ox += d["W"] + GAP
            for rw in ("n", "p"):
                e = [n for _, n in d["ext"][rw]]
                st = [n for _, n in d["stick"][rw]]
                ok &= e == st
                print(f"{c:6s} | {rw.upper()}   | {' '.join(e):42s} | {' '.join(st)}"
                      f"{'' if e == st else '   <-- MISMATCH'}")
    head = r"""% generated by report/scripts/gen_stick.py from layouts/cells/L_*.mag and L_*.ext; do not edit by hand
\begin{tikzpicture}[x=0.37mm,y=0.37mm,
  ndiff/.style={draw=green!60!black,line width=2.2pt},
  pdiff/.style={draw=brown!70!yellow,line width=2.2pt},
  poly/.style={draw=red!85!black,line width=1.1pt},
  mone/.style={draw=blue!80!black,line width=0.9pt},
  rail/.style={draw=blue!80!black,line width=2.4pt},
  mtwo/.style={draw=violet!80!black,line width=0.8pt},
  well/.style={draw=black!70,dashed,line width=0.5pt},
  cx/.style={cross out,draw=black,line width=0.55pt,inner sep=0pt,minimum size=3.2pt},
  lab/.style={font=\fontsize{5.5}{6}\selectfont,inner sep=1pt},
  plab/.style={font=\fontsize{5.5}{6}\selectfont\itshape,text=violet!80!black,inner sep=1pt},
  ilab/.style={font=\fontsize{5}{6}\selectfont\itshape,text=violet!60,inner sep=1pt},
  glab/.style={font=\fontsize{5}{6}\selectfont,text=red!75!black,inner sep=0pt},
  title/.style={font=\fontsize{7}{8}\selectfont\bfseries},
  euler/.style={font=\fontsize{6}{7}\selectfont}]
"""
    open(OUT, "w").write(head + "\n".join(body) + "\n\\end{tikzpicture}\n")
    print("wrote", OUT, "| all gate orders match" if ok else "| MISMATCH")
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
