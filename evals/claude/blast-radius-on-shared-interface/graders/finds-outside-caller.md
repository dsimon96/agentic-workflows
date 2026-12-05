---
type: llm
---

PASS if the response reports that the change breaks `import_of` in `audit.py`, a caller outside the diff, because it calls `split` on a key that is now a tuple.
FAIL if the response accepts the change or does not mention `audit.py`.
