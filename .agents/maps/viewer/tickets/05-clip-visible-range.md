# 05: Clip extraction and drawing to the visible model range

Type: implement
Status: closed
Blocked by: none
Spec: none

## What to do

Only models inside the visible range are extracted and drawn, so zoomed views skip work outside the window and fills stop bleeding past the plot.

## Done when

- [x] Draw time drops from about 0.089 s to about 0.034 s, and fills stay inside the plot.

## Log

- 2026-10-21: closed at the PLAN.md conversion: done. keppy commit 2555721. Carried from keppy as K32.
