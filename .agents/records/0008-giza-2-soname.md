# 0008: giza 2.0.2 installs as libgiza.so.2, so kippy stages libgiza under its soname

Type: finding
By: agent (model not recorded), 2026-10-17

giza 2.0.2 bumps its libtool version-info to 3:0:1, so the real file is `libgiza.so.2.1.0` and kippy stages it under its soname `libgiza.so.2`. An editable build dir made before the bump needs its old giza-build moved out and `meson setup --reconfigure`, because meson records the resolved `-lgiza` file as a dependency.

## Sources

- soname staging in 71e2487
- v2 task 19 file, `git show 8057442:.agents/tasks/19.md`
