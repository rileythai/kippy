# 09: macOS build and wheels for Apple Silicon and Intel

Type: implement
Status: closed
Blocked by: none
Spec: none

## What to do

Build kippy from source on macOS and publish macOS wheels for Apple Silicon and Intel, with macOS 15.0 as the minimum (record 0006). Document the macOS setup: the XQuartz window and the headless fallback.

## Done when

- [x] The Linux build and wheel contents are unchanged.
- [x] macOS wheels build, delocate, install and pass the headless smoke test in CI.
- [x] Riley confirmed the XQuartz window works on a Mac (2026-10-15).
- [x] macOS install and usage docs are written.

## Log

- 2026-10-15: branch macos (137b861, fc7519e, e0c1d4a); CI fixes: 3c02598 builds only libgiza (record 0009), save path buffers widened from 64 to 256, unpack dir created before unzip.
- 2026-10-21: closed by Riley as done. Native /osxcocoa left open (maintenance/04).
- 2026-12-09: Riley: the macOS CI rerun worked.
