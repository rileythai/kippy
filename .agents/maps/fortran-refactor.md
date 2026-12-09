# fortran-refactor

## Destination

`kipp.f90` and `mesaload.f90` are split into documented modules with golden-image output unchanged, and the Fortran modules have meson unit tests.

## Notes

This map carries execution: its implement tickets are done here. Every Fortran change passes the golden check, `mise run test` and `mise run doccheck src/kippy/fortran/*.f90`. Rebuild with `mise run install`; `mise run smoke` is the quick check. Golden check (about 1 min): `uv run tools/golden.py check .scratch/32/ref6 ~/projects/keppy/convdata.cnv seq.xxx tests/profiles_fixture/profile.cnv tests/profiles_fixture/profile.kipp tests/profiles_fixture` must print `golden check ok`. Docstrings follow `~/.claude/rules/docstrings.md`. The docs CI job had not yet run with the FORD step on 2026-11-26.

## Decisions so far

- [fortran-refactor/01 Golden-image safety net for the kipp.f90 refactor](fortran-refactor/tickets/01-golden-image-harness.md): byte-identical PNG and transcript comparison, PDFs compared after rasterising
- [fortran-refactor/02 Split kipp.f90 into modules under the public kipp module](fortran-refactor/tickets/02-split-kipp-f90.md): seven modules behind a thin `kipp`, move-only, doccheck as the doc gate
- [fortran-refactor/03 FORD docstrings for the remaining Fortran sources](fortran-refactor/tickets/03-ford-docstrings.md): all 18 sources pass doccheck
- [fortran-refactor/04 Restyle FORD docstrings to the terse doc style](fortran-refactor/tickets/04-restyle-docstrings.md): one terse style across all 18 sources
- [fortran-refactor/05 Source the open doc items from the docstring pass](fortran-refactor/tickets/05-source-doc-items.md): constants sourced, MONASH seq layout documented, nine MONASH colour fields

## Not yet specified

## Out of scope
