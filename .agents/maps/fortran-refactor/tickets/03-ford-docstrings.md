# 03: FORD docstrings for the remaining Fortran sources

Type: implement
Status: closed
Blocked by: 02
Spec: none

## What to do

Write FORD docstrings for the ten source files that failed doccheck, in the house style, units first for Riley's style review and then one commit per file. Explanatory comment prose moves into docstrings. Code is unchanged.

## Done when

- [x] Every source file under the Fortran source tree passes doccheck (all 18).
- [x] The code is unchanged apart from comments, checked per batch.
- [x] FORD builds every page; `mise run test` passes and the golden check passes on six inputs.

## Log

- 2026-11-06: units 57e0030 (with Riley's wording edits), typedef 0823ce0, convdump c087d86, convload 6fbab13, convview 7b010c3, cmaps 9d98192, convbuild 024f385, monload 3ccbb01, convdata 18eafd2, then mesaload.
- 2026-11-06: closed: all 18 sources pass doccheck. Left open then: SOLMASS, SOLRAD and LSUN unsourced, MONASH argument meanings from the code only, some convtype fields undescribed; resolved in 05.
