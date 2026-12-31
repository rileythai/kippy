# 02: Write the HDF5 data file from MESA

Type: implement
Status: open
Blocked by: 01
Spec: .agents/specs/kipp-hdf5.md

## What to do

The example MESA routines write the HDF5 file during the run. Each column is declared once with its name, unit and precision, so adding a column is one line. A column with no precision set is float64. The `.cnv` routines are untouched, and both records can be written in one run.

## Done when

- [ ] a short MESA run writes a file that kippy opens, with values equal to the raw record's at each column's precision
- [ ] a run killed at random times leaves a readable file, and a photo restart appends to it
- [ ] the added wall time per step is measured against the raw record
- [ ] the MESA page documents the routines and how to choose a precision

## Log

- 2026-12-31: opened. MESA r26.04.1's makefile header already links HDF5 from the SDK (`LOAD_HDF5`).
- 2026-12-31: Riley decided: float64 when no precision is set.
- 2026-12-31: Riley approved the spec's technical choices. Waits only on 01.
