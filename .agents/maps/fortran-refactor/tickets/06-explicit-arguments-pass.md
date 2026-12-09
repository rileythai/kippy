# 06: Explicit-arguments pass over the kipp modules

Type: implement
Status: blocked
Blocked by: none
Spec: none

## What to do

After the kipp.f90 split, convert the moved routines from module globals to explicit arguments, piece by piece, so each routine's inputs and outputs read from its signature. Every step must pass the golden-image check byte-identical.

## Done when

- [ ] Riley decides whether to do this pass
- [ ] each converted module passes the golden check, `mise run test` and doccheck

## Log

- 2026-11-26: carried out of the kipp.f90 split (v2 task 33), which Riley kept open for this pass (readability, heavy refactor). Blocked: Riley decides whether to do it or drop it.
