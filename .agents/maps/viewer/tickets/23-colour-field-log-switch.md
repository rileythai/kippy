# 23: Linear/log switch for column colour fields

Type: implement
Status: closed
Blocked by: none
Spec: none

## What to do

color -N switches a column colour field to a log scale, floored at the smallest positive value in the run. Both scales are binned at load, so the switch is instant. The default scale is unchanged, and the fixed selectors refuse the option.

## Done when

- [x] Default-scale renders are byte-identical to the previous build for every column field on the test inputs.
- [x] Every accepted -N render differs from the default; all-non-positive fields are refused.

## Log

- 2026-10-30: cost of binning both scales in record 0019. Merged to main as c4966d0; smoke ok (3030a64).
- 2026-10-30: closed: merged to main, smoke test passes.
