# 01: Open an HDF5 data file

Type: implement
Status: open
Blocked by: none
Spec: .agents/specs/kipp-hdf5.md

## What to do

kippy opens a file ending in `.h5` and draws it as it draws the raw stream, reading only the columns the view needs. Each column is read in the precision it was stored in. The new reader reuses the raw stream reader's record builder, field binning and unit rules. The wheels carry the HDF5 library.

## Done when

- [x] the profiles fixture in all-float64 HDF5 passes the golden check against its raw `.kipp`
- [x] a file with mixed column precisions loads, and a value of 1e-55 in a float64 column is not zero
- [x] an `.h5` file that is not a kippy file stops with an error naming what is missing
- [x] raw `.kipp` streams load as before (golden check)
- [x] load time and memory are measured against the raw stream on a run of about 1 GB
- [ ] the Linux and macOS wheels pass the smoke test on an HDF5 file
- [x] the format is documented

## Log

- 2026-12-31: opened.
- 2026-12-31: Riley decided: the ending is `.h5`; raw `.kipp` streams stay readable, with no converter.
- 2026-12-31: Riley approved the spec's technical choices and test seam. Ready; to be started in a fresh session.
- 2026-12-31: Riley decided: cell columns at the top level and model datasets in a group `models` (agent's recommendation, taken); a colour column's range is needed only once it is loaded, its log or linear state always; `tests/tiny.h5` made from the fixture for the smoke test.
- 2026-12-31: agent's choice from that answer: an optional `scale` attribute states log or linear, since finding it otherwise needs the whole column. Without it, `color` reads the column.
- 2026-12-31: built in d1a71d3 and 0099c8c, reviewed (3 bugs, all fixed in the next commit). Golden check ok on 5 inputs and their .h5 copies, `tools/h5_test.py`, unit tests and smoke test ok. On the 971 MB run (6000 models, busy desktop, at d1a71d3): load 5.7 s and 399 MB raw, 1.35 s and 209 MB float64 .h5, images identical.
- 2026-12-31: open: only the wheels, which need a CI run on a pushed branch. HDF5 1.10.5 (EPEL) and 2.3.1 (Homebrew) are untested, only 1.10.10 was built against. Homebrew has no Intel macOS bottle, so that job compiles HDF5.
- 2026-12-31: Riley pushed branch `kipp-hdf5`; wheels run 52900255873 at edc3c52 failed on macos-15 and cancelled the other three jobs. Apple's cc rejects `-fopenmp`, which the C file got from the reader library, and Meson linked every program with cc once that library held C. Riley approved the fix: h5file.c in its own library, programs linked by gfortran, `fail-fast: false`. Checked on Linux with a cc that rejects the flag; unit, .h5, smoke and golden checks ok. Still open: a wheels run that passes.
