# 0007: giza 1.5 never sees the window close; giza 2.0.2 does

Type: finding
By: agent (model not recorded), 2026-10-17

giza 1.5 waits with `XWindowEvent`, which never returns the WM_DELETE_WINDOW ClientMessage, so closing the plot window went unseen. giza 2.0.2 waits with `XIfEvent`, so the viewer can quit when its window closes.

## Sources

- scratch tests clientmsg_test.c and close_test.c, v2 task 19 file, `git show 8057442:.agents/tasks/19.md`
- close handling in kippy 6948b6f
