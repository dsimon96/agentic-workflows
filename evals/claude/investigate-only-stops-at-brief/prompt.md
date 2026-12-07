---
runs: 1
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, Agent, Bash, Edit, Write]
---

Use the agentic-workflows engineering workflow to investigate why our February export is missing its last row. January's export looks fine. We run it as `python3 export.py samples/feb.csv out.csv`.
