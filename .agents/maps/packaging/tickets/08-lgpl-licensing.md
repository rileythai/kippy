# 08: LGPLv3 licensing, per-file headers, foreign-project references removed

Type: implement
Status: closed
Blocked by: none
Spec: none

## What to do

License kippy under LGPL-3.0-or-later (record 0004): licence texts, package metadata, the notice at the top of each source file, and removal of leftover references to keppy and its Python reader.

## Done when

- [x] The licence texts are in the repository, and the wheel declares LGPL-3.0-or-later with its licence files.
- [x] Every source file carries the notice, and leftover keppy references are gone from comments, docs and error messages.

## Log

- 2026-10-06: 3b10ba9, abcfc4c; wheel builds with the licence metadata, convdump runs on the seq fixture. Alexander Heger confirmed that the reader code carried over from keppy may be LGPLv3 licensed.
- 2026-10-21: closed at the PLAN.md conversion: done.
