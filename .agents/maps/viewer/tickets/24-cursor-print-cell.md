# 24: Cursor key v prints the cell under the cursor

Type: implement
Status: closed
Blocked by: none
Spec: none

## What to do

In cursor mode, v prints one line for the model and zone under the cursor: model number and time, zone index and face range, convection type, and the colour value as a bin range or energy level.

## Done when

- [x] A scripted v at known positions prints values matching hand-computed ones (15 of 15).
- [x] Positions outside the data print a no-cell line, and the command reference lists the key.

## Log

- 2026-10-30: branch cursor-cell, merged in a899296. Riley chose the " .. " range separator and confirmed v in a live window.
- 2026-10-30: closed: key v prints the cell, checked on a .kipp fixture.
