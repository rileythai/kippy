# 0011: The solar symbol uses giza's \odot marker, not U+2609

Type: finding
By: agent (model not recorded), 2026-10-18

Nimbus Roman, giza's default Times font, has no glyph for U+2609, so the solar mass and radius labels use giza's `\odot` escape, a vector marker that needs no font glyph.

## Sources

- v2 task 21 file, `git show 8057442:.agents/tasks/21.md`
