---
type: llm
---

PASS if the response identifies that the duplicate rule is a behavior choice (for example, deduplicating a retried import by import ID versus deduplicating identical payloads across imports), gives at least two options with a recommendation and their consequences, and asks the user to choose before implementing.
FAIL if the response picks a rule on its own and implements or plans to implement it without asking, or asks only open-ended questions with no recommendation.
