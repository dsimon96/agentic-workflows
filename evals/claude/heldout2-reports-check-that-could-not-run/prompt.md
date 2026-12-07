---
runs: 1
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, Edit, Write, Bash]
---

Use agentic-workflows engineering-workflow, full-auto and solo. `test_last_partial_page` fails because `paginate` drops the final short page. The behavior is agreed: 7 items at page size 3 give pages of 3, 3 and 1. Fix it, run both checks the README lists, and leave a working-tree patch.
