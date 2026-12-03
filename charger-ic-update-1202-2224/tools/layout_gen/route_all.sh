#!/bin/bash
# route every block into one GDS, retrying with shuffled net order on failure
NET=/home/claude/net/out/chip_top.spice
[ -f routed.gds ] || cp charger_blocks.gds routed.gds
for b in $BLOCKS; do
  python3 xs2cdl.py $NET $b $b.cdl >/dev/null
  ok=0
  for seed in 0 1 2 3 4 5; do
    res=$(timeout 900 python3 -c "
import sys; sys.argv=['x']; sys.path.insert(0,'.')
import autoroute as a
f,n=a.main('routed.gds','$b','$NET','tmp_$b.gds',$seed); print('FAILED' if f else 'OK', f)" 2>&1 | tail -1)
    drc=$(./drc.sh tmp_$b.gds $b | tr '\n' ' ')
    lvs=$(./lvs.sh tmp_$b.gds $b $b.cdl | grep -o "Netlists match\|don't match\|ERROR.*" | head -1)
    echo "$b seed=$seed route=[$res] drc=[$drc] lvs=[$lvs]"
    if [[ $res == OK* && $drc == "DRC CLEAN " && $lvs == "Netlists match" ]]; then cp tmp_$b.gds routed.gds; ok=1; break; fi
  done
  [ $ok = 0 ] && echo "$b: NOT DONE"
done
