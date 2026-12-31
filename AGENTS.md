# AGENTS.md

## Project

**kippy** — A native Fortran/giza Kippenhahn viewer for KEPLER `.cnv` convection
output (and MESA profile directories), split out of
[keppy](https://github.com/rileythai/keppy) as a standalone, pip-installable
package.

The plotting core is compiled Fortran (`kipp.f90`) linked against the bundled
[giza](https://github.com/danieljprice/giza) plotting library (a git submodule).
Python drives the compiled executables as subprocesses. Key areas:

- **Reader**: `.cnv` binary reader (`convload.f90`/`convdata.f90`/`typedef.f90`) plus the MESA profiles, `.kipp` and `.h5` readers (`mesaload.f90`, HDF5 calls in `h5file.c`)
- **Viewer core**: `kipp.f90` band tracer + giza rendering; `convview.f90` stdin REPL
- **Build**: meson-python compiles the Fortran and builds the giza submodule on first build (`tools/build_giza.py`)
- **Python API**: `kippy.view`/`kippy.dump` launchers + `convview`/`convdump` console scripts (`src/kippy/_cli.py`)

Index: @.agents/INDEX.md

## Conventions

### Building

The build uses meson / ninja via meson-python and compiles giza on first build,
so a Fortran toolchain, giza's backends and HDF5 are required:

- `gfortran`, `meson`, `ninja`
- `cairo`, `libx11`, `freetype2` development packages (giza backends)
- `hdf5` development package, 1.10 or newer

```bash
# clone with submodules (or: git submodule update --init --recursive)
git clone --recurse-submodules <url> kippy

# editable install into a venv
uv pip install -e .        # or: pip install .
```

`libgiza.so.2` installs under `kippy/bin`; the python launchers inject that dir
on `LD_LIBRARY_PATH` because meson-python leaves the giza custom-target rpath
unpatched. Do not remove that injection without an equivalent rpath fix.
On macOS the library is `libgiza.2.dylib`; `tools/build_giza.py` resets its
install name to `@rpath/...` so the `@loader_path` rpath resolves it.

### Using kippy from another project

Editable install into another project's venv: add meson-python, meson and ninja to that venv, then run
`uv pip install --python .venv/bin/python --no-build-isolation --force-reinstall -e ~/projects/kippy`.
Without `--no-build-isolation` every import fails: the import hook points at a deleted temp ninja.

Docs: `mise run docs:serve` previews the zensical site, `mise run docs:build` builds it into `site/`.

## Agent context

`.agents/` belongs to the agent. The rest of the repo belongs to the user. `.agents/INDEX.md` loads every session and links the rest. Each kind of file has a skill that holds its format and rules.

- `.agents/maps/<effort>.md`: one map per effort (wayfinder skill).
- `.agents/maps/<effort>/tickets/NN-<slug>.md`: one ticket per unit of work, numbered from 01 within its effort (ticket skill).
- `.agents/specs/<slug>.md`: specs that tickets point to (to-spec skill).
- `.agents/records/NNNN-<slug>.md`: decision and finding records, one line each in `.agents/records/INDEX.md` (records skill).
- `.agents/GLOSSARY.md`: the project's domain language (glossary skill).
- `.agents/notes/`: other notes that outlive a ticket.
- `.scratch/<effort>/`: throwaway scripts and outputs, gitignored. Code worth keeping moves into the repo through a ticket.

### Tickets

- The `Status:` line is `open`, `blocked`, `closed` or `dropped` (out of scope). Why a ticket closed or was dropped goes in its Log.
- The session-start hook prints the open and blocked tickets and flags those with no commit or edit in 14 days. Ask the user to close or keep each one.
- A choice nobody made blocks the ticket. Return it to the user.
- Record a user decision in its ticket when it is made, with the date.
- At the end of a ticket or session, follow the ticket skill's wrap-up.

### Commits

Tickets, maps, specs and records go in the commit of the work they record. Work in progress is committed as `wip:` (wrapwip skill). Agent management with no code change gets a `chore(agents)` commit.

### Code comments

Comments must read without `.agents/`. Cite papers, equations or user-facing docs, never ticket numbers or agent files. Put the ticket (`<effort>/NN`) in the commit message body. The pre-commit hook rejects task ids and agent paths in added comments: fix the comment and commit again. Never commit with `--no-verify`.

## Errors

- Code, logic or type errors: fix them and continue.
- Environment, access or network errors you cannot fix in one attempt: stop, report the blocker to the user and note it in the ticket.
