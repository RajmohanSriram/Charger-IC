"""
SCL CP8D (0.8 um) MOSFET + tap cell generator for KLayout.

Usage (inside KLayout: Macros > Macro Development > Python, or klayout -b -r):
    import cp8d_mos as g
    ly = g.new_layout()
    g.mos(ly, "M1_sense", kind="n", W=10, L=2, nf=2)
    ly.write("devices.gds")

All dimensions in um. W is the width PER FINGER (total W = W*nf).
Cell layout (gates vertical):
    D strap (metal1) on top, gate poly bar + gate contact on the left,
    S strap (metal1) at the bottom. Odd columns = D, even columns = S.
"""
import math
try:
    import klayout.db as db
except ImportError:  # inside the KLayout GUI
    import pya as db

# ---- layers (from scl_cp8d.lyp) ----
L_NWELL, L_DIFF, L_NWREV, L_POLY = (1, 0), (2, 0), (3, 0), (4, 0)
L_BORONREV, L_BORON, L_CONT, L_M1 = (5, 0), (6, 0), (7, 0), (8, 0)
L_VIA, L_M2, L_M1LBL, L_M2LBL = (9, 0), (10, 0), (8, 7), (10, 7)

# ---- rules (from cp8d_drc.drc) ----
CO = 1.2          # contact exact size
CO_SP = 1.0       # contact spacing
DIFF_CO = 0.7     # diffusion enclosure of contact
POLY_CO = 0.5     # poly enclosure of contact
M1_CO = 0.4       # metal1 enclosure of contact
CO_GATE = 1.0     # diff contact to gate
M1_SP = 1.2
POLY_ENDCAP = 1.0
NW_ENC_P = 3.0    # nwell enclosure of pdiff
NW_REV = 2.0      # nwell_rev = nwell grown 2um
B_ENC = 0.7       # boron enclosure of diffusion
STRAP = 2.0       # metal strap height
GRID = 0.005


def snap(v):
    return round(v / GRID) * GRID


def new_layout():
    ly = db.Layout()
    ly.dbu = 0.001
    return ly


def _box(ly, cell, layer, x1, y1, x2, y2):
    li = ly.layer(*layer)
    xa, ya = snap(min(x1, x2)), snap(min(y1, y2))
    w, h = snap(abs(x2 - x1)), snap(abs(y2 - y1))   # keep exact sizes on grid
    cell.shapes(li).insert(db.DBox(xa, ya, xa + w, ya + h))


def _co_column(ly, c, cx, y1, y2):
    """Contacts centred at x=cx, filling y1..y2 (the contactable span)."""
    span = y2 - y1
    n = max(1, int(math.floor((span - CO) / (CO + CO_SP))) + 1)
    used = n * CO + (n - 1) * CO_SP
    y = snap(y1 + (span - used) / 2)
    ys = []
    for _ in range(n):
        _box(ly, c, L_CONT, cx - CO / 2, y, cx + CO / 2, y + CO)
        ys.append(y)
        y += CO + CO_SP
    return ys[0], ys[-1] + CO


def mos(ly, name, kind="n", W=4.0, L=0.8, nf=1, straps=True, bulk_tap=True):
    """Generate one transistor cell. Returns the cell."""
    assert kind in ("n", "p")
    assert L >= 0.8 and W >= 2.0 and W * L >= 1.6, "below CP8D minimums"
    c = ly.create_cell(name)
    dog = W < CO + 2 * DIFF_CO          # too narrow for a contact -> dogbone
    Wc = max(W, CO + 2 * DIFF_CO)       # diffusion height at contact columns
    gap = CO_GATE + (0.2 if dog else 0)  # contact-to-gate (0.5 poly-diff rule)
    end = DIFF_CO + CO + gap            # S/D length at the two ends
    mid = gap + CO + gap                # S/D length between two gates

    # x positions
    xs_gate, xs_co = [], []
    x = 0.0
    xs_co.append(DIFF_CO + CO / 2)
    x = end
    for i in range(nf):
        xs_gate.append(x)
        x += L
        if i < nf - 1:
            xs_co.append(x + gap + CO / 2)
            x += mid
    xs_co.append(x + gap + CO / 2)
    xr = x + end
    yb, yt = 0.0, W

    # diffusion (+ dogbone pads)
    _box(ly, c, L_DIFF, 0, yb, xr, yt)
    cy1, cy2 = (yb + DIFF_CO, yt - DIFF_CO)
    if dog:
        ym = (yb + yt) / 2
        cy1, cy2 = ym - CO / 2, ym + CO / 2
        for cx in xs_co:
            _box(ly, c, L_DIFF, cx - CO / 2 - DIFF_CO, ym - Wc / 2,
                 cx + CO / 2 + DIFF_CO, ym + Wc / 2)
    dyb = min(yb, (yb + yt) / 2 - Wc / 2)
    dyt = max(yt, (yb + yt) / 2 + Wc / 2)

    # gates + poly bar on top + gate contact on the left
    bar_y1 = dyt + 1.0
    bar_y2 = bar_y1 + CO + 2 * POLY_CO
    for xg in xs_gate:
        _box(ly, c, L_POLY, xg, dyb - POLY_ENDCAP, xg + L, bar_y2)
    gx2 = -0.6                              # gate pad right edge (left of diff)
    gx1 = gx2 - (CO + 2 * POLY_CO)
    _box(ly, c, L_POLY, gx1, bar_y1, xs_gate[-1] + L, bar_y2)
    gcx = (gx1 + gx2) / 2
    gcy = (bar_y1 + bar_y2) / 2
    _box(ly, c, L_CONT, gcx - CO / 2, gcy - CO / 2, gcx + CO / 2, gcy + CO / 2)
    _box(ly, c, L_M1, gcx - CO / 2 - M1_CO, gcy - CO / 2 - M1_CO,
         gcx + CO / 2 + M1_CO, gcy + CO / 2 + M1_CO)
    g_m1_top = gcy + CO / 2 + M1_CO

    # S/D contacts + metal1 columns + straps
    d_strap_y1 = g_m1_top + M1_SP + 0.1
    s_strap_y2 = dyb - 1.0
    pins = {"G": (gcx, gcy)}
    for i, cx in enumerate(xs_co):
        c1, c2 = _co_column(ly, c, cx, cy1, cy2)
        m_y1, m_y2 = c1 - M1_CO, c2 + M1_CO
        is_d = (i % 2 == 1)
        if straps:
            if is_d:
                m_y2 = d_strap_y1 + STRAP
            else:
                m_y1 = s_strap_y2 - STRAP
        _box(ly, c, L_M1, cx - CO / 2 - M1_CO, m_y1, cx + CO / 2 + M1_CO, m_y2)
    if straps:
        d = [x for i, x in enumerate(xs_co) if i % 2 == 1]
        s = [x for i, x in enumerate(xs_co) if i % 2 == 0]
        hw = CO / 2 + M1_CO
        _box(ly, c, L_M1, d[0] - hw, d_strap_y1, d[-1] + hw, d_strap_y1 + STRAP)
        _box(ly, c, L_M1, s[0] - hw, s_strap_y2 - STRAP, s[-1] + hw, s_strap_y2)
        pins["D"] = ((d[0] + d[-1]) / 2, d_strap_y1 + STRAP / 2)
        pins["S"] = ((s[0] + s[-1]) / 2, s_strap_y2 - STRAP / 2)

    # bulk tap row under the S strap (p+ for NMOS -> VSS, n+ for PMOS -> well)
    if bulk_tap:
        s_bot = (s_strap_y2 - STRAP) if straps else (cy1 - M1_CO)
        t_m1_top = s_bot - M1_SP - 0.1
        t_co_y2 = t_m1_top - M1_CO
        t_co_y1 = t_co_y2 - CO
        t_d_y1, t_d_y2 = t_co_y1 - DIFF_CO, t_co_y2 + DIFF_CO
        tx1, tx2 = gx1, xr
        _box(ly, c, L_DIFF, tx1, t_d_y1, tx2, t_d_y2)
        n = max(1, int(math.floor((tx2 - tx1 - 2 * DIFF_CO - CO) / (CO + CO_SP))) + 1)
        used = n * CO + (n - 1) * CO_SP
        x = snap(tx1 + (tx2 - tx1 - used) / 2)
        x0 = x
        for _ in range(n):
            _box(ly, c, L_CONT, x, t_co_y1, x + CO, t_co_y2)
            x += CO + CO_SP
        _box(ly, c, L_M1, x0 - M1_CO, t_co_y1 - M1_CO, x0 + used + M1_CO, t_m1_top)
        pins["B"] = ((tx1 + tx2) / 2, (t_co_y1 + t_co_y2) / 2)
        if kind == "n":
            for lay in (L_BORON, L_BORONREV):
                _box(ly, c, lay, tx1 - B_ENC, t_d_y1 - B_ENC, tx2 + B_ENC,
                     max(t_d_y2 + B_ENC, t_d_y1 - B_ENC + 3.4))
        dyb_well = t_d_y1 - 1.0
    else:
        dyb_well = dyb - NW_ENC_P

    # implants / wells
    if kind == "p":
        _box(ly, c, L_BORON, -B_ENC, dyb - B_ENC, xr + B_ENC, dyt + B_ENC)
        _box(ly, c, L_BORONREV, -B_ENC, dyb - B_ENC, xr + B_ENC, dyt + B_ENC)
        wx1 = min(-NW_ENC_P, gx1 - 1.0)
        _box(ly, c, L_NWELL, wx1, dyb_well, xr + NW_ENC_P, dyt + NW_ENC_P)
        _box(ly, c, L_NWREV, wx1 - NW_REV, dyb_well - NW_REV,
             xr + NW_ENC_P + NW_REV, dyt + NW_ENC_P + NW_REV)
    c.pins = pins
    return c


def tap(ly, name, kind="p", length=10.0):
    """Horizontal substrate tap (kind='p', for NMOS areas -> VSS) or
    n-well tap (kind='n', for PMOS areas -> VDD/source). Contact row in M1."""
    c = ly.create_cell(name)
    h = CO + 2 * DIFF_CO
    length = max(length, h)
    _box(ly, c, L_DIFF, 0, 0, length, h)
    n = max(1, int(math.floor((length - 2 * DIFF_CO - CO) / (CO + CO_SP))) + 1)
    used = n * CO + (n - 1) * CO_SP
    x = snap((length - used) / 2)
    for _ in range(n):
        _box(ly, c, L_CONT, x, DIFF_CO, x + CO, DIFF_CO + CO)
        x += CO + CO_SP
    _box(ly, c, L_M1, (length - used) / 2 - M1_CO, DIFF_CO - M1_CO,
         (length + used) / 2 + M1_CO, DIFF_CO + CO + M1_CO)
    # boron must be >= 3.4 wide
    bx = max(0, (3.4 - (length + 2 * B_ENC)) / 2)
    by = max(0, (3.4 - (h + 2 * B_ENC)) / 2)
    if kind == "p":
        for lay in (L_BORON, L_BORONREV):
            _box(ly, c, lay, -B_ENC - bx, -B_ENC - by, length + B_ENC + bx, h + B_ENC + by)
    else:
        e = 1.0
        _box(ly, c, L_NWELL, -e, -e - 0.6, length + e, h + e + 0.6)
        _box(ly, c, L_NWREV, -e - NW_REV, -e - 0.6 - NW_REV,
             length + e + NW_REV, h + e + 0.6 + NW_REV)
    return c


if __name__ == "__main__":
    # self-test: a spread of devices on one sheet, each with its own tap
    ly = new_layout()
    top = ly.create_cell("TEST")
    tests = [("n", 2.0, 0.8, 1), ("n", 2.4, 0.8, 1), ("n", 4.0, 0.8, 1),
             ("n", 10, 2, 4), ("n", 20, 4, 3), ("p", 2.0, 0.8, 1),
             ("p", 6, 1.6, 2), ("p", 20, 2, 4), ("p", 30, 0.8, 5)]
    y = 0
    for i, (k, W, L, nf) in enumerate(tests):
        m = mos(ly, f"{k}_W{W}_L{L}_nf{nf}".replace(".", "p"), k, W, L, nf)
        bb = m.dbbox()
        top.insert(db.DCellInstArray(m.cell_index(), db.DTrans(0, y - bb.bottom)))
        y += bb.height() + 30
    ly.write("/home/claude/work/selftest.gds")
    print("wrote selftest.gds")


# ---------------------------------------------------------------- resistors
L_RES, L_RESPIN, L_PDIODE = (35, 0), (36, 0), (37, 0)
L_PPOLYRES = (44, 0)


def _seg_count(Ltot, pitch, lmin=20.0, lmax=300.0):
    """Pick a segment count so the resistor comes out roughly square."""
    lseg = max(lmin, min(lmax, math.sqrt(Ltot * pitch)))
    n = max(1, int(round(Ltot / lseg)))
    return n, Ltot / n


def res_rpp(ly, name, W=2.0, L=100.0, nseg=None):
    """P+ poly resistor (RPP, 28 ohm/sq) as a serpentine of straight strips
    joined by metal1 jumpers. Each strip extracts as one RPP; LVS merges the
    series chain. Pins: 'A' (strip 0 bottom) and 'B' (last strip end)."""
    c = ly.create_cell(name)
    hw = max(W, CO + 2 * POLY_CO)          # head width (contact needs 2.2)
    hl = CO + 2 * POLY_CO                  # head length
    pitch = hw + 1.6
    n, ls = (nseg, L / nseg) if nseg else _seg_count(L, pitch)
    ls = snap(ls)
    m1w = CO + 2 * M1_CO
    for i in range(n):
        x0 = i * pitch
        bx = x0 + (hw - W) / 2
        _box(ly, c, L_POLY, bx, 0, bx + W, ls)                   # body
        for lay in (L_RES, L_PPOLYRES):
            _box(ly, c, lay, bx, 0, bx + W, ls)
        for yb in (-hl, ls):                                    # heads
            _box(ly, c, L_POLY, x0, yb, x0 + hw, yb + hl)
            _box(ly, c, L_RESPIN, x0, yb, x0 + hw, yb + hl)
            cx, cy = x0 + hw / 2, yb + hl / 2
            _box(ly, c, L_CONT, cx - CO / 2, cy - CO / 2, cx + CO / 2, cy + CO / 2)
            _box(ly, c, L_M1, cx - m1w / 2, cy - m1w / 2, cx + m1w / 2, cy + m1w / 2)
        # jumper to the next strip: top for even i, bottom for odd i
        if i < n - 1:
            cy = (ls + hl / 2) if i % 2 == 0 else (-hl / 2)
            _box(ly, c, L_M1, x0 + hw / 2 - m1w / 2, cy - m1w / 2,
                 x0 + pitch + hw / 2 + m1w / 2, cy + m1w / 2)
    xr = (n - 1) * pitch + hw
    for lay in (L_BORON, L_BORONREV):
        _box(ly, c, lay, -1.0, -hl - 1.0, xr + 1.0, ls + hl + 1.0)
    endy = (ls + hl / 2) if (n - 1) % 2 == 0 else (-hl / 2)
    c.pins = {"A": (hw / 2, -hl / 2), "B": ((n - 1) * pitch + hw / 2, endy)}
    c.info = dict(nseg=n, lseg=ls, R=28 * n * ls / W)
    return c


def res_rnw(ly, name, W=10.0, L=100.0, nseg=None):
    """N-well resistor (RNW, 1000 ohm/sq): straight n-well strips (7 um apart)
    with n+ contact heads, joined by metal1 jumpers."""
    c = ly.create_cell(name)
    hl = 2.0 + CO + 2 * DIFF_CO + 1.0       # head: well margin + n+ contact strip
    pitch = W + 7.0
    n, ls = (nseg, L / nseg) if nseg else _seg_count(L, pitch, lmin=30)
    ls = snap(ls)
    m1h = CO + 2 * M1_CO
    for i in range(n):
        x0 = i * pitch
        _box(ly, c, L_NWELL, x0, -hl, x0 + W, ls + hl)
        _box(ly, c, L_RES, x0, 0, x0 + W, ls)
        for yb, ye in ((-hl, 0), (ls, ls + hl)):
            _box(ly, c, L_RESPIN, x0, yb, x0 + W, ye)
            dy1 = (yb + 1.0) if yb >= 0 else (yb + 2.0)
            dy2 = dy1 + CO + 2 * DIFF_CO
            _box(ly, c, L_DIFF, x0 + 1.0, dy1, x0 + W - 1.0, dy2)
            k = max(1, int((W - 2.0 - 2 * DIFF_CO - CO) // (CO + CO_SP)) + 1)
            used = k * CO + (k - 1) * CO_SP
            cx0 = snap(x0 + (W - used) / 2)
            for j in range(k):
                xx = cx0 + j * (CO + CO_SP)
                _box(ly, c, L_CONT, xx, dy1 + DIFF_CO, xx + CO, dy1 + DIFF_CO + CO)
            _box(ly, c, L_M1, cx0 - M1_CO, dy1 + DIFF_CO - M1_CO,
                 cx0 + used + M1_CO, dy1 + DIFF_CO + CO + M1_CO)
            if i < n - 1 and ((yb >= 0) == (i % 2 == 0)):
                _box(ly, c, L_M1, cx0 - M1_CO, dy1 + DIFF_CO - M1_CO,
                     cx0 + pitch + used + M1_CO, dy1 + DIFF_CO + CO + M1_CO)
    # nwell_rev = nwell grown by 2 um (merged)
    nw = db.Region(c.begin_shapes_rec(ly.layer(*L_NWELL))).merged()
    c.shapes(ly.layer(*L_NWREV)).insert(nw.sized(int(NW_REV / ly.dbu)))
    yb_ = -hl + 2.0 + DIFF_CO + CO / 2
    yt_ = ls + 1.0 + DIFF_CO + CO / 2
    c.pins = {"A": (W / 2, yb_), "B": ((n - 1) * pitch + W / 2, yt_ if (n - 1) % 2 == 0 else yb_)}
    c.info = dict(nseg=n, lseg=ls, R=1000 * n * ls / W)
    return c


# ---------------------------------------------------------------- diodes
def diode_array(ly, name, unit=10.0, pattern=("BBB", "BAB", "BBB"), gap=7.0):
    """p+/n-well diodes (dpdiffnwell) in one shared n-well (cathode).
    pattern letters = anode groups (A = 1 unit centre, B = 8 around it).
    Anode plates labelled with their letter (layer 100), cathode n+ ring with
    metal1 pads at the 4 corners labelled K (ring sides left free for routing)."""
    c = ly.create_cell(name)
    ann = ly.layer(100, 0)
    rows, cols = len(pattern), len(pattern[0])
    p = unit + gap
    for r in range(rows):
        for q in range(cols):
            x, y = q * p, (rows - 1 - r) * p
            _box(ly, c, L_DIFF, x, y, x + unit, y + unit)
            _box(ly, c, L_PDIODE, x, y, x + unit, y + unit)
            k = int((unit - 2 * DIFF_CO - CO) // (CO + CO_SP)) + 1
            used = k * CO + (k - 1) * CO_SP
            o = snap((unit - used) / 2)
            for i in range(k):
                for j in range(k):
                    xx, yy = x + o + i * (CO + CO_SP), y + o + j * (CO + CO_SP)
                    _box(ly, c, L_CONT, xx, yy, xx + CO, yy + CO)
            _box(ly, c, L_M1, x + o - M1_CO, y + o - M1_CO,
                 x + o + used + M1_CO, y + o + used + M1_CO)
            c.shapes(ann).insert(db.DText(pattern[r][q], db.DTrans(x + unit / 2, y + unit / 2)))
    W, H = cols * p - gap, rows * p - gap
    for lay in (L_BORON, L_BORONREV):
        _box(ly, c, lay, -B_ENC, -B_ENC, W + B_ENC, H + B_ENC)
    ri = B_ENC + 0.7 + 0.3
    rw = CO + 2 * DIFF_CO
    x1, y1, x2, y2 = -ri - rw, -ri - rw, W + ri + rw, H + ri + rw
    for bx in ((x1, y1, x2, y1 + rw), (x1, y2 - rw, x2, y2),
               (x1, y1, x1 + rw, y2), (x2 - rw, y1, x2, y2)):
        _box(ly, c, L_DIFF, *bx)
    for (cx, cy) in ((x1, y1), (x2 - rw, y1), (x1, y2 - rw), (x2 - rw, y2 - rw)):
        _box(ly, c, L_CONT, cx + DIFF_CO, cy + DIFF_CO, cx + DIFF_CO + CO, cy + DIFF_CO + CO)
        _box(ly, c, L_M1, cx + DIFF_CO - M1_CO, cy + DIFF_CO - M1_CO,
             cx + DIFF_CO + CO + M1_CO, cy + DIFF_CO + CO + M1_CO)
        c.shapes(ann).insert(db.DText("K", db.DTrans(cx + rw / 2, cy + rw / 2)))
    _box(ly, c, L_NWELL, x1 - 1.0, y1 - 1.0, x2 + 1.0, y2 + 1.0)
    _box(ly, c, L_NWREV, x1 - 3.0, y1 - 3.0, x2 + 3.0, y2 + 3.0)
    return c
