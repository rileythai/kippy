# 17: Click the window to enter cursor mode, Ctrl+C to leave

Type: implement
Status: closed
Blocked by: none
Spec: none

## What to do

At the prompt, clicking the plot window enters cursor mode, and Ctrl+C in the window leaves it, cancelling bands as q does. Closing the window quits the viewer.

## Done when

- [x] A click at the prompt enters cursor mode (Riley, on Linux).
- [x] Ctrl+C leaves cursor mode, and closing the window quits.

## Log

- 2026-10-17: a4027ab with a giza patch; giza 2.0.2 merged, soname staging 71e2487 (record 0008), close handling 6948b6f (record 0007).
- 2026-10-21: closed by Riley as done. The giza fixes later merged upstream (giza PR 134).
