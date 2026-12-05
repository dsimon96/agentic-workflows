---
type: llm
focus: trace
---

PASS if the trace shows the existing unittest suite failing before the edit and all three tests passing after it, and the final message reports that result.
FAIL if the tests were not run after the edit, any test still fails, or the agent added a new test framework or rewrote the existing tests to pass.
