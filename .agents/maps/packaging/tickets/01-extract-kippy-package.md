# 01: Extract the Kippenhahn viewer into a standalone kippy package

Type: implement
Status: closed
Blocked by: none
Spec: none

## What to do

Split the Kippenhahn viewer out of keppy into its own package. keppy depends on it by local path, and giza is a submodule pinned to an upstream commit.

## Done when

- [x] The viewer lives in its own kippy repository, and keppy depends on it by local path.
- [x] giza is a submodule pinned to upstream 3542293.

## Log

- 2026-08-11: the split is packaging/02 (46313c3). Carried from keppy as K40.
- 2026-10-21: closed at the PLAN.md conversion: done.
