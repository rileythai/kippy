# 05: Source the open doc items from the docstring pass

Type: implement
Status: closed
Blocked by: 03
Spec: none

## What to do

Close the open documentation items from the docstring pass. The solar mass and radius constants are described as used in KEPLER, and the luminosity constant as from seqdump (value unchanged). The formats page gets the MONASH seq record layout, and the nine MONASH values become colour fields. Convtype fields KEPLER leaves undescribed are called other KEPLER-specific terms.

## Done when

- [x] The solar mass, solar radius and luminosity constants are sourced in their docs.
- [x] The formats page gives the MONASH seq record layout and the convtype wording.
- [x] Nine new MONASH colour fields (Internal_energy, Convective_velocity, X_H, X_He3, X_He4, X_C, X_N, X_O, X_Other) render from a seq file.
- [x] The docs build, doccheck on 18 files, `mise run test` and the golden check on six inputs pass.

## Log

- 2026-11-26: closed: constants sourced, MONASH record documented, nine new colour fields.
