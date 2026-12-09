# 07: Publish to PyPI

Type: implement
Status: closed
Blocked by: none
Spec: none

## What to do

Publish kippy 0.1.0 to PyPI with a source distribution and CI-built Linux wheels, with the release metadata and licence files it needs.

## Done when

- [x] kippy 0.1.0 is on PyPI.
- [x] The sdist includes the giza submodule and its configure script, and twine's strict check passes.
- [x] All six x86_64 wheels (cp310 to cp315) install into fresh environments and render the seq fixture headless.

## Log

- 2026-10-06: metadata and URLs 30cc8b7, sdist exclusions f8e9174, wheel and PyPI workflow fc941d2, docs workflow 1994693. Local x86_64 wheel verified in a clean python:3.12-slim container.
- 2026-10-21: closed by Riley: v0.1.0 is on PyPI.
