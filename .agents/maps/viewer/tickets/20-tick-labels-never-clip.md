# 20: Tick labels that never clip

Type: implement
Status: closed
Blocked by: none
Spec: none

## What to do

Tick labels on both axes no longer overlap, hang past the plot or run into the colorbar: such labels are dropped with their ticks kept, and linear x spacing widens until labels fit.

## Done when

- [x] Deep-zoom renders of an atse run have no overlapping x labels.
- [x] Eight earlier renders match the previous build pixel for pixel.

## Log

- 2026-10-18: branch grid. kipp binds giza's round and box C functions directly (record 0012).
- 2026-10-21: closed at the PLAN.md conversion: done.
- 2026-12-09: Riley: checked and merged to main.
