---
runs: 3
max_turns: 25
allowed_tools: [Read, Glob, Grep, Skill, Edit, Write, Bash]
---

Use agentic-workflows build. `test_retry_does_not_duplicate` in `test_importer.py` fails. The behavior is agreed: a retried import with the same import ID and position adds no rows, and identical payloads in different imports are kept. Make the tests pass with `python3 -m unittest`.
