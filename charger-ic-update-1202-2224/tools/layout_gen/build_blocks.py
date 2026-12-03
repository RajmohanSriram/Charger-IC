"""Build one KLayout cell per analog block from the xschem netlist.
Devices are generated (cp8d_mos) and placed in rows; routing is left to you.
Annotations (device names, pin letters) are on layer 100/0, ignored by DRC/LVS."""
import math, re, sys
sys.path.insert(0, "/home/claude/work")
import cp8d_mos as g
import klayout.db as db

NET = sys.argv[1] if len(sys.argv) > 1 else "/home/claude/net/out/chip_top.spice"
OUT = sys.argv[2] if len(sys.argv) > 2 else "/home/claude/work/charger_blocks.gds"
SKIP = {"IPPD00", "OTPD02", "ASPAD00", "SPAD00", "PVDD01", "PVSS01", "chip_top"}
ANN = (100, 0)
ROWMAX = 420.0
ROWGAP = 20.0


def num(v):
    v = v.strip().lower()
    m = re.match(r"([-+0-9.e]+)([a-z]*)", v)
    x = float(m.group(1)); s = m.group(2)
    mult = {"u": 1, "n": 1e-3, "m": 1e3, "p": 1e-6, "": 1e6}.get(s[:1], 1)
    return x * mult  # -> um


def parse(fn):
    lines, cur = [], ""
    for l in open(fn):
        l = l.rstrip("\n")
        if l.startswith("+"):
            cur += " " + l[1:]
        else:
            if cur: lines.append(cur)
            cur = l
    lines.append(cur)
    known = {}
    for l in lines:
        t = l.split()
        if t and t[0].lower() == ".subckt":
            known[t[1]] = dict(pins=t[2:], dev=[])
    blocks, b = {}, None
    for l in lines:
        t = l.split()
        if not t: continue
        if t[0].lower() == ".subckt":
            b = t[1]; blocks[b] = dict(pins=t[2:], dev=[])
        elif t[0].lower() == ".ends":
            b = None
        elif b and t[0][0] in "Mm":
            p = dict(re.findall(r"(\w+)=(\S+)", l))
            blocks[b]["dev"].append(dict(type="mos", name=t[0][1:], nodes=t[1:5],
                kind=t[5].lower(), W=num(p["W"]), L=num(p["L"]), m=int(float(p.get("m", 1)))))
        elif b and t[0][0] in "Xx" and len(t) > 3 and t[3] in ("RPP", "RNW"):
            p = dict(re.findall(r"(\w+)=(\S+)", l))
            blocks[b]["dev"].append(dict(type=t[3], name=t[0][1:], nodes=t[1:3],
                W=num(p["W"]), L=num(p["L"])))
        elif b and t[0][0] in "Xx" and t[-1] in known:
            blocks[b]["dev"].append(dict(type="sub", name=t[0], nodes=[x for x in t[1:-1] if "=" not in x], cell=t[-1],
                                         subpins=known[t[-1]]["pins"]))
        elif b and t[0][0] in "Dd":
            blocks[b]["dev"].append(dict(type="dio", name=t[0], nodes=t[1:3],
                area=float(t[4].split("=")[1])))
    return blocks


def label(ly, cell, text, x, y, size=1.0):
    cell.shapes(ly.layer(*ANN)).insert(db.DText(text, db.DTrans(x, y)))


def make_mos(ly, bname, d):
    Wt = d["W"] * d["m"]
    wmax = 24.0 if d["L"] > 26 else 30.0
    nf = max(1, math.ceil(Wt / wmax - 1e-9))
    Wf = g.snap(Wt / nf)
    c = g.mos(ly, f"{bname}__{d['name']}", d["kind"], Wf, d["L"], nf)
    for k, (x, y) in c.pins.items():
        label(ly, c, k, x, y)
    d["fing"] = f"{nf}x{Wf:g}"
    return c


def place_row(top, items, y0, gap, overlap=0.0):
    """items: list of cells; returns (new y, rows used). Wraps at ROWMAX."""
    ly = top.layout()
    x, rowh, y = 0.0, 0.0, y0
    for c in items:
        bb = c.dbbox()
        if x > 0 and x + bb.width() > ROWMAX:
            y -= rowh + ROWGAP; x, rowh = 0.0, 0.0
        top.insert(db.DCellInstArray(c.cell_index(), db.DTrans(x - bb.left, y - bb.top)))
        x += bb.width() + gap - overlap
        rowh = max(rowh, bb.height())
    return (y - rowh - ROWGAP) if items else y


def build_block(ly, bname, blk):
    top = ly.create_cell(bname)
    pn, piso, nn, res, dio = [], [], [], [], []
    for d in blk["dev"]:
        if d["type"] == "mos":
            c = make_mos(ly, bname, d)
            label(ly, c, f"{d['name']} W={d['W']*d['m']:g} L={d['L']:g} ({d['fing']})",
                  c.dbbox().left, c.dbbox().top + 1)
            bulk = d["nodes"][3].lower()
            key = (d["W"] * d["m"], d["L"])
            if d["kind"] == "p":
                (pn if bulk == "vdd" else piso).append((key, c))
            else:
                nn.append((key, c))
        elif d["type"] in ("RPP", "RNW"):
            f = g.res_rpp if d["type"] == "RPP" else g.res_rnw
            c = f(ly, f"{bname}__{d['name']}", d["W"], d["L"])
            for k, (x, y) in c.pins.items():
                label(ly, c, k, x, y)
            label(ly, c, f"{d['name']} {d['type']} W={d['W']:g} L={d['L']:g}",
                  c.dbbox().left, c.dbbox().top + 1)
            res.append(((d["type"], d["L"]), c))
        elif d["type"] == "dio":
            dio.append(d)
    if dio:
        # bandgap pair: 1 unit + 8 units, common centroid 3x3
        c = g.diode_array(ly, f"{bname}__diodes")
        label(ly, c, "diodes: centre=" + "/".join(x["name"] for x in dio if x["area"] == 1)
              + " ring=" + "/".join(x["name"] for x in dio if x["area"] != 1)
              + " ; cathode ring=VSS", c.dbbox().left, c.dbbox().top + 1)
        res.append((("D", 0), c))
    srt = lambda L: [c for _, c in sorted(L, key=lambda t: (-t[0][0] if isinstance(t[0][0], float) else 0, str(t[0])))]
    y = 0.0
    y = place_row(top, srt(pn), y, 0.0, overlap=2 * g.NW_REV)   # wells abut -> one VDD well
    y = place_row(top, srt(piso), y, 3.0)                       # separate wells (>=7um)
    y = place_row(top, srt(nn), y, 4.0)
    y = place_row(top, [c for _, c in sorted(res, key=lambda t: str(t[0]))], y, 6.0)
    label(ly, top, f"BLOCK {bname}  pins: {' '.join(blk['pins'])}", 0, 15)
    return top


if __name__ == "__main__":
    blocks = parse(NET)
    ly = g.new_layout()
    built = []
    for b, blk in blocks.items():
        if b in SKIP or not blk["dev"]: continue
        name = "afe_top_devices" if b == "charger_afe" else b
        built.append(build_block(ly, name, blk))
    ly.write(OUT)
    for c in built:
        bb = c.dbbox()
        print(f"{c.name:18s} {len([1 for _ in c.each_inst()]):3d} devices  {bb.width():7.1f} x {bb.height():7.1f} um  ({bb.area()/1e6:.3f} mm2)")
    print("total area", round(sum(c.dbbox().area() for c in built) / 1e6, 3), "mm2")
