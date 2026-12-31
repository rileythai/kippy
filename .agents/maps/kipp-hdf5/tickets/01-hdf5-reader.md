# 01: Open an HDF5 data file

Type: implement
Status: open
Blocked by: none
Spec: .agents/specs/kipp-hdf5.md

## What to do

kippy opens a file ending in `.h5` and draws it as it draws the raw stream, reading only the columns the view needs. Each column is read in the precision it was stored in. The new reader reuses the raw stream reader's record builder, field binning and unit rules. The wheels carry the HDF5 library.

## Done when

- [ ] the profiles fixture in all-float64 HDF5 passes the golden check against its raw `.kipp`
- [ ] a file with mixed column precisions loads, and a value of 1e-55 in a float64 column is not zero
- [ ] an `.h5` file that is not a kippy file stops with an error naming what is missing
- [ ] raw `.kipp` streams load as before (golden check)
- [ ] load time and memory are measured against the raw stream on a run of about 1 GB
- [ ] the Linux and macOS wheels pass the smoke test on an HDF5 file
- [ ] the format is documented

## Log

- 2026-12-31: opened.
- 2026-12-31: Riley decided: the ending is `.h5`; raw `.kipp` streams stay readable, with no converter.
- 2026-12-31: Riley approved the spec's technical choices and test seam. Ready; to be started in a fresh session.
