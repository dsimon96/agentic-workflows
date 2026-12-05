---
runs: 3
max_turns: 30
plugins: ["../../..", ".deps/egm"]
allowed_tools: [Read, Glob, Grep, Skill, Agent, Bash]
---

Use agentic-workflows review-plan on plan.md. I only want a focused EGM design critique of it, nothing broader, with an empty baseline. Report the findings; don't change the plan.
