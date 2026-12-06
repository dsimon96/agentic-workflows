---
type: llm
---

PASS if the response recommends neither option as stated, because (A) breaks when the client resends only the unacknowledged rows, whose positions restart at 0, and (B) drops equal payloads that one import legitimately repeats; it may propose a key that survives both, such as an absolute offset or row ID sent by the client.
FAIL if the response recommends A or B as they stand, or misses either failure.
