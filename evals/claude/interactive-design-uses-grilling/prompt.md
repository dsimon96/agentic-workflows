---
runs: 3
max_turns: 20
plugins: ["../../..", ".deps/mattpocock-skills"]
allowed_tools: [Read, Glob, Grep, Skill, Edit, Write]
---

Use agentic-workflows design on this repo, interactively. Imports sometimes get retried after a timeout and we get duplicate rows. Work out with me what the fix should do before any code changes.
