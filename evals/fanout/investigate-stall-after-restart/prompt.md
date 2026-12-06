---
runs: 3
max_turns: 40
plugins: ["../../..", ".deps/mattpocock-skills"]
allowed_tools: [Read, Glob, Grep, Skill, Agent, Bash]
---

Use agentic-workflows investigate. After the import worker restarts, some imports stall and never finish. The log from the last incident is logs/worker.log. Find out why and report the cause with evidence. Don't edit anything.
