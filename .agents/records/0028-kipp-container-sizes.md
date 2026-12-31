# 0028: HDF5 with mixed precision stores a real .kipp in 1/7.7 of its size and survives a killed writer

Type: finding
By: agent (claude-opus-5-6), 2026-12-31

On a 971 MB raw `.kipp` (6000 models, 12 columns), HDF5 with shuffle and gzip 1 takes 339 MB in float64 and 126 MB in mixed precision (mass and age float64, other reals float32, integers narrowed). Parquet takes 357 MB and 142 MB. Reading model number, mass, radius, mixing and energy from the mixed files takes 0.33 s (HDF5) and 0.05 s (Parquet), against 1.35 s for the whole raw stream. An unclosed Parquet file is unreadable. A one-column HDF5 file from the MESA SDK's Fortran library, flushed after each chunk, stayed readable, correct and appendable after 40 of 40 kills at random times.

## Sources

- data: blueloops `.scratch/40/dtlim/runs/m6_lg025_noov/LOGS_TPAGB/profile.kipp`; cold reads, median of 3
- `.scratch/kipp-format/bench.py`, `crash.py`, `killtest.py`, `h5w.f90`; HDF5 1.14.6 (SDK 26.6.1), pyarrow 27.0.0

## Consequences

- SWMR mode is not needed: it also survived 40 of 40, but every file then needed `h5clear -s` before an append.
- Node crashes, power loss and network file systems were not tested.
