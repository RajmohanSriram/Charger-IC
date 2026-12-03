"""Two-layer (metal1/metal2) grid maze router for CP8D analog blocks.
usage: python3 autoroute.py in.gds block netlist.spice out.gds
Device terminals are found from the layer-100 pin letters in each device cell
and mapped to nets through the xschem netlist."""
import sys, heapq, math, re
import numpy as np
sys.path.insert(0, "/home/claude/work")
import klayout.db as db
from build_blocks import parse

G = 0.5                       # grid (um)
SHRINK = 0.5
HW = 1.0                      # wire half width (2.0 um wires)
PAD = 1.25                    # via pad half size (2.5 um)
SP = {1: 1.2, 2: 1.4}         # metal spacing
MARGIN = 30.0
VIA_COST, TURN_COST, WRONGDIR = 12, 2, 1
LY = {"m1": (8, 0), "m2": (10, 0), "via": (9, 0), "co": (7, 0), "poly": (4, 0),
      "diff": (2, 0), "ann": (100, 0), "m1l": (8, 7), "m2l": (10, 7)}


def norm(n):
    n = n.lower()
    return {"gnd": "vss", "0": "vss"}.get(n, n)


class Router:
    def __init__(self, ly, cell, blk):
        self.ly, self.cell, self.blk = ly, cell, blk
        self.dbu = ly.dbu
        self.li = {k: ly.layer(*v) for k, v in LY.items()}
        devs = {d["name"]: d for d in blk["dev"]}
        dio = [d for d in blk["dev"] if d["type"] == "dio"]
        # --- collect net shapes from device instances
        self.netshapes = {}      # net -> layer(1/2) -> list of DBox/DPolygon
        self.groups = {}         # net -> list of Region (terminal groups, metal1)
        self.obst = {1: db.Region(), 2: db.Region()}
        hard_co, hard_poly, hard_diff = db.Region(), db.Region(), db.Region()
        self.subvias = db.Region()
        self.out = {1: [], 2: [], "via": []}
        self.subs = {}
        for d in blk["dev"]:
            if d["type"] == "sub":
                self.subs.setdefault(d["cell"], None)
        for d in blk["dev"]:
            if d["type"] == "sub" and ly.cell(d["cell"]) is not None:
                self.subs[d["cell"]] = (d["subpins"], d["nodes"])
        self.subs_by_name = {d["name"]: (d["subpins"], d["nodes"]) for d in blk["dev"] if d["type"] == "sub"}
        for inst in cell.each_inst():
            c = ly.cell(inst.cell_index)
            tr = inst.cplx_trans
            dname = c.name.split("__", 1)[1] if "__" in c.name else c.name
            m1 = db.Region(c.begin_shapes_rec(self.li["m1"])).merged().transformed(tr)
            iname = inst.property("name")
            sub = self.subs_by_name.get(iname) if iname is not None else self.subs.get(c.name)
            if sub is not None:
                pins, nodes = sub
                pmap = {p.lower(): norm(n) for p, n in zip(pins, nodes)}
                for g in ("vdd", "vss"):
                    pmap.setdefault(g, g)
                hard_co += db.Region(c.begin_shapes_rec(self.li["co"])).transformed(tr)
                hard_poly += db.Region(c.begin_shapes_rec(self.li["poly"])).transformed(tr)
                hard_diff += db.Region(c.begin_shapes_rec(self.li["diff"])).transformed(tr)
                self.obst[2] += db.Region(c.begin_shapes_rec(self.li["m2"])).transformed(tr)
                self.subvias += db.Region(c.begin_shapes_rec(self.li["via"])).transformed(tr)
                labs = [(s.text_string.lower(), tr * db.Point(s.text.x, s.text.y))
                        for s in c.shapes(self.li["m1l"]).each() if s.is_text()]
                for poly in m1.each():
                    net = next((pmap.get(t) for t, p in labs if poly.inside(p) and pmap.get(t)), None)
                    if net is None: self.obst[1].insert(poly)
                    else: self.add_group(net, db.Region(poly))
                # grid-aligned escape stub above each port pin
                for t, p in labs:
                    net = pmap.get(t)
                    if not net: continue
                    cx, cy = p.x * self.dbu, p.y * self.dbu
                    xs = round(cx / G) * G
                    ib = inst.dbbox()
                    if cy > ib.center().y:      # pin on the top edge -> stub up
                        ys = math.ceil((cy + 3.0) / G) * G
                        stub = db.Region(db.DBox(cx - 1.25, cy - 1.25, cx + 1.25, ys + 1.25).to_itype(self.dbu))
                    else:                       # pin on the bottom edge -> stub down
                        ys = math.floor((cy - 3.0) / G) * G
                        stub = db.Region(db.DBox(cx - 1.25, ys - 1.25, cx + 1.25, cy + 1.25).to_itype(self.dbu))
                    stub.insert(db.DBox(min(cx, xs) - 1.25, ys - 1.25, max(cx, xs) + 1.25, ys + 1.25).to_itype(self.dbu))
                    stub.merge()
                    self.add_group(net, stub)
                    self.out[1].append((net, stub))
                continue
            hard_co += db.Region(c.begin_shapes_rec(self.li["co"])).transformed(tr)
            hard_poly += db.Region(c.begin_shapes_rec(self.li["poly"])).transformed(tr)
            hard_diff += db.Region(c.begin_shapes_rec(self.li["diff"])).transformed(tr)
            labels = []
            for s in c.shapes(self.li["ann"]).each():
                if s.is_text() and len(s.text_string) == 1:
                    labels.append((s.text_string, tr * db.Point(s.text.x, s.text.y)))
            for poly in m1.each():
                net = None
                for (t, p) in labels:
                    if poly.inside(p):
                        net = self.term_net(dname, t, devs, dio)
                        if net: break
                if net is None:
                    self.obst[1].insert(poly)
                    continue
                self.add_group(net, db.Region(poly))
        # routed shapes already in the block top cell (e.g. hand routing)
        for L, key in ((1, "m1"), (2, "m2")):
            r = db.Region(cell.shapes(self.li[key]))
            if not r.is_empty():
                self.obst[L] += r
        self.hard_co, self.hard_poly, self.hard_diff = hard_co, hard_poly, hard_diff
        self.vias = db.Region(cell.shapes(self.li["via"]))
        self.vias += self.subvias

    def term_net(self, dname, t, devs, dio):
        if dname == "diodes":
            a = [d for d in dio if d["area"] == 1]
            b = [d for d in dio if d["area"] != 1]
            if t == "A": return norm(a[0]["nodes"][0])
            if t == "B": return norm(b[0]["nodes"][0])
            if t == "K": return norm(dio[0]["nodes"][1])
            return None
        d = devs.get(dname)
        if d is None: return None
        if d["type"] == "mos":
            idx = {"D": 0, "G": 1, "S": 2, "B": 3}.get(t)
        else:
            idx = {"A": 0, "B": 1}.get(t)
        return None if idx is None else norm(d["nodes"][idx])

    def add_group(self, net, reg):
        self.groups.setdefault(net, []).append(reg)

    # ------------------------------------------------------------ grid
    def add_port_pins(self, ports, side="top"):
        """one 2.5x2.5 um metal1 pin per port, in a row 8 um above the block."""
        bb = self.cell.bbox().to_dtype(self.dbu)
        pl = [p for p in ports if norm(p) in self.groups]
        def cx(p):
            r = db.Region()
            for g in self.groups[norm(p)]: r += g
            return r.bbox().center().x * self.dbu
        pl.sort(key=cx)
        n = len(pl)
        pitch = max(8.0, (bb.width() - 10) / max(1, n - 1)) if n > 1 else 0
        pitch = min(pitch, 30.0)
        x = bb.left + 5 + (bb.width() - 10 - pitch * (n - 1)) / 2
        y = bb.top + 30 if side == "top" else bb.bottom - 8
        self.pin_side = side
        self.pinboxes = []
        y = round(y / G) * G
        for p in pl:
            x = round(x / G) * G
            b = db.DBox(x - 1.25, y - 1.25, x + 1.25, y + 1.25)
            self.add_group(norm(p), db.Region(b.to_itype(self.dbu)))
            self.pinboxes.append((p, b))
            x += pitch

    def setup_grid(self):
        bb = self.cell.bbox().to_dtype(self.dbu)
        for p, b in getattr(self, "pinboxes", []):
            bb += b
        bb = bb.enlarged(MARGIN, MARGIN)
        self.x0, self.y0 = math.floor(bb.left), math.floor(bb.bottom)
        self.nx = int((bb.right - self.x0) / G) + 1
        self.ny = int((bb.top - self.y0) / G) + 1
        self.nets = sorted(self.groups)
        self.nid = {n: i for i, n in enumerate(self.nets)}
        assert len(self.nets) < 63, len(self.nets)
        shp = (self.ny, self.nx)
        self.occW = {L: np.zeros(shp, np.int64) for L in (1, 2)}   # wire centre blocked
        self.occP = {L: np.zeros(shp, np.int64) for L in (1, 2)}   # via pad centre blocked
        self.hardW = {L: np.zeros(shp, bool) for L in (1, 2)}
        self.hardP = {L: np.zeros(shp, bool) for L in (1, 2)}
        self.hardV = np.zeros(shp, bool)
        for L in (1, 2):
            self.paint_region(self.hardW[L], self.obst[L], SP[L] + HW)
            self.paint_region(self.hardP[L], self.obst[L], SP[L] + PAD)
        self.paint_region(self.hardV, self.hard_co, 1.2 + 0.75)
        self.paint_region(self.hardV, self.hard_poly, 1.0 + 0.75)
        self.paint_region(self.hardV, self.hard_diff, 0.75 + 0.3)
        self.paint_region(self.hardV, self.vias, 1.5 + 0.75)
        for n, gs in self.groups.items():
            for g in gs:
                self.mark(n, 1, g)
        pins = getattr(self, "pinboxes", [])
        if pins:
            ytop = pins[0][1].center().y
            ip = int(round((ytop - self.y0) / G))
            top = getattr(self, "pin_side", "top") == "top"
            for L in (1, 2):
                for a in (self.hardW[L], self.hardP[L]):
                    if top: a[ip:, :] = True
                    else: a[:ip + 1, :] = True
            for p, b in pins:
                jp = int(round((b.center().x - self.x0) / G))
                if top: self.hardW[1][ip:ip + 2, jp - 1:jp + 2] = False
                else: self.hardW[1][ip - 1:ip + 1, jp - 1:jp + 2] = False
        # border: keep routing inside the grid window
        for L in (1, 2):
            for a in (self.hardW[L], self.hardP[L]):
                a[:3, :] = a[-3:, :] = True; a[:, :3] = a[:, -3:] = True

    def ij(self, x, y):
        return int(round((y - self.y0) / G)), int(round((x - self.x0) / G))

    def xy(self, i, j):
        return self.x0 + j * G, self.y0 + i * G

    def rng(self, b, bloat):
        """grid index ranges of points strictly inside box b (DBox) bloated."""
        x1, y1, x2, y2 = b.left - bloat, b.bottom - bloat, b.right + bloat, b.top + bloat
        j1 = max(0, math.floor((x1 - self.x0) / G + 1e-6) + 1)
        j2 = min(self.nx - 1, math.ceil((x2 - self.x0) / G - 1e-6) - 1)
        i1 = max(0, math.floor((y1 - self.y0) / G + 1e-6) + 1)
        i2 = min(self.ny - 1, math.ceil((y2 - self.y0) / G - 1e-6) - 1)
        return i1, i2, j1, j2

    def boxes(self, reg):
        for p in reg.each():
            if p.is_box():
                yield p.bbox().to_dtype(self.dbu)
            else:
                for b in db.Region(p).decompose_convex_to_region().each():
                    if b.is_box():
                        yield b.bbox().to_dtype(self.dbu)
                    else:
                        for t in db.Region(b).decompose_trapezoids_to_region().each():
                            yield t.bbox().to_dtype(self.dbu)

    def paint_region(self, arr, reg, bloat, val=True):
        for b in self.boxes(reg.merged()):
            i1, i2, j1, j2 = self.rng(b, bloat)
            if i1 <= i2 and j1 <= j2:
                arr[i1:i2 + 1, j1:j2 + 1] |= val

    def mark(self, net, L, reg):
        bit = np.int64(1) << np.int64(self.nid[net])
        self.paint_region(self.occW[L], reg, SP[L] + HW, bit)
        self.paint_region(self.occP[L], reg, SP[L] + PAD, bit)

    def inside_cells(self, reg):
        """grid points p whose square [p-SHRINK, p+SHRINK] lies fully on the shape."""
        pts = set()
        m = reg.merged()
        for poly in m.each():
            b = poly.bbox().to_dtype(self.dbu)
            i1, i2, j1, j2 = self.rng(b, -SHRINK)
            pr = db.Region(poly)
            for i in range(i1, i2 + 1):
                for j in range(j1, j2 + 1):
                    x, y = self.xy(i, j)
                    sq = db.Region(db.DBox(x - SHRINK, y - SHRINK, x + SHRINK, y + SHRINK).to_itype(self.dbu))
                    if (sq - pr).is_empty():
                        pts.add((i, j))
        return pts

    # ------------------------------------------------------------ search
    def okW(self, L, i, j, nb):
        return (not self.hardW[L][i, j]) and (self.occW[L][i, j] & ~nb) == 0

    def okV(self, i, j, nb):
        return (not self.hardV[i, j] and not self.hardP[1][i, j] and not self.hardP[2][i, j]
                and (self.occP[1][i, j] & ~nb) == 0 and (self.occP[2][i, j] & ~nb) == 0)

    def astar(self, net, srcs, tgts, window, cap=400_000):
        nb = np.int64(1) << np.int64(self.nid[net])
        ti = [t[1] for t in tgts]; tj = [t[2] for t in tgts]
        tset = set(tgts)
        bi1, bi2, bj1, bj2 = min(ti), max(ti), min(tj), max(tj)
        wi1, wi2, wj1, wj2 = window
        def h(i, j):
            di = bi1 - i if i < bi1 else (i - bi2 if i > bi2 else 0)
            dj = bj1 - j if j < bj1 else (j - bj2 if j > bj2 else 0)
            return di + dj
        openq, best, prev = [], {}, {}
        for s in srcs:
            if not self.okW(s[0], s[1], s[2], nb): continue
            st = (s[0], s[1], s[2], -1)
            best[st] = 0
            heapq.heappush(openq, (h(s[1], s[2]), 0, st))
        n = 0
        while openq:
            f, g, st = heapq.heappop(openq)
            if best.get(st, 1e18) < g: continue
            L, i, j, d = st
            if (L, i, j) in tset:
                path = [st]
                while st in prev:
                    st = prev[st]; path.append(st)
                return path[::-1]
            n += 1
            if n > cap: return None
            for nd, (di, dj) in enumerate(((1, 0), (-1, 0), (0, 1), (0, -1))):
                ni, nj = i + di, j + dj
                if not (wi1 <= ni <= wi2 and wj1 <= nj <= wj2): continue
                if not self.okW(L, ni, nj, nb): continue
                c = 1 + (TURN_COST if d >= 0 and d != nd else 0)
                if (L == 1 and di == 0) or (L == 2 and dj == 0): c += WRONGDIR
                ns = (L, ni, nj, nd); ng = g + c
                if ng < best.get(ns, 1e18):
                    best[ns] = ng; prev[ns] = st
                    heapq.heappush(openq, (ng + h(ni, nj), ng, ns))
            if self.okV(i, j, nb):
                ns = (3 - L, i, j, -1); ng = g + VIA_COST
                if self.okW(3 - L, i, j, nb) and ng < best.get(ns, 1e18):
                    best[ns] = ng; prev[ns] = st
                    heapq.heappush(openq, (ng + h(i, j), ng, ns))
        return None

    def bfs(self, net, srcs, tgts, maxsteps=20000):
        """vectorised Lee wavefront on both layers (numpy); returns path like astar."""
        nb = np.int64(1) << np.int64(self.nid[net])
        free = {L: (~self.hardW[L]) & ((self.occW[L] & ~nb) == 0) for L in (1, 2)}
        vok = (~self.hardV) & (~self.hardP[1]) & (~self.hardP[2]) & ((self.occP[1] & ~nb) == 0) & ((self.occP[2] & ~nb) == 0)
        vok &= free[1] & free[2]
        INF = np.int32(1 << 30)
        dist = {L: np.full(free[L].shape, INF, np.int32) for L in (1, 2)}
        tmask = {L: np.zeros(free[L].shape, bool) for L in (1, 2)}
        for (L, i, j) in tgts: tmask[L][i, j] = True
        front = {L: np.zeros(free[L].shape, bool) for L in (1, 2)}
        for (L, i, j) in srcs:
            if free[L][i, j]: front[L][i, j] = True; dist[L][i, j] = 0
        step = 0
        hit = None
        while step < maxsteps:
            for L in (1, 2):
                if (front[L] & tmask[L]).any():
                    ii, jj = np.argwhere(front[L] & tmask[L])[0]; hit = (L, ii, jj); break
            if hit: break
            step += 1
            new = {}
            for L in (1, 2):
                f = front[L]; n = np.zeros_like(f)
                n[1:, :] |= f[:-1, :]; n[:-1, :] |= f[1:, :]; n[:, 1:] |= f[:, :-1]; n[:, :-1] |= f[:, 1:]
                n |= front[3 - L] & vok
                n &= free[L] & (dist[L] == INF)
                new[L] = n
            if not (new[1].any() or new[2].any()): return None
            for L in (1, 2):
                dist[L][new[L]] = step; front[L] = new[L]
        if not hit: return None
        # backtrace
        L, i, j = hit; path = [(L, int(i), int(j), -1)]
        d = dist[L][i, j]
        while d > 0:
            moved = False
            for di, dj in ((1, 0), (-1, 0), (0, 1), (0, -1)):
                ni, nj = i + di, j + dj
                if 0 <= ni < self.ny and 0 <= nj < self.nx and dist[L][ni, nj] == d - 1:
                    i, j = ni, nj; moved = True; break
            if not moved and dist[3 - L][i, j] == d - 1 and vok[i, j]:
                L = 3 - L; moved = True
            if not moved: return None
            d -= 1; path.append((L, int(i), int(j), -1))
        return path[::-1]

    def commit(self, net, path):
        """turn a grid path into shapes; returns Region per layer added."""
        add = {1: db.Region(), 2: db.Region()}
        vias = []
        run = [path[0]]
        def flush(run):
            L = run[0][0]
            xs = [self.xy(p[1], p[2]) for p in run]
            x1 = min(x for x, _ in xs) - HW; x2 = max(x for x, _ in xs) + HW
            y1 = min(y for _, y in xs) - HW; y2 = max(y for _, y in xs) + HW
            add[L].insert(db.DBox(x1, y1, x2, y2).to_itype(self.dbu))
        for a, b in zip(path, path[1:]):
            if b[0] != a[0]:
                flush(run); vias.append((a[1], a[2])); run = [b]
            elif len(run) >= 2 and (run[-1][1] - run[-2][1], run[-1][2] - run[-2][2]) != (b[1] - a[1], b[2] - a[2]):
                flush(run); run = [a, b]
            else:
                run.append(b)
        flush(run)
        for (i, j) in vias:
            x, y = self.xy(i, j)
            v = db.DBox(x - 0.75, y - 0.75, x + 0.75, y + 0.75)
            self.out["via"].append(v)
            pad = db.DBox(x - PAD, y - PAD, x + PAD, y + PAD).to_itype(self.dbu)
            add[1].insert(pad); add[2].insert(pad)
            self.paint_region(self.hardV, db.Region(v.to_itype(self.dbu)), 1.5 + 0.75)
        for L in (1, 2):
            if not add[L].is_empty():
                self.mark(net, L, add[L])
                self.out[L].append((net, add[L]))
        return add

    def route_net(self, net):
        gs = [g.merged() for g in self.groups[net]]
        # merge touching groups
        merged = []
        for g in gs:
            for m in merged:
                if not (m & g.sized(1)).is_empty():
                    m.insert(g); break
            else:
                merged.append(g.dup())
        if len(merged) < 2: return True
        tree = {(1,) + p for p in self.inside_cells(merged[0])}
        rest = [{(1,) + p for p in self.inside_cells(m)} for m in merged[1:]]
        if not tree or any(not r for r in rest): return False
        while rest:
            tg = set().union(*rest)
            allp = list(tree) + list(tg)
            ii = [p[1] for p in allp]; jj = [p[2] for p in allp]
            pad = int(60 / G)
            win = (max(1, min(ii) - pad), min(self.ny - 2, max(ii) + pad),
                   max(1, min(jj) - pad), min(self.nx - 2, max(jj) + pad))
            path = self.astar(net, list(tree), list(tg), win)
            if path is None:
                path = self.bfs(net, list(tree), list(tg))
            if path is None:
                return False
            self.commit(net, path)
            end = (path[-1][0], path[-1][1], path[-1][2])
            for k, r in enumerate(rest):
                if end in r:
                    tree |= r; rest.pop(k); break
            tree |= {(p[0], p[1], p[2]) for p in path}
        return True

    def write(self, cell, ports):
        for L, key in ((1, "m1"), (2, "m2")):
            for net, r in self.out[L]:
                cell.shapes(self.li[key]).insert(r)
        for v in self.out["via"]:
            cell.shapes(self.li["via"]).insert(v)
        # same-net gap fill (avoid <1.2/1.4um spacing between same-net shapes)
        for L, key in ((1, "m1"), (2, "m2")):
            for net in self.nets:
                r = db.Region()
                for n, rr in self.out[L]:
                    if n == net: r += rr
                if L == 1:
                    for g in self.groups.get(net, []): r += g
                if r.is_empty(): continue
                s = int(SP[L] / 2 / self.dbu) + 5
                fill = r.merged().sized(s).sized(-s) - r
                minw = int((1.7 if L == 1 else 2.0) / self.dbu)
                if not fill.is_empty():
                    # keep only fill that bridges a too-small gap ...
                    need = r.merged().isolated_check(int(SP[L] / self.dbu)).polygons()
                    fill = fill.interacting(need)
                    # ... and does not create a new narrow neck
                    before = r.merged().width_check(minw).polygons()
                    after = (r + fill).merged().width_check(minw).polygons() - before
                    fill = fill - fill.interacting(after.sized(5))
                if not fill.is_empty():
                    cell.shapes(self.li[key]).insert(fill)
        # port pins (metal1 squares above the block) + labels
        for p, b in getattr(self, "pinboxes", []):
            n = norm(p)
            cell.shapes(self.li["m1"]).insert(b)
            cell.shapes(self.li["m1l"]).insert(db.DText(p if n not in ("vdd", "vss") else n.upper(), db.DTrans(b.center().x, b.center().y)))


def main(ingds, block, netfile, outgds, order_seed=0):
    ly = db.Layout(); ly.read(ingds)
    cell = ly.cell(block)
    blocks = parse(netfile)
    blk = blocks["charger_afe" if block == "afe_top_devices" else block]
    r = Router(ly, cell, blk)
    ports = blk["pins"] + [p for p in ("VDD", "VSS") if p.lower() not in [q.lower() for q in blk["pins"]]]
    r.add_port_pins(ports)
    r.setup_grid()
    def span(n):
        b = db.Region()
        for g in r.groups[n]: b += g
        bb = b.bbox(); return bb.width() + bb.height()
    nets = sorted(r.nets, key=lambda n: (n in ("vdd", "vss"), span(n)))
    if order_seed:
        import random; random.Random(order_seed).shuffle(nets)
    failed = []
    for n in nets:
        if not r.route_net(n):
            failed.append(n)
    r.write(cell, ports)
    ly.write(outgds)
    return failed, nets


if __name__ == "__main__":
    f, nets = main(*sys.argv[1:5])
    print("nets:", len(nets), "failed:", f)
