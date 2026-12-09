# 04: Restyle FORD docstrings to the terse doc style

Type: implement
Status: closed
Blocked by: 03
Spec: none

## What to do

Rewrite every docstring in the Fortran sources in the terse house style: a summary line, a blank line, then one brief statement per line, with no filler and citations kept. Code and ordinary comments stay as they are. Module headers drop their routine lists and caller notes.

## Done when

- [x] All 18 source files are restyled, and only docstring text differs.
- [x] doccheck passes on all 18 and FORD builds with no warnings.
- [x] `mise run test` and the golden check on six inputs pass.
- [x] Riley reviewed the diff and committed it.

## Log

- 2026-11-26: all 18 restyled, wrapped at 100 columns; two citations moved from module headers to the routines they describe.
- 2026-11-26: closed: all 18 sources restyled, committed by Riley after review.
