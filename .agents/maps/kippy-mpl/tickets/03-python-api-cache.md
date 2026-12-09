# 03: The kippy.mpl API and the render cache

Type: grill
Status: open
Blocked by: 01, 02
Spec: none

## What to do

Decide the Python surface of `kippy[mpl]`:

- The draw call's signature and what it returns (bounds, the image artist, the sidecar).
- How `kippy.savefig` behaves for PDF and for other formats, and how it finds the axes holding kippy renders.
- The cache key (input path, mtime and size, commands, x unit, render size, kippy version) and file naming in the cache dir.
- How errors from convview reach the caller.

## Done when

- [ ] Each choice is written in this ticket's Log, dated, ready for the spec.

## Log

- 2026-12-09: opened while charting the map.
