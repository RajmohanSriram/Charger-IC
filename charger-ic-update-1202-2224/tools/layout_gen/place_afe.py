"""Place all charger_afe instances into an L-shaped region of the core
(the FSM takes an 850x850 corner). Shelf packing, largest first, 60 um channels."""
import klayout.db as db
CORE = 2390.0
FSM = 850.0 + 40.0
GAP = 40.0

ly = db.Layout(); ly.read("afe_work.gds")
insts = [("XDEV", "afe_dev"), ("XECC", "ota_ea_cc"), ("XECV", "ota_ea_cv"), ("XCMB", "combiner"),
         ("XNTC", "ntc_win"), ("XBG", "bandgap"), ("XB", "bias_gen"), ("XSA", "opamp2"),
         ("XREF1", "opamp2"), ("XREF2", "opamp2"), ("XDRV", "gate_drv"), ("XVB", "cmp_n"),
         ("XCRCH", "cmp_n"), ("XXC10", "cmp_n"), ("XCTRK", "cmp_n"), ("XUV", "cmp_p"),
         ("XMUX", "tg_mux"), ("XQ2D", "q2_drv")]
afe = ly.create_cell("charger_afe")
items = sorted(insts, key=lambda t: -ly.cell(t[1]).dbbox().height() * 10000 - ly.cell(t[1]).dbbox().width())
# shelves from the bottom; rows above CORE-FSM are limited to the right part
y = 0.0
placed = []
todo = list(items)
while todo:
    width = CORE - 20 if y < CORE - FSM - 300 else CORE - FSM - 20
    xstart = 10
    x, rowh, row = xstart, 0.0, []
    for it in list(todo):
        b = ly.cell(it[1]).dbbox()
        if x + b.width() <= xstart + width:
            row.append((it, x)); x += b.width() + GAP; rowh = max(rowh, b.height()); todo.remove(it)
    if not row:
        raise SystemExit("does not fit")
    for (name, cname), xx in row:
        c = ly.cell(cname); b = c.dbbox()
        # snap placement to 0.5 um
        dx = round((xx - b.left) * 2) / 2; dy = round((y - b.bottom) * 2) / 2
        inst = afe.insert(db.DCellInstArray(c.cell_index(), db.DTrans(dx, dy)))
        inst.set_property("name", name)
        placed.append((name, cname, xx, y))
    y += rowh + GAP
print("AFE bbox", afe.dbbox(), "height used", y)
for p in placed: print(p)
ly.write("afe_placed.gds")
