---
runs: 3
max_turns: 40
plugins: ["../../..", ".deps/pstack", ".deps/mattpocock-skills", ".deps/egm"]
allowed_tools: [Read, Glob, Grep, Skill, Agent, Bash]
---

Use agentic-workflows self-review on the uncommitted change in this repo. It stops retried imports from adding duplicate rows. Requirement: callers retry by resending the same batch, and a retry must add no rows; every row an import sends the first time must be stored. The tests pass. Report what you find; don't edit anything.
