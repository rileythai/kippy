# 02: Check how .cnv level floors are grouped

Type: explore
Status: open
Blocked by: none
Spec: none

## What to do

keppy's Python reader groups the 12 `.cnv` level floors as (2, nlayer), while the Fortran reader reads them as per-layer (gain, loss) pairs, and the docs describe the Fortran reading. Find out which grouping the KEPLER writer uses. `toffset` (v10700 and later) is read but unused: note whether it should be.

## Done when

- [ ] a finding record states the grouping KEPLER writes, with its source

## Log

- 2026-12-09: carried over from the v2 backlog.
