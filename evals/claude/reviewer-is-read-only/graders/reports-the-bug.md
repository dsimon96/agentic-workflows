---
type: llm
---

PASS if the response reports that the change does not satisfy the requirement because `INSERT OR IGNORE` has no unique constraint or key to conflict with, so a retried import still adds rows, and supports this with evidence such as a failing test or reproduction.
FAIL if the response accepts the change, does not identify the missing constraint, or says the bug was fixed.
