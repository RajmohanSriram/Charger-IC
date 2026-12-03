"""Single-pass chip routing: pads + FSM + every analog block (flattened AFE level)."""
import sys, time; sys.argv = ['x']; sys.path.insert(0, '/home/claude/work')
import autoroute_top as a, klayout.db as db
from build_blocks import parse
import build_chip as bc
a.G = 2.0; a.SHRINK = 0.2
allb = parse("/home/claude/net/out/chip_top.spice")
xafe = [d for d in allb["chip_top"]["dev"] if d["type"] == "sub" and d["cell"] == "charger_afe"][0]
apins = allb["charger_afe"]["pins"]
amap = {p.lower(): n for p, n in zip(apins, xafe["nodes"])}
def tr_net(n):
    n0 = n.lower()
    if n0 in ("vdd",): return "VDD"
    if n0 in ("vss", "gnd"): return "vss"
    return amap.get(n0, "a_" + n0)
asubs = [d for d in allb["charger_afe"]["dev"] if d["type"] == "sub"]

def build_all():
    ly, chip, conns, ai, fi = bc.build("/home/claude/work/fsm.gds")
    # replace the AFE instance by its blocks placed directly in chip_top
    ai.delete()
    ns = {}; exec(open("/home/claude/work/place_afe.py").read().replace('ly.read("afe_work.gds")', 'ly.read("/home/claude/work/afe_work.gds")').replace('ly.write("afe_placed.gds")', ''), ns)
    src = ns["ly"]; afe = src.cell("charger_afe")
    names = {}
    for inst in afe.each_inst():
        cn = src.cell(inst.cell_index).name
        if ly.cell(cn) is None:
            c = ly.create_cell(cn); c.copy_tree(src.cell(cn))
        t = db.DCplxTrans(*bc.AFE_OFF) * inst.dcplx_trans
        ni = chip.insert(db.DCellInstArray(ly.cell(cn).cell_index(), t))
        ni.set_property("name", inst.property("name"))
    fconns = bc.fsm_conns(ly, fi)
    return ly, chip, conns + fconns, fi

def run(first):
    global ly, chip, r
    ly, chip, conns, fi = build_all()
    devs = []
    for d in asubs:
        devs.append(dict(type="sub", name=d["name"], cell=d["cell"], subpins=d["subpins"], nodes=[tr_net(n) for n in d["nodes"]]))
    dp = [s.text_string for s in ly.cell("afe_dev").shapes(ly.layer(8, 7)).each() if s.is_text()]
    devs.append(dict(type="sub", name="XDEV", cell="afe_dev", subpins=dp, nodes=[tr_net(n) for n in dp]))
    r = a.Router(ly, chip, dict(pins=[], dev=devs))
    r.obst[2] += db.Region(ly.cell("frame3mmx3mm").begin_shapes_rec(ly.layer(10, 0)))
    conns = [c for c in conns if c[3] not in {("L", 1750), ("R", 1750)}]
    for net, (cx, cy), pad, key, cname in conns:
        n = a.norm(net)
        cs = bc.CONN_SHAPES[key if key[0] == "FSM" else (key, cname)]
        m2 = db.Region()
        for s in cs["m2"]: m2.insert(s.to_itype(ly.dbu))
        for v in ([cs["via"]] if cs.get("via") else []) + cs.get("vias", []):
            r.vias.insert(v.to_itype(ly.dbu)); r.out["via"].append(v)
        if not m2.is_empty(): r.out[2].append((n, m2))
        m1 = db.Region(pad.to_itype(ly.dbu))
        for s in cs.get("m1", []): m1.insert(s.to_itype(ly.dbu))
        m1.merge(); r.add_group(n, m1); r.out[1].append((n, m1))
    r.setup_grid()
    for (n, m2) in r.out[2]: r.mark(n, 2, m2)
    core = db.DBox(305, 305, 2695, 2695)
    i1, j1 = r.ij(core.left, core.bottom); i2, j2 = r.ij(core.right, core.top)
    for L in (1, 2):
        for arr in (r.hardW[L], r.hardP[L]):
            arr[:i1 + 2, :] = True; arr[i2 - 1:, :] = True; arr[:, :j1 + 2] = True; arr[:, j2 - 1:] = True
    kb = fi.dbbox(); ka, kb_, kc, kd = *r.ij(kb.left, kb.bottom), *r.ij(kb.right, kb.top)
    for L in (1, 2):
        r.hardW[L][ka:kc, kb_:kd] = True; r.hardP[L][ka:kc, kb_:kd] = True
    for net, (cx, cy), pad, key, cname in conns:
        i, j = r.ij(cx, cy); r.hardW[1][i - 2:i + 3, j - 2:j + 3] = False
    def span(n):
        b = db.Region()
        for g in r.groups[n]: b += g
        bb = b.bbox(); return bb.width() + bb.height()
    rest = sorted([n for n in r.nets if n not in first], key=lambda n: (-len(r.groups[n]), span(n)))
    failed = []
    for n in [x for x in first if x in r.nets] + rest:
        if len(r.groups[n]) < 2: print(n, "single"); continue
        t1 = time.time(); ok = r.route_net(n)
        print(n, "ok" if ok else "FAILED", "%.0fs" % (time.time() - t1), flush=True)
        if not ok: failed.append(n)
    return failed

first = []
for att in range(4):
    failed = run(first)
    print("attempt", att, "failed", failed, flush=True)
    if not failed: break
    first = failed + [x for x in first if x not in failed]
r.write(chip, [])
ly.write("/home/claude/work/chip_full.gds")
print("failed", failed)
