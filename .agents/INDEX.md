# Index

Loads every session. Links where this project's agent context lives. Open a file only when the work needs it.

## Efforts

- [kipp-hdf5](maps/kipp-hdf5.md): MESA writes .kipp as compressed HDF5 with per-column precision, and kippy browses runs of more than 400k models from it
- [fortran-refactor](maps/fortran-refactor.md): kipp.f90 and mesaload.f90 split into documented modules, golden output unchanged, with Fortran unit tests
- [maintenance](maps/maintenance.md): the bugs, perf items, platform checks and docs fixes carried over from v2 fixed, checked or ruled out
- [kippy-mpl](maps/kippy-mpl.md): a spec for the kippy[mpl] extra that embeds kippy renders in matplotlib figures
- [packaging](maps/packaging.md): reached; pip-installable with Linux and macOS wheels on PyPI
- [readers](maps/readers.md): reached; .cnv, MESA profile dirs, .kipp streams and MONASH seq files read and documented
- [viewer](maps/viewer.md): reached; the interactive Fortran/giza Kippenhahn viewer
- [docs](maps/docs.md): reached; the zensical docs site

## Knowledge

- [Glossary](GLOSSARY.md): the project's domain language
- [Records](records/INDEX.md): decisions and findings, one line each
- [Notes](notes/): other notes that outlive a ticket

## Rules for files under .agents/

- Date every claim: "On 2026-12-08, Riley decided ...".
- A claim about code cites the commit it was true at.
- A new or changed map or record updates its index line in the same edit.
