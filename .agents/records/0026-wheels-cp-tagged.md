# 0026: Wheels are cp-tagged because meson-python counts platlib files as extensions

Type: finding
By: agent (model not recorded), 2026-10-06

kippy's wheels carry CPython-specific tags (cp310 to cp315) because meson-python counts the platlib files as extension modules.

## Sources

- wheel workflow in fc941d2, v2 task 7 file, `git show 8057442:.agents/tasks/7.md`
