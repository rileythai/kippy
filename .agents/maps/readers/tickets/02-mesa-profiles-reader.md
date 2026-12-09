# 02: MESA profiles reader

Type: implement
Status: closed
Blocked by: none
Spec: none

## What to do

The viewer reads a MESA profiles directory as well as a KEPLER .cnv file, picked from the path (record 0003). Convection comes from the mixing-type column and energy from the nuclear energy column.

## Done when

- [x] MESA profile directories are detected from the profile index.
- [x] A profiles directory works wherever a .cnv file did.

## Log

- 2026-08-12: eb3a664, merged as c0b904a.
- 2026-10-21: closed at the PLAN.md conversion: done.
