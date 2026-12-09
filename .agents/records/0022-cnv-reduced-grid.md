# 0022: KEPLER .cnv files store only some zones

Type: finding
By: agent (model not recorded), 2026-10-17

keppy's convdata.cnv holds 85 to 332 points per model, with a median neighbouring dm ratio of about 2.3 (max 1e9), so it does not store every KEPLER zone. The resolution grid on .cnv files is reduced accordingly. Inferred from the file.

## Sources

- `.scratch/cnv_coord_usage.py`, v2 task 20 file, `git show 8057442:.agents/tasks/20.md`
