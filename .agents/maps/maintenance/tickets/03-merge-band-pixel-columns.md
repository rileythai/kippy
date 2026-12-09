# 03: Merge models within one pixel column before drawing bands

Type: implement
Status: open
Blocked by: none
Spec: none

## What to do

Merge consecutive models that fall within one device pixel column before a band is sent to the polygon fill. At full view this sends about 10-40x fewer vertices, with no visible change.

## Done when

- [ ] the golden check passes byte-identical
- [ ] the vertex count at full view drops, measured on the golden inputs

## Log

- 2026-10-21: carried from keppy as K33, moved to the backlog by Riley, never started.
- 2026-12-09: carried over from the v2 backlog.
