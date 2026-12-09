# 12: Arbitrary column colour fields

Type: implement
Status: closed
Blocked by: none
Spec: none

## What to do

Any non-structural column of a model file can be a colour field, picked with the color command; a fields list shows the selectors and their ranges. Values are binned over the run's full range (log when positive and spanning more than two decades) and drawn as nested contours with a colourbar.

## Done when

- [x] Any non-structural column can be picked, and fields lists the selectors and ranges.
- [x] The energy path renders as before, and an axis change retraces the field bands.

## Log

- 2026-08-27: 2fe08d3. A real profile.kipp registers its fields (record 0021); a 6-model fixture renders temperature, density and aliases.
- 2026-10-21: closed at the PLAN.md conversion: done.
