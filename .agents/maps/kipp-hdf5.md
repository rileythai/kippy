# kipp-hdf5

## Destination

MESA writes the `.kipp` data product as compressed HDF5 with precision set per column, and kippy opens and browses runs of more than 400k models from it.

## Notes

This map carries execution: its implement tickets are done here. Spec: `.agents/specs/kipp-hdf5.md`. Any change to Fortran output passes the golden check (fortran-refactor map). Benchmark and kill-test scripts are in `.scratch/kipp-format/`.

Riley, 2026-12-31: HDF5 written directly by MESA (record 0030); precision settable per column; overview with reload on zoom, as its own ticket; files end in `.h5`; float64 when no precision is set; raw `.kipp` streams stay readable, with no converter.

## Decisions so far

## Not yet specified

- Memory: whether the full grid of every model has to stay loaded (record 0029).

## Out of scope

- Parquet output (Riley chose HDF5, 2026-12-31).
- A converter from raw `.kipp` streams to HDF5 (Riley, 2026-12-31).
