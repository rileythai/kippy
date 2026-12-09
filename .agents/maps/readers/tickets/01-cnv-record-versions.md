# 01: Pick the .cnv layout from the record version

Type: implement
Status: closed
Blocked by: none
Spec: none

## What to do

The compiled .cnv reader chooses its layout from each record's version instead of assuming one fixed version, so newer files with the time offset load. It mirrors keppy's Python loader.

## Done when

- [x] The reader picks its layout from the record version.
- [x] Records from version 10700 on have their time offset read.

## Log

- 2026-10-06: the docs fact check (docs/01, cfce4f0) found the reader handles versions 10600 and later only, not 10400 as this ticket's v2 title (K27) claimed. Versions below 10600 stop with an error, as docs/formats.md states.
- 2026-10-21: closed at the PLAN.md conversion: done. Carried from keppy as K27.
