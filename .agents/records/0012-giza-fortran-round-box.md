# 0012: giza's Fortran round and box bindings are unusable, so kipp binds the C functions

Type: finding
By: agent (model not recorded), 2026-10-18 (task 22 is undated; this is the date of task 21 on the same branch)

giza's Fortran `giza_round` passes x by reference to a by-value C argument, so `nsub` never returns, and `giza_box` narrows its steps to single precision, so ticks drift off their labels on deep zooms of large values. kipp binds both C functions directly.

## Sources

- v2 task 22 file, `git show 8057442:.agents/tasks/22.md`
