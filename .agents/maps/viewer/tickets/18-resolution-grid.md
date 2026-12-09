# 18: Resolution grid overlay

Type: implement
Status: closed
Blocked by: none
Spec: none

## What to do

A resolution grid draws each model's cell faces and a line at each strip edge, toggled by the grid command or the g key. Lines under one pixel are skipped. KEPLER .cnv files, which store only some zones, show a one-time note that the grid is reduced (record 0022).

## Done when

- [x] On a 6-model fixture every face and strip edge lands within half a pixel, in full and zoomed views; g matches the grid command.
- [x] A full view of an 8475-model atse run renders with the grid off and on (record 0020).

## Log

- 2026-10-17: branch grid, verified headless.
- 2026-10-21: closed at the PLAN.md conversion: done.
- 2026-12-09: Riley: checked and merged to main.
