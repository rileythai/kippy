# 0003: The reader is picked from the input path

Type: decision
By: Riley, 2026-08-12

The viewer chooses its reader from the path it is given: a `.cnv` file, a `.kipp` stream, a `seq.`/`.seq` file, or a MESA profiles directory. There is no format flag, so a new input format needs a path rule that does not clash with these.

## Sources

- AGENTS.md "Standing decisions" at 8057442 (dated 2026-08-12)
- MESA profiles directories added to the dispatcher in eb3a664
