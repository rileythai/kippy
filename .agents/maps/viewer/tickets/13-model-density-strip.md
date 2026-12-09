# 13: Model-density strip

Type: implement
Status: closed
Blocked by: none
Spec: none

## What to do

A strip along the top margin draws one tick per visible model, with taller coloured ticks at round model numbers, so clustering reads as density. It is on by default, toggled by the models command or the m key.

## Done when

- [x] One tick per visible model, taller at round model numbers.
- [x] Toggling off and on in cursor mode renders byte-identical to the start.

## Log

- 2026-09-09: 4ec8477 (ported from keppy's ModelsLegend). m toggle added 2026-10-18.
- 2026-10-21: closed at the PLAN.md conversion: done.
