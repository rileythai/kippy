# 01: Golden-image safety net for the kipp.f90 refactor

Type: implement
Status: closed
Blocked by: none
Spec: none

## What to do

Build a harness that renders a fixed command script for each test input and keeps the PNGs, rasterised PDFs and stdout transcript as references. A later run compares its renders byte for byte with those references, so code can move between modules with proof that nothing changed. Cursor-mode actions are driven headless from scripted key commands.

## Done when

- [x] The check passes against references written from unchanged code.
- [x] The check fails when one reference PNG byte and one transcript word are altered, naming exactly those two files.

## Log

- 2026-11-06: Riley decided: byte-identical comparison, no tolerance; inputs keppy's `convdata.cnv` and a `seq.xxx`. Two identical runs give identical PNGs; PDFs differ raw (cairo font subset tags) but rasterise identically, so PDFs are compared after `pdftoppm`.
- 2026-11-06: `tools/golden.py`, references on branch `refactor` at 2110d7f; Riley replaced `seq.xxx` (113 MB) and added the profiles fixture; refs `.scratch/32/ref3` (5 inputs) check ok in 63 s.
- 2026-11-06: closed: check passes on unchanged code and fails on altered references. Current refs are `.scratch/32/ref6` (see 08).
