# 07: Refactor mesaload.f90

Type: implement
Status: open
Blocked by: 06
Spec: none

## What to do

The MESA profile reader, the `.kipp` stream reader and the format dispatcher share one 1059-line file. Split and document them to the standard of the kipp.f90 split: one concern per module, FORD docstrings that pass doccheck, and golden-image output unchanged.

## Done when

- [ ] the readers live in separate documented modules
- [ ] the golden check, `mise run test` and doccheck pass

## Log

- 2026-11-06: opened as v2 task 34. Riley decided it is separate from the kipp.f90 split and starts after it.
