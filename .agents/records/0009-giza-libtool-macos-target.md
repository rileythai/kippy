# 0009: giza's libtool skips -undefined suppress when MACOSX_DEPLOYMENT_TARGET is 11 or later

Type: finding
By: agent (model not recorded), 2026-10-14

giza's libtool 2.4.6 adds `-undefined suppress` on darwin only when `MACOSX_DEPLOYMENT_TARGET` is unset or 10.x. cibuildwheel always sets it, so linking `libgiza-osxcocoa-main` failed with `giza_main` undefined. kippy builds only `libgiza.la` and `giza-fortran.lo`, which avoids that library.

## Sources

- fix in 3c02598
- v2 task 18 file, `git show 8057442:.agents/tasks/18.md`
