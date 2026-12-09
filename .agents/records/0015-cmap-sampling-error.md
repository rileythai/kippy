# 0015: Colour maps sampled at 33 points stay within 6.04/255 of matplotlib

Type: finding
By: agent (model not recorded), 2026-10-18

The 14 matplotlib colour maps are 33-point samples from matplotlib 3.10.8 with linear interpolation between. Against matplotlib at 1001 points the worst error is 6.04/255 (turbo); the earlier 8-point viridis was about 17/255. The generator, `.scratch/cbar/gen_cmaps.py`, is gitignored.

## Sources

- v2 task 21 file, `git show 8057442:.agents/tasks/21.md`
