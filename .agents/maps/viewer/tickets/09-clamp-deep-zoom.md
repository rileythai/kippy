# 09: Clamp drawn coordinates at deep zoom

Type: implement
Status: closed
Blocked by: none
Spec: none

## What to do

At very deep zoom, hatching no longer floods the plot or vanishes, because drawn coordinates are clamped to a bounded range around the window.

## Done when

- [x] Hatching stays in place when zoomed very deep.

## Log

- 2026-10-21: closed at the PLAN.md conversion: done. keppy commit 8e5388a: coordinates clamped to about 1e3 window spans to avoid cairo fixed-point overflow. Carried from keppy as K37.
