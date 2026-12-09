# 0001: Python drives the compiled viewer as subprocesses, no FFI

Type: decision
By: Riley, 2026-08-11

The Python API (`kippy.view`, `kippy.dump` and the `convview`/`convdump` console scripts) runs the compiled Fortran executables as subprocesses and binds no Fortran or C into Python. Any change to the Python interface goes through the executables' command line and stdin REPL.

## Sources

- AGENTS.md "Standing decisions" at 8057442 (dated 2026-08-11)
- launchers in `src/kippy/_cli.py` since 46313c3
