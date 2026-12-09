# 04: Cache traced bands across renders

Type: implement
Status: closed
Blocked by: none
Spec: none

## What to do

Traced bands are computed once and kept, so a redraw after zoom or pan only maps them to the new view.

## Done when

- [x] Energy redraw takes about 0.09 s, down from about 0.23 s.

## Log

- 2026-10-21: closed at the PLAN.md conversion: done. keppy commit c05dd81. Carried from keppy as K31.
