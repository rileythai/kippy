# 03: Browse long runs through an overview that reloads on zoom

Type: implement
Status: blocked
Blocked by: 01
Spec: .agents/specs/kipp-hdf5.md

## What to do

A run of more than 400k models opens as a thinned overview of the whole run. Zooming in reloads the visible models at full detail, and zooming out returns to the overview. The viewer shows when a view is thinned. It uses the model index of the HDF5 file to read only the models in view.

## Done when

- [ ] a run of 400k models, real or tiled from a real one, opens and browses within the desktop's memory
- [ ] a zoomed view draws the same image as the same view of a full load
- [ ] load, zoom and pan times are measured and recorded
- [ ] inputs small enough to load whole draw as before (golden check)

## Log

- 2026-12-31: opened. Riley chose an overview with reload on zoom over loading a chosen model range.
- 2026-12-31: Blocked on Riley, not needed until 01 closes: how models are thinned, and which brief events the overview must never hide.
- 2026-12-31: extrapolated linearly from 6000 and 12000 models, a full load of 400k models needs 27-36 GB and a full view takes 20-30 s to draw (record 0029).
