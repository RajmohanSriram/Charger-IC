"""Assemble chip_top: SCL 3x3 mm frame with pads swapped per assignment, AFE in the
core, FSM (if available) in its reserved corner, pad connectors (metal2 -> via -> metal1).
Writes chip_unrouted.gds and returns the connector list for routing."""
import sys, math
import klayout.db as db

T = "/home/claude/pdk/x/SCL_CP8D_PDK_v1/analog_cp8d/Open_Source_SCL_0.8micron_PDK/Open_Source_SCL_0.8micron_PDK/open_source_scl_cp8d/open_pdks/scl_cp8d"
FRAME = "/home/claude/pdk/x/SCL_CP8D_PDK_v1/PadFrame_cp8d/Padframe_database/Padframe_database/pad_frame_gds/frame3mmx3mm.gds"
IOG = T + "/libs.ref/scl_io_lib/gds"
AFE_OFF = (310.0, 440.0)            # AFE cell origin in chip coordinates
FSM_BOX = db.DBox(1830, 1784, 2680, 2634)

# slot key = (side, index along side), net, pad cell
# sides: B bottom (x 350..2450), R right (y 350..2457), T top, L left
ASSIGN = {
    ("B", 350): ("cs_p", "SPAD00"),   ("B", 700): ("q1_g", "ASPAD00"),
    ("B", 1050): ("ycc", "ASPAD00"),  ("B", 1400): ("cs_n", "SPAD00"),
    ("B", 1750): ("temp", "SPAD00"),  ("B", 2100): ("fb", "SPAD00"),
    ("B", 2450): ("vref", "ASPAD00"), ("R", 350): ("q2_g", "ASPAD00"),
    ("T", 1050): ("CHG_EN", "OTPD02"), ("T", 1400): ("CMP_C10", "OTPD02"),
    ("T", 1750): ("CE_A", "IPPD00"),  ("T", 2100): ("CLK", "IPPD00"), ("T", 2450): ("RST_N", "IPPD00"),
    ("R", 2107): ("CHRG_N", "OTPD02"), ("R", 2457): ("STBY_N", "OTPD02"),
}
PAD_TERM = {}   # cell -> local terminal box on its inner edge (metal2)
CONN_SHAPES = {}


def slot_of(b):
    if b.bottom < 1: side, pos = "B", b.left
    elif b.top > 2999: side, pos = "T", b.left
    elif b.left < 1: side, pos = "L", b.bottom
    else: side, pos = "R", b.bottom
    k = min((350, 700, 1050, 1400, 1750, 2100, 2107, 2450, 2457), key=lambda k: abs(pos - k))
    return side, k


def load_pad(ly, name):
    c = ly.cell(name)
    if c is None:
        tmp = db.Layout(); tmp.read(f"{IOG}/{name}.gds")
        c = ly.create_cell(name); c.copy_tree(tmp.top_cell())
    if name not in PAD_TERM:
        # terminal = the metal2 polygon carrying the core-side label, cut at the inner edge (y=0)
        lab = {"ASPAD00": "PADIN", "SPAD00": "OUT1", "IPPD00": "OUT1", "OTPD02": "IN1",
               "PVDD01": "VDD", "PVSS01": "GROUND"}[name]
        lib = db.Layout(); lib.read(f"{IOG}/{name}.gds"); lc = lib.top_cell()
        m2 = db.Region(lc.begin_shapes_rec(lib.layer(10, 0))).merged()
        pt = [db.Point(s.text.x, s.text.y) for s in lc.shapes(lib.layer(10, 7)).each() if s.is_text() and s.text_string == lab][0]
        poly = [p for p in m2.each() if p.inside(pt)][0]
        edge = (db.Region(poly) & db.Region(db.DBox(-10, 0, 400, 1.0).to_itype(ly.dbu))).merged()
        best = max(edge.each(), key=lambda p: p.bbox().width()).bbox().to_dtype(ly.dbu)
        PAD_TERM[name] = db.DBox(best.left, 0, best.right, 1.0)
    return c


def build(fsm_gds=None, insert_conns=False):
    ly = db.Layout(); ly.read(FRAME)
    frame = ly.top_cell()
    chip = ly.create_cell("chip_top")
    chip.insert(db.DCellInstArray(frame.cell_index(), db.DTrans()))
    conns = []      # (net, chip-coord connector point, connector M1 pad DBox)
    # swap pads
    for inst in list(frame.each_inst()):
        cname = ly.cell(inst.cell_index).name
        if cname.startswith("OS_SCL"): continue
        b = inst.dbbox()
        key = slot_of(b)
        tr = inst.dcplx_trans
        if cname in ("PVDD01", "PVSS01"):
            net = "VDD" if cname == "PVDD01" else "vss"
            load_pad(ly, cname)
        elif key in ASSIGN:
            net, newc = ASSIGN[key]
            c = load_pad(ly, newc)
            inst.cell_index = c.cell_index()
            cname = newc
        else:
            continue
        load_pad(ly, cname)
        t = PAD_TERM[cname]
        # terminal edge segment (local y=0) in chip coords
        e = db.DEdge(t.left, 0, t.right, 0).transformed(tr)
        mid = db.DPoint((e.p1.x + e.p2.x) / 2, (e.p1.y + e.p2.y) / 2)
        horiz = abs(e.p1.y - e.p2.y) < 1e-6
        width = min(t.width(), 20.0 if net in ("VDD", "vss") else 4.0)
        # inward direction
        inward = {"B": (0, 1), "T": (0, -1), "L": (1, 0), "R": (-1, 0)}[key[0]]
        depth = 8.0
        cx = round((mid.x + inward[0] * depth) / 2) * 2
        cy = round((mid.y + inward[1] * depth) / 2) * 2
        # strip: centred on the terminal, overlapping 2 um into it, up to the connector
        if horiz:
            ya, yb = mid.y - 2 * inward[1], cy
            m2 = db.DBox(mid.x - width / 2, min(ya, yb), mid.x + width / 2, max(ya, yb))
            jog = db.DBox(min(mid.x - width / 2, cx - 1.25), cy - 1.25, max(mid.x + width / 2, cx + 1.25), cy + 1.25)
        else:
            xa, xb = mid.x - 2 * inward[0], cx
            m2 = db.DBox(min(xa, xb), mid.y - width / 2, max(xa, xb), mid.y + width / 2)
            jog = db.DBox(cx - 1.25, min(mid.y - width / 2, cy - 1.25), cx + 1.25, max(mid.y + width / 2, cy + 1.25))
        via = db.DBox(cx - 0.75, cy - 0.75, cx + 0.75, cy + 0.75)
        m2s = [jog, m2, db.DBox(cx - 1.25, cy - 1.25, cx + 1.25, cy + 1.25)]
        CONN_SHAPES[(key, cname)] = dict(m2=m2s, via=via)
        if insert_conns:
            for s_ in m2s: chip.shapes(ly.layer(10, 0)).insert(s_)
            chip.shapes(ly.layer(9, 0)).insert(via)
        pad = db.DBox(cx - 1.25, cy - 1.25, cx + 1.25, cy + 1.25)
        conns.append((net, (cx, cy), pad, key, cname))
    # AFE
    afe_l = db.Layout(); afe_l.read("/home/claude/work/charger_afe_routed.gds")
    afe = ly.create_cell("charger_afe"); afe.copy_tree(afe_l.cell("charger_afe"))
    ai = chip.insert(db.DCellInstArray(afe.cell_index(), db.DTrans(*AFE_OFF)))
    fsm_inst = None
    if fsm_gds:
        fl = db.Layout(); fl.read(fsm_gds)
        fc = ly.create_cell("charger_fsm"); fc.copy_tree(fl.top_cell())
        bb = fc.dbbox()
        fsm_inst = chip.insert(db.DCellInstArray(fc.cell_index(),
                    db.DTrans(FSM_BOX.left - bb.left, FSM_BOX.bottom - bb.bottom)))
    return ly, chip, conns, ai, fsm_inst


if __name__ == "__main__":
    ly, chip, conns, ai, fi = build(sys.argv[1] if len(sys.argv) > 1 else None, insert_conns=True)
    for c in conns: print(c[0], c[1], c[3], c[4])
    ly.write("/home/claude/work/chip_unrouted.gds")


FSM_NETS = {"clk": "CLK", "rst_n": "RST_N", "ce_a": "CE_A", "uvlo_ok_a": "net1", "vin_gt_bat_a": "net2",
            "bat_low_a": "net3", "bat_rech_a": "net4", "temp_hot_a": "net5", "temp_cold_a": "net6",
            "i_lt_c10_a": "CMP_C10", "chg_en": "CHG_EN", "sel_trk": "net7", "chrg_n": "CHRG_N", "stdby_n": "STBY_N"}


def fsm_conns(ly, fi):
    """connectors for the FSM pins (left edge metal1, bottom edge metal2) and power straps."""
    fc = ly.cell(fi.cell_index); tr = fi.dcplx_trans; dbu = ly.dbu
    out = []
    regs = {L: db.Region(fc.begin_shapes_rec(ly.layer(*L))).merged() for L in ((8, 0), (10, 0))}
    die = fc.dbbox()
    for L, LL in (((8, 0), (8, 7)), ((10, 0), (10, 7))):
        for s in fc.shapes(ly.layer(*LL)).each():
            if not s.is_text() or s.text_string not in FSM_NETS: continue
            net = FSM_NETS[s.text_string]
            if any(o[0] == net for o in out): continue          # chg_en/q2_on share a wire
            pt = db.Point(s.text.trans.disp.x, s.text.trans.disp.y)
            poly = [q for q in regs[L].each() if q.inside(pt)][0]
            if L == (8, 0):     # left edge, metal1
                seg = (db.Region(poly) & db.Region(db.DBox(die.left, die.bottom, die.left + 0.5, die.top).to_itype(ly.dbu))).bbox().to_dtype(dbu)
                y0 = (seg.bottom + seg.top) / 2; h = min(seg.height(), 4.0)
                a = tr * db.DPoint(die.left, y0)
                cx = round((a.x - 8) / 2) * 2; cy = round(a.y / 2) * 2
                s0 = tr * db.DPoint(die.left, seg.bottom); s1 = tr * db.DPoint(die.left, seg.top)
                m1 = [db.DBox(cx - 1.25, min(s0.y, s1.y), a.x, max(s0.y, s1.y)),
                      db.DBox(cx - 1.25, min(cy, a.y - h / 2) - 1.25 * 0, cx + 1.25, max(cy + 1.25, a.y + h / 2)),
                      db.DBox(cx - 1.25, cy - 1.25, cx + 1.25, cy + 1.25)]
                CONN_SHAPES[("FSM", net)] = dict(m1=m1, m2=[], via=None)
            else:               # bottom edge, metal2
                seg = (db.Region(poly) & db.Region(db.DBox(die.left, die.bottom, die.right, die.bottom + 0.5).to_itype(ly.dbu))).bbox().to_dtype(dbu)
                x0 = (seg.left + seg.right) / 2; w = min(seg.width(), 4.0)
                a = tr * db.DPoint(x0, die.bottom)
                cx = round(a.x / 2) * 2; cy = round((a.y - 8) / 2) * 2
                s0 = tr * db.DPoint(seg.left, die.bottom); s1 = tr * db.DPoint(seg.right, die.bottom)
                m2 = [db.DBox(min(s0.x, s1.x), cy, max(s0.x, s1.x), a.y),
                      db.DBox(min(cx - 1.25, s0.x, s1.x), cy - 1.25, max(cx + 1.25, s0.x, s1.x), cy + 1.25)]
                via = db.DBox(cx - 0.75, cy - 0.75, cx + 0.75, cy + 0.75)
                CONN_SHAPES[("FSM", net)] = dict(m1=[], m2=m2, via=via)
            out.append((net, (cx, cy), db.DBox(cx - 1.25, cy - 1.25, cx + 1.25, cy + 1.25), ("FSM", net), net))
    # power: metal2 straps from below the die up onto the metal1 rings (VDD outer, GROUND inner)
    for net, x1, ytop, vys in (("VDD", 600.0, 36.0, (14.0, 18.0, 22.0, 26.0, 30.0)),
                               ("vss", 640.0, 69.0, (47.0, 51.0, 55.0, 59.0, 63.0))):
        a = tr * db.DPoint(x1, die.bottom)
        cx = round((a.x + 5) / 2) * 2; cy = round((a.y - 8) / 2) * 2
        m2 = [db.DBox(a.x, cy - 1.25, a.x + 10, (tr * db.DPoint(x1, ytop)).y),
              db.DBox(cx - 1.25, cy - 1.25, cx + 1.25, cy + 1.25)]
        vias = []
        for vy in vys:
            for vx in (x1 + 2.5, x1 + 6.0):
                p = tr * db.DPoint(vx, vy)
                vias.append(db.DBox(p.x - 0.75, p.y - 0.75, p.x + 0.75, p.y + 0.75))
        vias.append(db.DBox(cx - 0.75, cy - 0.75, cx + 0.75, cy + 0.75))
        m1 = [db.DBox(cx - 1.25, cy - 1.25, cx + 1.25, cy + 1.25)]
        CONN_SHAPES[("FSM", net)] = dict(m1=m1, m2=m2, via=None, vias=vias)
        out.append((net, (cx, cy), db.DBox(cx - 1.25, cy - 1.25, cx + 1.25, cy + 1.25), ("FSM", net), net))
    return out
