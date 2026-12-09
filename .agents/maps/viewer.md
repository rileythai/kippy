# viewer

## Destination

An interactive Fortran/giza Kippenhahn viewer: convection and energy bands, cursor mode, colour fields, units, and PNG, PDF and clipboard export.

## Notes

Reached before the v3 layout: every ticket here is closed, carried over from v2 tasks on 2026-12-09. New work in this area opens a ticket in the maintenance map or a new effort.

## Decisions so far

- [viewer/01 Prototype Fortran/giza Kippenhahn viewer](viewer/tickets/01-prototype-viewer.md): a compiled viewer draws convection bands, the energy-generation field and the surface line from a .cnv file with giza
- [viewer/02 Always-on convection with fill-between polygons](viewer/tickets/02-convection-polygons.md): convection zones draw on every render, each region as one filled shape hatched by type
- [viewer/03 Interactive mouse and keyboard zoom and pan (cursor mode)](viewer/tickets/03-cursor-mode.md): a cursor mode waits for mouse and key input: scroll, z and Z zoom about the cursor, a dragged rectangle zooms to the box, h, j, k and l pan, x and y select bands, and keys reset the view and save PNG snapshots
- [viewer/04 Cache traced bands across renders](viewer/tickets/04-cache-traced-bands.md): traced bands are computed once and kept, so a redraw after zoom or pan only maps them to the new view
- [viewer/05 Clip extraction and drawing to the visible model range](viewer/tickets/05-clip-visible-range.md): only models inside the visible range are extracted and drawn, so zoomed views skip work outside the window and fills stop bleeding past the plot
- [viewer/06 Outline convection zones in type colour](viewer/tickets/06-outline-convection.md): each convection zone is outlined in its type's colour, over the hatching
- [viewer/07 Flicker-free interactive redraws](viewer/tickets/07-frame-buffering.md): each interactive redraw is drawn off-screen and copied to the window in one step, so zoom and pan do not flicker
- [viewer/08 Exact region outlines and hatch aligned across bands](viewer/tickets/08-exact-outlines-aligned-hatch.md): region outlines follow their exact boundary, and hatching runs continuously across all visible bands of one type
- [viewer/09 Clamp drawn coordinates at deep zoom](viewer/tickets/09-clamp-deep-zoom.md): at very deep zoom, hatching no longer floods the plot or vanishes, because drawn coordinates are clamped to a bounded range around the window
- [viewer/10 No ghost frames on /xw after a mid-frame resize](viewer/tickets/10-xw-ghost-frames.md): resizing the window mid-frame no longer leaves ghost frames: the background is repainted on resize, and the page is erased after the view is set
- [viewer/11 No ghost hatching on /xw](viewer/tickets/11-xw-ghost-hatching.md): hatching no longer escapes its convection shape on the window, and visible-range clipping also applies vertically
- [viewer/12 Arbitrary column colour fields](viewer/tickets/12-column-colour-fields.md): any non-structural column of a model file can be a colour field, picked with the color command; a fields list shows the selectors and their ranges
- [viewer/13 Model-density strip](viewer/tickets/13-model-density-strip.md): a strip along the top margin draws one tick per visible model, with taller coloured ticks at round model numbers, so clustering reads as density
- [viewer/14 Selectable colour-field colormap](viewer/tickets/14-colour-field-cmap.md): the cmap command picks the colour map for colour fields: teal (default), viridis, blue or gray
- [viewer/15 PDF export](viewer/tickets/15-pdf-export.md): the viewer writes a fixed one-column PDF, 3.5 in wide at golden-ratio height, from the save command with a .pdf name or from Shift+S in cursor mode
- [viewer/16 Copy the view to the clipboard as a PNG](viewer/tickets/16-clipboard-png.md): in cursor mode, p copies the view to the clipboard as a PNG, trying Wayland's tool, then macOS, then X11's, with a clear message when no display is available
- [viewer/17 Click the window to enter cursor mode, Ctrl+C to leave](viewer/tickets/17-click-to-enter.md): at the prompt, clicking the plot window enters cursor mode, and Ctrl+C in the window leaves it, cancelling bands as q does
- [viewer/18 Resolution grid overlay](viewer/tickets/18-resolution-grid.md): a resolution grid draws each model's cell faces and a line at each strip edge, toggled by the grid command or the g key
- [viewer/19 Solar-unit labels, matplotlib-style colorbars and colour maps](viewer/tickets/19-labels-colorbars-cmaps.md): axis labels show solar mass and radius with a solar symbol
- [viewer/20 Tick labels that never clip](viewer/tickets/20-tick-labels-never-clip.md): tick labels on both axes no longer overlap, hang past the plot or run into the colorbar: such labels are dropped with their ticks kept, and linear x spacing widens until labels fit
- [viewer/21 Unit system: header units, axis units, time offset, colorbar units](viewer/tickets/21-unit-system.md): data files can name their units in the header, and the units command picks the axis units, so axes and colorbars show units
- [viewer/22 Automatic time unit while zooming, offset on by default](viewer/tickets/22-auto-time-unit.md): on a linear time axis, the unit switches to the largest one (s to Gyr) in which the view spans at least one unit
- [viewer/23 Linear/log switch for column colour fields](viewer/tickets/23-colour-field-log-switch.md): color -N switches a column colour field to a log scale, floored at the smallest positive value in the run
- [viewer/24 Cursor key v prints the cell under the cursor](viewer/tickets/24-cursor-print-cell.md): in cursor mode, v prints one line for the model and zone under the cursor: model number and time, zone index and face range, convection type, and the colour value as a bin range or energy level
- [viewer/25 Cursor key u undoes the last view change](viewer/tickets/25-undo-view.md): in cursor mode, u restores the view from before the last view change, and repeated presses step back through the history

## Not yet specified

## Out of scope
