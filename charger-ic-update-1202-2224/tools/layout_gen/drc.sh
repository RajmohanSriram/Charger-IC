#!/bin/bash
# usage: drc.sh file.gds [topcell]
. /home/claude/work/env.sh
f=$(readlink -f "$1"); out=/tmp/drc_$(basename "$f" .gds).lyrdb
args=(-rd input=$f -rd report1=$out); [ -n "$2" ] && args+=(-rd top_cell=$2)
timeout 300 xvfb-run -a klayout -b "${args[@]}" -r $T/libs.tech/klayout/tech/drc/cp8d_drc.drc >/dev/null 2>&1
python3 - "$out" <<'P'
import sys,xml.etree.ElementTree as ET
r=ET.parse(sys.argv[1]).getroot(); c={}
def t(e,k):
    x=e.find(k); return (x.text or '') if x is not None else ''
cats={t(x,'name'):t(x,'description') for x in r.iter('category')}
for it in r.iter('item'):
    k=t(it,'category').strip("'"); c[k]=c.get(k,0)+1
if not c: print("DRC CLEAN")
for k,v in sorted(c.items()): print(v, cats.get(k) or k)
P
