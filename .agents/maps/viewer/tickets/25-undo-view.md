# 25: Cursor key u undoes the last view change

Type: implement
Status: closed
Blocked by: none
Spec: none

## What to do

In cursor mode, u restores the view from before the last view change, and repeated presses step back through the history. Every cursor-mode view change counts. An axis change clears the history and a units change keeps it.

## Done when

- [x] After a scripted run, the PNG after u is byte-identical to the one before the undone action; a chain of five actions undoes one step at a time.
- [x] The command reference lists the key.

## Log

- 2026-11-05: 28338ff; 18 of 18 scripted checks pass, smoke ok.
- 2026-11-05: closed: checked by scripted PNG comparisons.
