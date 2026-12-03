"""chip_top_full.cdl: analog (from xschem) + SCL pad netlists + FSM gate-level netlist + std cells.
No black boxes, so SCL's stock LVS deck compares everything."""
import re
PADCDL = "/home/claude/pdk/x/SCL_CP8D_PDK_v1/PadFrame_cp8d/Padframe_database/Padframe_database/klayout/lvs_cdl/io_pad_cp8d.cdl"
STDCDL = "/home/claude/pdk/x/SCL_CP8D_PDK_v1/digital_cp8d/my_dtech_cp8d/my_dtech_cp8d/Open_Source_SCL_0.8micron_PDK_digital/open_source_scl_cp8d/open_pdks/scl_cp8d/libs.ref/digital_cp8d/cdl/core_iolib_cp8d.cdl"
FSMV = "/home/claude/fsm/x/charger_fsm/runs/RUN/results/routing/charger_fsm_rt_pwr.v"
PADS = ("IPPD00", "OTPD02", "ASPAD00", "SPAD00", "PVDD01", "PVSS01")

def subckts(text):
    """name -> (pins, body lines) ; handles + continuations"""
    out, cur = {}, None
    lines = []
    for l in text.splitlines():
        if l.startswith("+") and lines: lines[-1] += " " + l[1:]
        else: lines.append(l)
    for l in lines:
        t = l.split()
        if not t: continue
        if t[0].lower() == ".subckt": cur = t[1]; out[cur] = (t[2:], [])
        elif t[0].lower() == ".ends": cur = None
        elif cur and not t[0].startswith("*"): out[cur][1].append(l.strip())
    return out

def um(v):
    m = re.match(r"([-+0-9.e]+)([a-zA-Z]*)", v); x = float(m.group(1)); s = m.group(2).lower()[:1]
    return x * {"u": 1, "n": 1e-3, "m": 1e3, "p": 1e-6}.get(s, 1e6)

def fix_res(l):
    t = l.split()
    if t[0][0] in "Xx" and len(t) > 3 and t[3].upper() in ("RNW", "RPP"):
        p = {k.lower(): v for k, v in re.findall(r"(\w+)=(\S+)", l)}
        rs = 1000 if t[3].upper() == "RNW" else 28
        return f"R{t[0][1:]} {t[1]} {t[2]} {rs * um(p['l']) / um(p['w']):g} {t[3].upper()}"
    return l

mine = subckts(open("chip_raw.cdl").read())          # xschem-derived (pads have xschem pin order)
pads = subckts(open(PADCDL).read())
std = subckts(open(STDCDL).read())
out = []
# analog subckts unchanged
for name, (pins, body) in mine.items():
    if name in PADS or name == "chip_top": continue
    out.append(f".SUBCKT {name} {' '.join(pins)}\n" + "\n".join(body) + "\n.ENDS\n")
# pads: SCL definitions
for p in PADS:
    pins, body = pads[p]
    out.append(f".SUBCKT {p} {' '.join(pins)}\n" + "\n".join(fix_res(l) for l in body) + "\n.ENDS\n")
# chip_top: reorder pad instance pins from xschem order to SCL order, add unused pads
pins, body = mine["chip_top"]
tb = []
for l in body:
    t = l.split()
    if t[-1] in PADS:
        xs_pins = mine[t[-1]][0]; scl_pins = pads[t[-1]][0]
        m = dict(zip(xs_pins, t[1:-1]))
        tb.append(f"{t[0]} {' '.join(m[q] for q in scl_pins)} {t[-1]}")
    else:
        tb.append(l)
k = 0
for typ, n in (("ASPAD00", 4), ("SPAD00", 5)):
    for i in range(n):
        k += 1
        m = {"GROUND": "vss", "VDD": "VDD", "PADIN": f"unused_pad{k}", "OUT1": f"unused_out{k}"}
        tb.append(f"XUNUSED{k} {' '.join(m[q] for q in pads[typ][0])} {typ}")
out.append(".SUBCKT chip_top\n" + "\n".join(tb) + "\n.ENDS\n")
# FSM from the routed gate-level verilog (pins in the order XFSM uses)
v = open(FSMV).read()
alias = dict((b, a) for a, b in re.findall(r"assign\s+(\S+)\s*=\s*(\S+)\s*;", v))   # chg_en -> q2_on
alias = {a: b for a, b in re.findall(r"assign\s+(\S+)\s*=\s*(\S+)\s*;", v)}         # q2_on = chg_en
fpins = "GROUND VDD bat_low_a bat_rech_a ce_a chg_en chrg_n clk i_lt_c10_a rst_n sel_trk stdby_n temp_cold_a temp_hot_a uvlo_ok_a vin_gt_bat_a".split()
used, lines = set(), []
for cell, inst, conns in re.findall(r"^\s*([A-Z][A-Z0-9_]*)\s+(\S+)\s*\((.*?)\);", v, re.S | re.M):
    if cell not in std: continue
    cm = {a: b.strip() for a, b in re.findall(r"\.(\w+)\(([^)]*)\)", conns)}
    nets = []
    for p in std[cell][0]:
        n = cm.get(p, cm.get(p.upper(), "")).replace("\\", "").replace("[", "_").replace("]", "_")
        if n == "": n = f"nc_{inst}_{p}"
        nets.append(alias.get(n, n))
    used.add(cell)
    lines.append(f"X{inst.strip(chr(92)).replace('[','_').replace(']','_')} {' '.join(nets)} {cell}")
out.append(f".SUBCKT charger_fsm {' '.join(fpins)}\n" + "\n".join(lines) + "\n.ENDS\n")
for c in sorted(used):
    pins, body = std[c]
    out.append(f".SUBCKT {c} {' '.join(pins)}\n" + "\n".join(fix_res(l) for l in body) + "\n.ENDS\n")
open("chip_top_full.cdl", "w").write("\n".join(out))
print("FSM cells:", len(lines), "types:", len(used))
