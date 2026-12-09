# 22: Automatic time unit while zooming, offset on by default

Type: implement
Status: closed
Blocked by: none
Spec: none

## What to do

On a linear time axis, the unit switches to the largest one (s to Gyr) in which the view spans at least one unit. The time offset is on by default. A unit can be pinned and automatic switching restored. Log time axes keep their unit.

## Done when

- [x] Zooming in four steps and back out returns a pixel-identical image, as does pin then restore.
- [x] The automatic unit choice passes 13 span cases.

## Log

- 2026-10-20: branch units, f7a73f5, docs f880ab8; headless. Offset straddle boundary in record 0017.
- 2026-10-21: closed at the PLAN.md conversion: done.
- 2026-12-09: Riley: checked and merged to main.
