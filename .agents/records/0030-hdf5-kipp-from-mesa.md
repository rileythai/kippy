# 0030: MESA writes the .kipp data product as HDF5, with precision set per column

Type: decision
By: Riley, 2026-12-31

Raw `.kipp` streams pass 100 GB on runs of more than 400k models. MESA writes HDF5 directly, so a run never needs disk space for the raw stream. Precision is settable per column, so trace isotopes do not lose precision, and is float64 when not set. The file ends in `.h5`. `.cnv` is still written beside it for a quick look.

## Considered options

- Raw stream converted to Parquet after the run: the run still needs the full disk space, and Parquet has no official Fortran library that we found.

## Consequences

- kippy's wheels gain the HDF5 library.
- Raw `.kipp` streams stay readable; there is no converter.

## Sources

- Riley in session, 2026-12-31; record 0028
