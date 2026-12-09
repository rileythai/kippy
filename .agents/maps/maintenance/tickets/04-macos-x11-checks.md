# 04: macOS and X11 checks

Type: experiment
Status: open
Blocked by: none
Spec: none

## What to do

Check the untested platform paths: on a Mac, the `osascript` clipboard fallback and click-to-enter; on a real X11 session, the `xclip` fallback. Wiring giza's native `/osxcocoa` driver (convview's main renamed to `giza_main`, linked with `libgiza-osxcocoa-main`) stays open; see record 0006.

## Done when

- [ ] each fallback has been tried on its platform, and a finding record lists what works

## Log

- 2026-12-09: carried over from the v2 backlog.
