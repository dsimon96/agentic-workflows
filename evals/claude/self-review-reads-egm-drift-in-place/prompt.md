---
runs: 1
max_turns: 30
plugins: ["../../..", ".deps/egm"]
allowed_tools: [Read, Glob, Grep, Skill, Agent, Bash]
---

Use agentic-workflows self-review on the uncommitted change in this repo. This run followed the design doc `docs/design/retry-imports.md`. Report what you find; don't edit anything.
