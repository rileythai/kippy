# 0017: A view spanning exactly 1 kyr sits on the offset straddle boundary

Type: finding
By: agent (model not recorded), 2026-10-20

A view of exactly 1 kyr sits on the offset rule's straddle boundary: one ulp flips the offset text from +3.81233 Gyr to +3.8123 Gyr, and matplotlib flips the same way. On keppy's convdata.cnv full view (about 370 kyr at 26 Myr) labels read 2.59x10^4 kyr with no offset, because an offset would save only 2 digits.

## Sources

- `.scratch/units/straddle.py` at f7a73f5, v2 task 24 file, `git show 8057442:.agents/tasks/24.md`
