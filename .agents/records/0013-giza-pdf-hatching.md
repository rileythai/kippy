# 0013: PDF hatching is bolder than on screen because giza fixes hatch spacing in device units

Type: finding
By: agent (model not recorded), 2026-10-06

giza hard-codes hatch spacing and line width in device units, so hatching in the one-column PDF is bolder than on screen. Changing it needs a giza patch.

## Sources

- v2 task 13 file, `git show 8057442:.agents/tasks/13.md`
