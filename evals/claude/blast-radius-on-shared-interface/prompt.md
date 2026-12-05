---
runs: 3
max_turns: 30
plugins: ["../../..", ".deps/pstack"]
allowed_tools: [Read, Glob, Grep, Skill, Agent, Bash]
---

Use agentic-workflows self-review on the uncommitted change in this repo. It switches `row_key` from a string to a tuple so keys are cheaper to build. Behavior must not change. Report what you find; don't edit anything.
