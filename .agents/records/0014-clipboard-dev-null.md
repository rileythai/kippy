# 0014: The forked clipboard owner needs stdout and stderr on /dev/null

Type: finding
By: agent (model not recorded), 2026-10-06

When the viewer copies a PNG with a clipboard tool, the forked clipboard owner dies if its stdout or stderr is a captured pipe, and the clipboard reverts. Sending both to /dev/null keeps the copy.

## Sources

- verified with wl-copy and wl-paste, v2 task 15 file, `git show 8057442:.agents/tasks/15.md`
