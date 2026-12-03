import sys; sys.argv=['x']; sys.path.insert(0,'/home/claude/work')
import autoroute_top as a, klayout.db as db
from build_blocks import parse
a.G = 0.5; a.SHRINK = 0.5
ly=db.Layout(); ly.read("afe_dev.gds"); cell=ly.cell("afe_dev")
blk=dict(parse("/home/claude/net/out/chip_top.spice")["charger_afe"])
blk["dev"]=[d for d in blk["dev"] if d["type"]!="sub"]
r=a.Router(ly,cell,blk)
ports=[n.upper() if n in ("vdd","vss") else n for n in sorted(r.groups)]
r.add_port_pins(ports); r.setup_grid()
failed=[n for n in sorted(r.nets, key=lambda n:(n in ("vdd","vss"),)) if not r.route_net(n)]
r.write(cell, ports); ly.write("afe_dev_routed.gds")
print("ports",ports); print("failed",failed)
