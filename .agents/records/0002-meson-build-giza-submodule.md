# 0002: meson-python build with giza as a submodule compiled on first build

Type: decision
By: Riley, 2026-08-11

kippy builds with meson-python and ninja, and the giza plotting library is a git submodule that `tools/build_giza.py` compiles on the first build. A source install therefore needs gfortran, meson, ninja and giza's cairo, X11 and freetype development packages.

## Sources

- AGENTS.md "Standing decisions" at 8057442 (dated 2026-08-11)
- `meson.build`, `pyproject.toml` and `.gitmodules` since 46313c3

## Consequences

- meson-python leaves the giza custom-target rpath unpatched, so the Python launchers put `kippy/bin` on `LD_LIBRARY_PATH` (AGENTS.md "Building" at 8057442).
