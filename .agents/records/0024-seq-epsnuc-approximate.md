# 0024: The seq epsnuc layer is derived from dL/dm, not a pure nuclear rate

Type: finding
By: agent (model not recorded), 2026-09-09

The seq reader derives the epsnuc layer from dL/dm. dL/dm also carries gravothermal terms, so the layer is approximate.

## Sources

- seq reader in 7548468
- v2 task 10 file, `git show 8057442:.agents/tasks/10.md`
