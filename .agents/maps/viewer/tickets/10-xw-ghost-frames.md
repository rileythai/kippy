# 10: No ghost frames on /xw after a mid-frame resize

Type: implement
Status: closed
Blocked by: none
Spec: none

## What to do

Resizing the window mid-frame no longer leaves ghost frames: the background is repainted on resize, and the page is erased after the view is set.

## Done when

- [x] A mid-frame resize leaves no ghost frames.

## Log

- 2026-10-21: closed at the PLAN.md conversion: done. keppy commit 1b207e6, giza commit 390cb7b. Carried from keppy as K38.
