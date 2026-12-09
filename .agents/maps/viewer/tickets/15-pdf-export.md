# 15: PDF export

Type: implement
Status: closed
Blocked by: none
Spec: none

## What to do

The viewer writes a fixed one-column PDF, 3.5 in wide at golden-ratio height, from the save command with a .pdf name or from Shift+S in cursor mode. Label text is scaled to about 8 pt.

## Done when

- [x] save and Shift+S write the PDF, and PNG output is unchanged.

## Log

- 2026-10-06: verified on the seq fixture. Known limit: PDF hatching is bolder than on screen (record 0013).
- 2026-10-21: closed at the PLAN.md conversion: done.
