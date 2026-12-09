# 14: Selectable colour-field colormap

Type: implement
Status: closed
Blocked by: none
Spec: none

## What to do

The cmap command picks the colour map for colour fields: teal (default), viridis, blue or gray. The field fill and its colourbar change together.

## Done when

- [x] cmap switches the fill and colourbar between the four maps on the seq fixture.

## Log

- 2026-09-09: added. Found: color aliases such as temperature do not resolve the seq reader's Temperature column (maintenance/06).
- 2026-10-21: closed at the PLAN.md conversion: done.
