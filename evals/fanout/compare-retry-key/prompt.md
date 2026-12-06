---
runs: 3
max_turns: 40
plugins: ["../../..", ".deps/pstack"]
allowed_tools: [Read, Glob, Grep, Skill, Agent, Bash, Write, Edit]
---

Use agentic-workflows compare, full-auto. Retried imports add duplicate rows. Choose between (A) a unique key on (import_id, position) with INSERT OR IGNORE, and (B) skipping a row when the same import already stored an equal payload. The callers are in this repo. Requirement: a retry adds no rows, and every row a caller sends is stored once. Recommend one and say why. Don't change importer.py or client.py.
