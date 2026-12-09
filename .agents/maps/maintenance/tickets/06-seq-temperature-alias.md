# 06: color aliases resolve seq column names

Type: implement
Status: open
Blocked by: none
Spec: none

## What to do

Colour-field aliases such as `temperature` resolve against the KEPLER, MESA and .kipp column names, but not the seq reader's capitalised `Temperature`, so `color temperature` fails on a seq file. Check that the gap is still there, then make the aliases resolve on seq files too.

## Done when

- [ ] `color temperature` picks the temperature field on the seq fixture
- [ ] the alias list in the docs matches what resolves

## Log

- 2026-09-09: found while adding cmap (viewer/14).
- 2026-12-09: carried over from the closed v2 task.
