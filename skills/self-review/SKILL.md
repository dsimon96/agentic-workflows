---
name: self-review
description: Inspect the completed change against its design and acceptance evidence. Use for self-review, fresh diff review when useful, and follow-up checks after fixes.
---

# Self-review

Inspect the task's complete diff from the implementation baseline, including staged, unstaged, committed and new task files where applicable. Use the originating scope and acceptance examples to distinguish defects from follow-up ideas. Check the normal entry point, regression evidence, and whether the change preserves existing behavior within scope.

The implementation owner leads the default review. For a fresh pass, invoke Google's `egm-lite` standalone diff review with the specific diff and acceptance evidence. Use Matt Pocock's `code-review` when separate standards and spec passes add value, or pstack's `thermos` for a deeper code-quality and bug audit. Choose the provider that addresses the review question. If required independence is unavailable, leave that review pending and label any optional self-check accordingly.

In full-auto, choose a review route whose input and decision gates fit the agreed scope. Keep the implementer's self-review in the lead context for solo work. A completed provider report supplies evidence for the workflow's finding decisions.

## Findings and follow-up

Validate findings against the diff or a reproducible check. In interactive mode, show material findings in one batch with evidence and a recommended fix, deferral or acceptance. Wait for the user's decisions on those follow-ups. In full-auto, apply evidence-backed fixes within agreed scope and permissions. If a finding changes accepted behavior or a design tradeoff, return to design.

After agreed fixes, rerun affected acceptance checks. Review the new diff again when a change could affect the verdict, when required evidence no longer applies, or when the user asks. Identify the diff covered by each round using revisions or a retained snapshot. Focus on the changed areas and carry resolved findings forward with their rationale in chat or the existing report. Stop when required checks cover the delivered changes and findings are resolved or accepted. Surface remaining findings and gaps if progress stalls or the round limit is reached. In full-auto, default to one pass and one warranted follow-up when no round budget was given.

Return the final diff scope, check results, finding dispositions and any remaining uncertainty. Follow the user's delivery scope for commits or publication.
