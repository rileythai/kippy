# 21: Unit system: header units, axis units, time offset, colorbar units

Type: implement
Status: closed
Blocked by: none
Spec: none

## What to do

Data files can name their units in the header, and the units command picks the axis units, so axes and colorbars show units. An optional time-axis offset follows matplotlib's rule.

## Done when

- [x] A .kipp header unit is read from an optional third word; an unknown unit stops the load and lists the allowed ones.
- [x] units rescales an axis and keeps the view.
- [x] The time offset matches matplotlib on 52 of 52 spans (record 0016).

## Log

- 2026-10-20: branch units, 9a827f8, docs 8bdb3dc; checked headless against f640171. MESA-dir and seq colour fields have no units in their titles; the .cnv toffset is read but unused (maintenance/02).
- 2026-10-21: closed at the PLAN.md conversion: done.
- 2026-12-09: Riley: checked and merged to main.
