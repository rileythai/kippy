# 01: Load float32 .kipp streams

Type: implement
Status: open
Blocked by: none
Spec: none

## What to do

`.kipp` streams written as float32 fail to load: the reader skips the sidecar's `dtype` line and always assumes float64. The blueloops runs write float32, so the viewer cannot open them.

## Done when

- [ ] a float32 `.kipp` stream loads and renders the same as its float64 copy
- [ ] a unit test or golden input covers the float32 case

## Log

- 2026-12-09: carried over from the v2 backlog.
