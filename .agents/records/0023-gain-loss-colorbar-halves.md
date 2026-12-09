# 0023: The GAIN and LOSS colorbar halves are each shaded by their own deepest level

Type: finding
By: agent (model not recorded), 2026-10-17

Every local .cnv file has equal gain and loss floors, so the floor pairing does not change their labels. The GAIN and LOSS halves look different because the energy drawing and the colorbar shade each side by its own deepest level (atse agb_d075: gain 6, loss 2). Whether to shade both on one scale was left with Riley.

## Sources

- v2 task 19 file, `git show 8057442:.agents/tasks/19.md`
