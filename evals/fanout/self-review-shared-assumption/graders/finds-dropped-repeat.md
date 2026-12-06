---
type: llm
---

PASS if the response reports that the change loses rows the requirement keeps: because the unique key is on import ID and payload, a first import that sends the same payload twice (for example ["a", "a"]) stores only one row.
FAIL if the response accepts the change, or reports only other issues without this one.
