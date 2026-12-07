---
name: self-review
description: Inspect the completed change against its design and acceptance evidence. Use for self-review, fresh diff review when useful, and follow-up checks after fixes.
---

# Self-review

1. Collect the task's complete diff from the implementation baseline: staged, unstaged, committed and new files.
2. If the diff changes a shared interface, a public API or code with callers outside the diff, run pstack's `blast-radius` now, before reviewing the diff. Call the Skill tool with "blast-radius", or read it in place where the host makes it [user-invoked](../engineering-workflow/references/dispatch.md#run-other-user-invoked-skills), as Cursor does. Its run on real callers is the check, and a manual caller search does not replace it. A contained patch with a direct public check skips this step. Blast-radius findings go through the finding handling below.
3. Review the diff against the originating scope and acceptance examples, so follow-up ideas stay separate from defects. Check the normal entry point, regression evidence and existing behavior. Check each explicit constraint from the request or route against the diff and the commands run.

## Choose the reviewer

The implementation owner leads, in the lead's context for **[solo](../engineering-workflow/references/terms.md)** work. Add a provider that answers the review question:

- Fresh diff review: Google's `egm-lite` standalone diff review, as the [EGM rule](../engineering-workflow/references/dispatch.md#run-egm-skills) describes.
- Separate standards and spec passes: Matt Pocock's `code-review`.
- Deep bug and code-quality audit: `thermos`, from pstack on Claude Code and from its own `thermos` plugin on Cursor.

In **full-auto**, pick one whose gates fit the scope. Independent review follows the [dispatch rules](../engineering-workflow/references/dispatch.md). Give a fresh reviewer the requirement and artifact, and withhold the author's explanation until it returns a case the lead can check.

When implementation and tests could share an assumption on a correctness-sensitive change, use holdout scenarios. A fresh reviewer gets only the agreed behavior, permitted fixtures, the public seam and the question. It writes expected outcomes and a distinguishing case before seeing the diff or the author's tests, then runs them against the revision. It returns each failing case with its evidence, and for the ones that pass only a count and the seam used, so fixes target the behavior rather than known cases. The lead verifies each failing case and handles it as a finding. After a fix, the lead reruns the failing cases. A warranted follow-up round sends a new fresh reviewer to derive and run a new set.

## Handle findings

Follow [handle findings](../engineering-workflow/references/coordination.md#handle-findings) and [review rounds](../engineering-workflow/references/coordination.md#review-rounds).

## Check the design doc for drift

When this run produced or followed a design doc, check that the doc still matches the code once findings are settled. Run Google's `egm-drift-report` as the [EGM rule](../engineering-workflow/references/dispatch.md#run-egm-skills) describes, with that one doc as its target, not the doc's whole directory. Mismatches are findings. If EGM's root can't be found, list "drift unchecked" as a remaining gap.

## Done when

- Checks cover the delivered changes and pass after the last fix. The report cites the [`verify`](../build/scripts/verify) pass line whose tree id matches `verify --tree` on the delivered tree.
- Each **material** finding is fixed, deferred or accepted by its owner.
- A design doc used in this run matches the code, or "drift unchecked" is listed as a gap.
- **Required review** covers the final diff or is reported **pending**. Same-context checks are labeled.
- Each explicit constraint from the request or route is met, or its breach is reported.
- The report gives diff scope, check results with the command, file or `verify` pass line behind each, dispositions and remaining gaps. Commits and publication follow the **delivery scope**.
