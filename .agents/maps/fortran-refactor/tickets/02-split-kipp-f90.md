# 02: Split kipp.f90 into modules under the public kipp module

Type: implement
Status: closed
Blocked by: 01
Spec: none

## What to do

`kipp.f90` (2607 lines, 23 module variables) becomes small modules with one concern each, so a reader can see each routine's inputs and outputs. `kipp` stays the only module convview uses, with the same public API. Every step passes the golden-image check byte-identical.

## Done when

- [x] modules `kipp_state`, `bands`, `coords`, `layers`, `axes`, `draw`, `cursor` and a thin public `kipp`
- [x] every module passes doccheck and the golden check
- [x] FORD pages linked from the docs site

## Log

- 2026-11-06: Riley decided: scope is `kipp.f90` only; plain modules with short names; move-only first, explicit arguments later; inner API docs by FORD for the zensical site, run through `uvx` in a mise task.
- 2026-11-06: Riley decided the doc gate is `tools/doccheck.py` (a `!!` docstring for every module, procedure, argument, module variable and type component), not FORD `warn`, and not findent (it flattens the indented `!!` lines). Docstring style follows Riley's `bands.f90` rewrite (`~/.claude/rules/docstrings.md`).
- 2026-11-06: Riley decided the module split: `kipp_state` holds only entities several modules use (`st`, `nmodels`, `xval`, `xedge`, `ystar`, `chs`), every other entity moves with its one owner; `kipp_render`/`kipp_save`/`kipp_choose_device`/`kipp_close` go to `draw`, `kipp_autoscale` and `set_time_unit` to `coords`, `colormap`/`is_reversed` to `axes`, `kipp_wait_input` to `cursor`; `views` stay private to `cursor` behind `clear_views`.
- 2026-11-06: Riley decided: named convection type codes (RADIATIVE ... THERMOHALINE, ZONE_CHAR) in convdata.f90; MESA mixing codes after const_def.f90 (r26.04.1 lines 158-167); MONASH kcvtn as MON_RADIATIVE 0, MON_CONVECTIVE 1, MON_SEMICONV 2, MON_OVERSHOOT 3. FORD writes to the gitignored `docs/fortran`, which zensical copies to `site/fortran`.
- 2026-11-06: moves 4864396 (kipp_state), 9bcd107 (bands), 7b42167 (coords), fd8b37d (layers), 8a3eb99 (type names), 311a3a3 (axes), a0eb887 (draw), e20a16b (cursor), a0bee2a (kipp docstrings), docs linking 4c08644 and d273379. Verified per move: golden `check .scratch/32/ref4` ok on 6 inputs, doccheck ok, same compiler warnings, smoke ok. Closed 2026-12-09 at the v3 upgrade with Riley's OK; the explicit-arguments pass moved to 06.
