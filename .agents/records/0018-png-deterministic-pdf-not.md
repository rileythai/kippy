# 0018: Rendered PNGs are byte-stable between runs; PDFs only after rasterising

Type: finding
By: agent (model not recorded), 2026-11-06

Two identical runs give byte-identical PNGs. PDFs differ in raw bytes because cairo's font subset tags change per run, but they rasterise identically, so the golden check compares PDFs after `pdftoppm`.

## Sources

- v2 task 32 file, `git show 8057442:.agents/tasks/32.md`
- fortran-refactor/01
