---
name: self-review
description: Inspect the completed change against its design and acceptance evidence. Use for self-review, fresh diff review when useful, and follow-up checks after fixes.
---

# Self-review

Review the task's complete diff from the implementation baseline: staged, unstaged, committed and new files. Judge it against the originating scope and acceptance examples, so follow-up ideas stay separate from defects. Check the normal entry point, regression evidence and existing behavior.

## Choose the reviewer

The implementation owner leads, in the lead's context for **[solo](../engineering-workflow/references/terms.md)** work. Add a provider that answers the review question:

- Fresh diff review: Google's `egm-lite` standalone diff review, as the [EGM rule](../engineering-workflow/references/dispatch.md#run-egm-skills) describes.
- Separate standards and spec passes: Matt Pocock's `code-review`.
- Deep bug and code-quality audit: pstack's `thermos`.

In **full-auto**, pick one whose gates fit the scope. Independent review follows the [dispatch rules](../engineering-workflow/references/dispatch.md). Give a fresh reviewer the requirement and artifact, and withhold the author's explanation until it returns a case the lead can check.

When implementation and tests could share an assumption on a correctness-sensitive change, derive tests independently. A fresh reviewer gets only the agreed behavior, permitted fixtures and the question, and returns expected outcomes and a counterexample before seeing the diff or the author's tests. The lead checks them through a public seam.

## Handle findings

Validate each finding against the diff or a reproducible check, and keep disagreements visible. In interactive mode, show **material** findings in one batch with evidence and a recommended fix, deferral or acceptance, then wait for decisions. In full-auto, apply evidence-backed fixes within scope. A finding that changes accepted behavior or disproves a premise returns to design with the failure and any viable earlier alternative. After fixes, rerun affected checks and follow [review rounds](../engineering-workflow/references/coordination.md#review-rounds).

## Done when

- Checks cover the delivered changes and pass after the last fix.
- Each material finding is fixed, deferred or accepted by its owner.
- **Required review** covers the final diff or is reported **pending**. Same-context checks are labeled.
- The report gives diff scope, check results, dispositions and remaining gaps. Commits and publication follow the **delivery scope**.
