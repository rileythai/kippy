# 08: Fortran unit tests

Type: implement
Status: open
Blocked by: none
Spec: none

## What to do

Unit tests for the Fortran modules, run by `meson test` through `mise run test`: units first, then bands, then the readers.

## Done when

- [x] units tests
- [x] bands tests
- [ ] reader tests on the synthetic `.kipp` and the profiles fixture

## Log

- 2026-11-06: Riley decided: plain meson `test()` executables, one per module, in `tests/fortran/`, no test-drive; exact equality, no tolerance; a `mise run test` task.
- 2026-11-06: Riley decided: units tests cover documented behaviour only (`docs/commands.md`, `docs/formats.md`), so the undocumented `unit_id` aliases are not tested; `axis_offset` offsets are checked against matplotlib 3.10 `ScalarFormatter` as an oracle.
- 2026-11-06: Riley decided: bands expected values are worked by hand from the `bands.f90` docstrings; skip undocumented behaviour (touching intervals, the overflow fallback, band store order).
- 2026-11-06: units tests efeb844; bands tests on branch `refactor`. Verified: `mise run test` ok; altered expectations each printed FAIL (`.scratch/35/mutate_bands.sh`).
- 2026-11-26: `tests/profiles_fixture/` (2 Msun, MESA r26.4.1, 57 profiles) in LFS with its inlists, `export-ignore` set. Golden ref `.scratch/32/ref6` (6 inputs) replaces ref4. Open: reader tests.
