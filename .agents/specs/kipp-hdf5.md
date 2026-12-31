# HDF5 .kipp files

Status: open

Approved by Riley on 2026-12-31. Nothing here was built at that date.

## Problem Statement

A run of more than 400k models writes a raw `.kipp` stream of over 100 GB. It is too large to store, load or browse. The reader scans the whole stream twice, even for a plain diagram that needs a few columns.

## Solution

MESA writes the `.kipp` data product straight to a compressed, column-wise HDF5 file, with the precision set for each column. kippy opens it like any other input and reads only the columns and models it needs. The `.cnv` record is unchanged and is still written beside it for a quick look.

## User Stories

1. As a MESA user, I want the run to write the compressed file directly, so that it never needs disk space for the raw stream.
2. As a MESA user, I want to set the precision of each column where I add the column, so that trace isotopes keep their value while other columns stay small.
3. As a MESA user, I want a killed run to leave a readable file, so that a walltime limit does not cost me the data.
4. As a MESA user, I want a photo restart to append to the same file, so that one run gives one file.
5. As a kippy user, I want to open the HDF5 file with the same command as a raw stream, so that nothing new has to be learnt.
6. As a kippy user, I want a plain diagram to read only its own columns, so that extra columns do not slow loading.
7. As an analyst, I want to read any column in Python with h5py, so that I do not need kippy to use the data.
8. As a kippy user, I want an overview of a very long run that reloads at full detail when I zoom, so that I can browse 400k models.

## Implementation Decisions

Decided by Riley, 2026-12-31:

- The container is HDF5, written by MESA during the run (record 0030).
- Precision is settable per column. A column with none set is float64.
- The file ends in `.h5`, and kippy picks the HDF5 reader from that ending.
- kippy keeps reading raw `.kipp` streams. There is no converter.
- The HDF5 file replaces the raw stream as the main data product. `.cnv` is still written beside it as the quick look.
- The overview with reload on zoom is its own ticket.
- Cell columns sit at the top level of the file and model datasets in a group `models`.
- A colour column's range is found when the column is first drawn, but its log or linear state is always known, so a user can choose.

Proposed by the agent, approved by Riley, 2026-12-31:

- One extendible, chunked dataset per cell column, compressed with shuffle and gzip level 1. Both filters are built into the MESA SDK's HDF5, so readers need no plugin.
- One small dataset per per-model quantity (model number, age, time step) plus the first row and number of cells of each model. These replace the copies in every cell, and give direct access to a range of models.
- The model index is written last at each flush, so rows past the last indexed model are ignored after a kill.
- Rows are buffered to about one chunk (131072 cells) before a write. A killed run loses at most the buffered models, about 80 at 1700 cells per model.
- Units are attributes on each dataset, with the same names and rules as the raw header. There is no sidecar file.
- After a photo restart, repeated model numbers are appended and the last copy wins, as in the raw stream.
- kippy binds the HDF5 C library through `iso_c_binding`. A compiled Fortran `hdf5.mod` only works with the gfortran version that built it.
- An `.h5` file without the expected datasets stops the load with an error that names what is missing.
- The format is specified in `docs/kippfiles.md`, "HDF5 file" (0099c8c). MESA must turn on creation order tracking, which sets the order of the colour fields, and should write the `scale` attribute (`log` or `linear`) of every colour column, or the first `color` list reads the whole column. The `scale` attribute is the agent's choice, following Riley's answer on the log or linear state.
- HDF5 locks the file while MESA has it open, so kippy cannot open a running run without `HDF5_USE_FILE_LOCKING=FALSE` (seen with 1.10.10).
- The new reader feeds the same record builder and field binning as the raw stream reader.

## Testing Decisions

Seam, approved by Riley, 2026-12-31: the existing golden check and `convdump`, with no new seam.

- The profiles fixture written to HDF5 with every column in float64 draws the same images as its raw `.kipp`.
- A trace value below the float32 range survives in a float64 column.
- A writer killed at random times leaves a file that opens, holds correct rows and accepts an append.

## Out of Scope

- Parquet output (record 0028).
- A converter from raw `.kipp` streams to HDF5.
- Changes to the `.cnv` format.
- Memory use and drawing time at 400k models, beyond the overview ticket.

## Further Notes

Float32 loses more than digits for trace quantities: values below about 1e-45 become zero, and values below about 1e-38 lose digits. In the profiles fixture the smallest `tri_alpha`, 3.9e-55, becomes zero.
