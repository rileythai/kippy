# 16: Copy the view to the clipboard as a PNG

Type: implement
Status: closed
Blocked by: none
Spec: none

## What to do

In cursor mode, p copies the view to the clipboard as a PNG, trying Wayland's tool, then macOS, then X11's, with a clear message when no display is available.

## Done when

- [x] On Wayland, p puts an 800x600 PNG on the clipboard; without a display it prints a clear failure.

## Log

- 2026-10-06: verified on Wayland with wl-copy (record 0014).
- 2026-10-15: macOS fallback added, checked on Linux with fake tools only; the macOS and X11 fallbacks are maintenance/04.
- 2026-10-21: closed at the PLAN.md conversion: done.
