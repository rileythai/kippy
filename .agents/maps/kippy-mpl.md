# kippy-mpl

## Destination

A spec, `.agents/specs/kippy-mpl.md`, for the optional `kippy[mpl]` extra that embeds a kippy render in a matplotlib axis, so a Kippenhahn diagram shares its x axis with other panels (e.g. log dt against time).

## Notes

Planning map: its tickets end in decisions and findings; the last one writes the spec. Grill tickets load the grilling and domain-knowledge skills. Python still drives convview as a subprocess (record 0001).

Settled while charting, Riley, 2026-12-09:

- One fixed figure per call: kippy renders once at the view the commands set; no live re-render on matplotlib zoom.
- Riley brings the other panels' data; kippy only draws the diagram.
- Optional extra `kippy[mpl]`, matplotlib imported only when used.
- convview renders the plot area alone (no margins, axes, labels, colorbar or model strip) to a vector PDF, plus a sidecar with the drawn bounds. The pair is cached; cache dir is an argument, default `./__kippy__/`.
- The axis shows a raster preview of the cached PDF; a `kippy.savefig` stitches the vector PDF into the saved figure (pypdf, BSD-3). Preview rasteriser is pypdfium2 or pymupdf, picked on the prototype's evidence; pymupdf is AGPL-3.0, kippy is LGPL-3.0+ (record 0004).
- Matplotlib draws the colorbar from the colour map, range and scale in the sidecar.
- Bounds come back in the x unit the caller passes (`xunit=`), time offset off.
- kippy fixes the axis aspect ratio (set_box_aspect); the layout sets the width; kippy renders at that physical size, since giza's hatch spacing and line width are in device units (record 0013).
- What to draw is given as REPL commands, as `kippy.view(commands=...)` takes them.
- The caller sets axis labels; the sidecar reports units only.

matplotlib 3.11.2 has no SVG or PDF reader (imread goes through Pillow), so a vector render cannot sit in an axis as vectors, checked 2026-12-09. giza has an SVG driver; this map uses PDF because the stitch needs it.

## Decisions so far

## Not yet specified

- Legends for the energy bands and convection hatching types.
- Several kippy panels in one figure (different runs or fields), and how they share the cache.
- Behaviour in Jupyter inline and widget backends.
- Cache pruning beyond the key.

## Out of scope

- Live re-render on matplotlib zoom or pan (Riley chose one fixed figure, 2026-12-09).
- Per-model data columns from kippy for the other panels (Riley brings their own data, 2026-12-09).
- Drawing the diagram as native matplotlib shapes (rejected for a cached vector render plus raster preview, 2026-12-09).
