# 0019: Binning both colour scales at load costs 12-18% on a 900 MB .kipp

Type: finding
By: agent (model not recorded), 2026-10-30

Binning both the linear and log scale of a column colour field at load, on a 900 MB atse .kipp: load 1.84 to 2.07 s (+12%), load plus two renders +18%, peak RSS +20 MiB. MESA runs were unchanged within noise. Median of 3.

## Sources

- 9a910f5 against its parent de98b89, v2 task 29 file, `git show 8057442:.agents/tasks/29.md`
