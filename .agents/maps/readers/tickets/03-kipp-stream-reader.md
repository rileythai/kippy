# 03: Raw .kipp binary stream reader

Type: implement
Status: closed
Blocked by: none
Spec: none

## What to do

The viewer opens a raw binary dump of MESA cells: it reads the dump in chunks, regroups it by model, and takes the column layout from a header file beside the data.

## Done when

- [x] A .kipp file draws through the same zone and energy code as a profiles directory.
- [x] A 2.7 GB file loads in about 5.6 s with about 940 MB of memory.
- [x] The header file is found beside the data or in the working folder.

## Log

- 2026-08-21: binary input and header lookup decided.
- 2026-10-21: closed at the PLAN.md conversion: done.
