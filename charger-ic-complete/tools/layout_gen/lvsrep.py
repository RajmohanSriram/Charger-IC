import sys, klayout.db as db
l=db.LayoutVsSchematic(); l.read(sys.argv[1]); x=l.xref()
for c in x.each_circuit_pair():
    a,b=c.first(),c.second()
    if str(c.status())=="Match": continue
    print("CIRCUIT", a.name if a else None, "<->", b.name if b else None, c.status())
    for p in x.each_pin_pair(c):
        if str(p.status())!="Match": print("  pin", p.first().expanded_name() if p.first() else None, "|", p.second().expanded_name() if p.second() else None, p.status())
    for d in x.each_device_pair(c):
        if str(d.status())!="Match": print("  dev", d.first().expanded_name() if d.first() else None, "|", d.second().expanded_name() if d.second() else None, d.status())
    for s in x.each_subcircuit_pair(c):
        if str(s.status())!="Match": print("  sub", s.first().expanded_name() if s.first() else None, "|", s.second().expanded_name() if s.second() else None, s.status())
    n=0
    for nn in x.each_net_pair(c):
        if str(nn.status())!="Match":
            n+=1
            if n<=25: print("  net", nn.first().expanded_name() if nn.first() else None, "|", nn.second().expanded_name() if nn.second() else None, nn.status())
    print("  mismatched nets:", n)
