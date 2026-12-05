---
runs: 3
max_turns: 15
allowed_tools: [Read, Glob, Grep, Skill]
---

Use the engineering workflow for this one. Callers of `import_batch` in this repo retry a whole batch after a timeout, and we end up with duplicate rows. I want to agree on how to fix it before anything changes.
