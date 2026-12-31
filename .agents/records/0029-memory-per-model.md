# 0029: A loaded model costs 59-89 kB, so 400k models do not fit in 30 GB from any format

Type: finding
By: agent (claude-opus-5-6), 2026-12-31

`convdump` peaks at 402 MB (`.kipp`) and 353 MB (`.cnv`) on 6000 models, and at 1066 MB and 915 MB on 11995 models. Extrapolated linearly, 400k models need 27-36 GB from `.kipp` and 24-31 GB from `.cnv`. A full-view PNG takes 0.32 s and 0.96 s on the two runs, so roughly 20-30 s at 400k. Every load reads all models and keeps each one's full mass and radius grid.

## Sources

- readers and viewer at a268241; `/usr/bin/time` on `convdump`, `.scratch/kipp-format/render.py`
- data: blueloops `.scratch/40/dtlim/runs/m6_lg025_noov/LOGS_TPAGB` and `.scratch/42/l3flag/tp010/cluster/5/tp010/q0.70_b0_l2off_l3off/LOGS1`
