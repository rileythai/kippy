# 0006: macOS wheels target 15.0 and use the XQuartz /xw window

Type: decision
By: Riley, 2026-10-14

macOS wheels are built for macOS 15.0 and later, and the interactive window on macOS is giza's X11 `/xw` driver through XQuartz. giza's native `/osxcocoa` driver was not chosen because it needs convview's main program renamed to `giza_main` and linked against `libgiza-osxcocoa-main`. On 2026-10-15 Riley confirmed that the XQuartz window works on a Mac.

## Sources

- AGENTS.md "Standing decisions" at 8057442 (dated 2026-10-14)
- macOS decision table and log in the v2 task 18 file (`git show 8057442:.agents/tasks/18.md`)
- `MACOSX_DEPLOYMENT_TARGET = "15.0"` in `pyproject.toml` at 8057442; macOS wheels added in 21af55e

## Considered options

- giza `/osxcocoa`: a native window, at the cost of restructuring convview's main program. It is still open in the maintenance map.
