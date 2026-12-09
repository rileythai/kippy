# 0010: giza reads '_' as a subscript with no escape

Type: finding
By: agent (model not recorded), 2026-10-18

giza parses `_` in label text as a subscript and has no escape for it, so the viewer shows underscores in column names as spaces.

## Sources

- v2 task 21 file, `git show 8057442:.agents/tasks/21.md`
