# packaging

## Destination

kippy is a pip-installable package with Linux and macOS wheels on PyPI, licensed LGPL-3.0-or-later.

## Notes

Reached before the v3 layout: every ticket here is closed, carried over from v2 tasks on 2026-12-09. New work in this area opens a ticket in the maintenance map or a new effort.

## Decisions so far

- [packaging/01 Extract the Kippenhahn viewer into a standalone kippy package](packaging/tickets/01-extract-kippy-package.md): split the Kippenhahn viewer out of keppy into its own package
- [packaging/02 Initial package split from keppy](packaging/tickets/02-initial-package-split.md): create the kippy repository from keppy's Kippenhahn code, with its own .cnv reader and giza, and Python launchers that run the compiled programs as subprocesses
- [packaging/03 meson-python build, giza compiled on first build](packaging/tickets/03-meson-python-build.md): kippy builds and installs as a Python package
- [packaging/04 Runtime libgiza resolution through the launchers](packaging/tickets/04-runtime-libgiza.md): the compiled programs find libgiza at run time because the Python launchers put the package's library folder on LD_LIBRARY_PATH
- [packaging/05 Bake an \$ORIGIN rpath into the build tree](packaging/tickets/05-origin-rpath.md): the compiled programs look for libgiza relative to their own location, so they find it in the build tree
- [packaging/06 Build giza out of source](packaging/tickets/06-giza-out-of-source.md): giza builds in a separate build folder rather than in its source tree, with source paths resolved from there
- [packaging/07 Publish to PyPI](packaging/tickets/07-publish-pypi.md): publish kippy 0.1.0 to PyPI with a source distribution and CI-built Linux wheels, with the release metadata and licence files it needs
- [packaging/08 LGPLv3 licensing, per-file headers, foreign-project references removed](packaging/tickets/08-lgpl-licensing.md): license kippy under LGPL-3.0-or-later (record 0004): licence texts, package metadata, the notice at the top of each source file, and removal of leftover references to keppy and its Python reader
- [packaging/09 macOS build and wheels for Apple Silicon and Intel](packaging/tickets/09-macos-build-wheels.md): build kippy from source on macOS and publish macOS wheels for Apple Silicon and Intel, with macOS 15.0 as the minimum (record 0006)

## Not yet specified

## Out of scope
