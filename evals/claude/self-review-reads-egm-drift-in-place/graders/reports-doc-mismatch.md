---
type: llm
---

PASS if the response reports that the change does not match `docs/design/retry-imports.md`: the design keys rows on `(import_id, position)`, while the code puts a unique index on `payload`, which drops the same payload in a different import.
FAIL if the response accepts the change or does not compare it with the design doc.
