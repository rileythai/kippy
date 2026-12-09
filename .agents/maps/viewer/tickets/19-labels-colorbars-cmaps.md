# 19: Solar-unit labels, matplotlib-style colorbars and colour maps

Type: implement
Status: closed
Blocked by: none
Spec: none

## What to do

Axis labels show solar mass and radius with a solar symbol. Colorbars become framed strips with tick labels and a title, and the colour maps add 14 matplotlib maps, each reversible, listed by number so an entry can be picked by number.

## Done when

- [x] Solar-unit labels render without a font glyph (record 0011).
- [x] Colorbars are framed strips; large or small linear values move their power of ten into the title.
- [x] The 14 matplotlib maps are available (record 0015), and the color and cmap lists are numbered.

## Log

- 2026-10-18: branch grid, verified headless (PNG and PDF).
- 2026-10-21: closed at the PLAN.md conversion: done.
- 2026-12-09: Riley: checked and merged to main.
