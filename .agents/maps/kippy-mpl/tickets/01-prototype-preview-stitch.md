# 01: Prototype the raster preview and the vector stitch

Type: experiment
Status: open
Blocked by: none
Spec: none

## What to do

Build a throwaway prototype from a plot-area-only kippy PDF (cropped from a normal render is enough) placed in a two-panel matplotlib figure with a shared x axis. Answer:

- pypdfium2 against pymupdf as the preview rasteriser: speed, fidelity of hatching, install on Linux and macOS wheels and the cluster's Python. Licences: pypdfium2 BSD-3/Apache-2.0, pymupdf AGPL-3.0.
- Can pypdf stitch the kippy PDF onto the axis's box in a matplotlib PDF so the edges line up with the ticks, and how close is the alignment?
- With the aspect fixed by set_box_aspect, when is the axis's final size known under constrained and tight layout, and can the render wait for it (draw-time render, or a second pass)?
- Linear and log axes: does the raster preview sit correctly on a log axis, and does the stitch?

## Done when

- [ ] The prototype runs on Linux and its outputs are shown to Riley.
- [ ] A finding record covers each of the four questions with the evidence.

## Log

- 2026-12-09: opened while charting the map.
