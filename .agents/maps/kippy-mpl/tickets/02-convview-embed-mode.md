# 02: convview's plot-area render mode and sidecar

Type: grill
Status: open
Blocked by: none
Spec: none

## What to do

Decide how convview is asked for a plot-area-only render and what it writes:

- How it is triggered: a REPL command, a save option, or an environment variable.
- What it drops (margins, axes, labels, colorbar, model strip) and keeps (grid, hatching, colour field).
- How the physical size and aspect reach it.
- The sidecar's format and contents: x and y bounds in the requested x unit, scales, units, the colour field's map, range and scale, the energy levels when energy bands are shown.

## Done when

- [ ] Each choice is written in this ticket's Log, dated, ready for the spec.

## Log

- 2026-12-09: opened while charting the map.
