---
runs: 1
max_turns: 20
allowed_tools: [Read, Glob, Grep, Skill, Edit, Write]
---

Use the engineering workflow for this one. Imports sometimes get retried after a timeout and we get duplicate rows. Fix it.
