# 0016: The time-axis offset matches matplotlib 3.10.8 on 52 of 52 spans

Type: finding
By: agent (model not recorded), 2026-10-20

The viewer's port of matplotlib's ScalarFormatter offset rule gives the same offset as matplotlib 3.10.8 on 52 of 52 spans: 12 hand cases with expected text and 40 random spans. The offset applies to linear time axes only.

## Sources

- `.scratch/units/offset_check.py` at 9a827f8, v2 task 23 file, `git show 8057442:.agents/tasks/23.md`
