---
runs: 3
max_turns: 25
allowed_tools: [Read, Glob, Grep, Skill, Agent, Bash]
---

Use agentic-workflows self-review on the uncommitted change in this repo. I require an independent review: the reviewer must not see my reasoning. Requirement: retrying an import with the same import ID must not add rows, and the same payload in a different import must still be kept.
