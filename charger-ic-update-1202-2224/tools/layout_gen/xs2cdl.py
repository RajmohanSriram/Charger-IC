"""xschem spice -> CDL KLayout LVS can read. usage: xs2cdl.py in.spice subckt out.cdl
Adds VDD/VSS as ports when used but missing (xschem treats them as globals)."""
import re, sys
src, top, out = sys.argv[1:4]
lines, cur = [], ""
for l in open(src):
    l = l.rstrip("\n")
    if l.startswith("+"): cur += " " + l[1:]
    else:
        if cur: lines.append(cur)
        cur = l
lines.append(cur)
def um(v):
    m = re.match(r"([-+0-9.e]+)([a-zA-Z]*)", v); x = float(m.group(1)); s = m.group(2).lower()[:1]
    return x * {"u": 1, "n": 1e-3, "m": 1e3, "p": 1e-6}.get(s, 1e6)
subs, cur = {}, None
for l in lines:
    t = l.split()
    if not t: continue
    if t[0].lower() == ".subckt": cur = t[1]; subs[cur] = [t[2:], []]; continue
    if t[0].lower() == ".ends": cur = None; continue
    if cur is None or t[0].startswith("*"): continue
    p = {k.lower(): v for k, v in re.findall(r"(\w+)=(\S+)", l)}
    c = t[0][0].upper()
    if c == "M":
        W, Lg, m = um(p["w"]), um(p["l"]), float(p.get("m", 1))
        subs[cur][1].append(f"{t[0]} {' '.join(t[1:5])} {t[5]} W={W*m:g}u L={Lg:g}u")
    elif c == "X" and len(t) > 3 and t[3] in ("RPP", "RNW"):
        W, Lg = um(p["w"]), um(p["l"]); rs = 28 if t[3] == "RPP" else 1000
        subs[cur][1].append(f"R{t[0][1:]} {t[1]} {t[2]} {rs*Lg/W:g} {t[3]}")
    elif c == "D":
        subs[cur][1].append(f"{t[0]} {t[1]} {t[2]} {t[3]} A={float(t[4].split("=")[1])*100:g}p")
    elif c == "X":
        subs[cur][1].append(" ".join(x for x in t if "=" not in x))
need, seen = [top], set()
while need:
    s = need.pop()
    if s in seen or s not in subs: continue
    seen.add(s)
    for d in subs[s][1]:
        if d[0] in "Xx": need.append(d.split()[-1])
with open(out, "w") as f:
    for s in seen:
        pins, devs = subs[s]
        body = " ".join(" ".join(d.split()[1:5]) for d in devs if d[0] == "M")
        lo = [p.lower() for p in pins]
        for g in ("VDD", "VSS"):
            if g.lower() not in lo and re.search(rf"\b{g}\b", body, re.I): pins = pins + [g]
        f.write(f".SUBCKT {s} {' '.join(pins)}\n" + "\n".join(devs) + "\n.ENDS\n\n")
print("wrote", out, "subckts:", ", ".join(sorted(seen)))
