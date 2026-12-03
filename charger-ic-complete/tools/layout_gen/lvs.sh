#!/bin/bash
# usage: lvs.sh layout.gds cell schematic.cdl
. /home/claude/work/env.sh
d=/tmp/lvs_$2; mkdir -p $d
timeout 600 xvfb-run -a klayout -b -rd input=$(readlink -f $1) -rd top_cell=$2 -rd schematic1=$(readlink -f $3) \
  -rd target_netlist1=$d/$2.ext -rd report=$d/$2.lvsdb -r $T/libs.tech/klayout/tech/lvs/lvs_os_scl_cp8d.lvs > $d/log.txt 2>&1
grep -iE "match|error|LVS" $d/log.txt | tail -6
