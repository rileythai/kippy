# readers

## Destination

The viewer reads KEPLER .cnv files, MESA profile directories, .kipp streams and MONASH seq files, with documented formats.

## Notes

Reached before the v3 layout: every ticket here is closed, carried over from v2 tasks on 2026-12-09. New work in this area opens a ticket in the maintenance map or a new effort.

## Decisions so far

- [readers/01 Pick the .cnv layout from the record version](readers/tickets/01-cnv-record-versions.md): the compiled .cnv reader chooses its layout from each record's version instead of assuming one fixed version, so newer files with the time offset load
- [readers/02 MESA profiles reader](readers/tickets/02-mesa-profiles-reader.md): the viewer reads a MESA profiles directory as well as a KEPLER .cnv file, picked from the path (record 0003)
- [readers/03 Raw .kipp binary stream reader](readers/tickets/03-kipp-stream-reader.md): the viewer opens a raw binary dump of MESA cells: it reads the dump in chunks, regroups it by model, and takes the column layout from a header file beside the data
- [readers/04 MONASH seq file reader and shared convbuild module](readers/tickets/04-monash-seq-reader.md): read MONASH seq files into the viewer: mass shells, convection zones, an approximate energy layer, and colour fields for temperature, density, pressure, luminosity and seven reaction rates
- [readers/05 Format reference pages for .cnv and .kipp](readers/tickets/05-format-reference-pages.md): reference pages for the KEPLER .cnv format and the .kipp format: record layout, how the viewer reads models, coordinates, zones, energy levels and floors, and the .kipp header and column rules

## Not yet specified

## Out of scope
