# 05: Fix the docs text that disagrees with its demo runs

Type: implement
Status: open
Blocked by: none
Spec: none

## What to do

Three items left open by the docs work on 2026-10-20. The usage page calls the colour field view the 5th pulse of a 6 Msun run, but blueloops run 14 has TP_count 4 there and a mass of 6.4999 Msun at TP-AGB start. The colourbar check for rho_gcc is contradictory: its note says both "pixel-identical" and "18.7 dB", and names both inferno and magma. The grid and radius demo images show time labels from before the time offset existed, and the grid demo is not from run 14.

## Done when

- [ ] the usage text matches the runs its images come from
- [ ] the rho_gcc colourbar image is checked against a fresh render, and the result noted here
- [ ] the grid and radius demos are re-rendered with current labels, or Riley keeps them

## Log

- 2026-12-09: carried from the closed v2 docs tasks (docs/03, docs/05).
