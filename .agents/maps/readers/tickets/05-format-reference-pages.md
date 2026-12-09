# 05: Format reference pages for .cnv and .kipp

Type: implement
Status: closed
Blocked by: none
Spec: none

## What to do

Reference pages for the KEPLER .cnv format and the .kipp format: record layout, how the viewer reads models, coordinates, zones, energy levels and floors, and the .kipp header and column rules. They sit under Input formats in the docs navigation.

## Done when

- [x] The v10700 .cnv layout matches the record markers of all 10363 records in a real file.
- [x] The .kipp layout matches a real float64 profile.kipp.
- [x] Both pages are in the Input formats navigation.

## Log

- 2026-10-08: pages added. Open questions found: the .cnv level floor grouping (maintenance/02), the ignored .kipp dtype line (maintenance/01), the 10600 layout documented from the reader only (record 0025).
- 2026-10-21: closed at the PLAN.md conversion: done.
