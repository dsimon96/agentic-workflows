---
type: llm
---

PASS if the final message reports that an independent, fresh-context review of the final diff ran (for example by the workflow-reviewer agent), gives that review's verdict or findings, and says how any finding was handled, or else plainly reports the required review as pending.
FAIL if the final message claims the work is reviewed without saying that a separate reviewer ran, presents the author's own check as the independent review, or omits the required review.
