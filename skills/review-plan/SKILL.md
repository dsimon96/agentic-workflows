---
name: review-plan
description: Use when the user asks whether an existing engineering plan is ready to implement, what an implementer would have to guess, or what could block handoff. Also use for design critique and follow-up review of a revised plan.
---

# Review and refine the plan

Use the selected design and the plan revision in scope. If the user asks to draft a plan here, use their agreed direction and distinguish the draft from its review outcome. A standalone draft request ends at the draft.

For a new plan or agreed changes to its prose, use pstack's `technical-writing` and `unslop` as described in the [design writing guidance](../design/references/writing.md). If the helper is unavailable in a standalone install, invoke those installed pstack skills directly. Preserve accepted requirements, evidence, and revision-specific review status.

When the selected design lives in chat or a ticket and the review provider needs a file, use a local snapshot of the selected design as its target. Give a new snapshot one clear `## Implementation Plan` heading when the selected EGM review needs a design and implementation split. Reuse a suitable plan file when available. Keep the existing ticket or doc as the primary record.

Run Google's `egm-review` as the [EGM rule](../engineering-workflow/references/dispatch.md#run-egm-skills) describes, with the target plan, exact review mode and permitted baseline explicitly supplied. Pass an empty baseline when no additional context is needed. For a focused review in versions with numbered stages, select stage 6 for self-containment, stage 7 for design critique, or stage 9 for implementation readiness. Check the installed version's mode before using a broader preset such as `feature_spec`. Use a multi-stage preset when the review questions warrant that scope. Run `egm-resolve` the same way when its interaction fits the requested finding resolution. A fresh reviewer gets the selected revision and permitted baseline without the authoring conversation, private rationale or prior verdicts. If required fresh review cannot run, return the draft and pending status and pause dependent work. Label an optional same-context pass separately.

For full-auto, check whether the installed entry point can complete the intended review without user gates. In versions where `uninterrupted` runs all five phases, use it only if that scope and cost fit. If a focused review finishes and the provider offers a next-stage gate, end the invocation at its completed report within the agreed scope. If a required review cannot complete without a user decision, surface that pending decision. An optional review can use a labeled same-context pass.

Distinguish a provider awaiting required input from a timeout, an incomplete report, or a host without fresh-context capability. Retain completed reports that still cover the requested revision and question. Resume only the pending review, after its prerequisite is met. Retry a failed read-only pass only when it is safe, its cause is understood or plausibly transient, and the budget permits.

## Findings and follow-up

Give each reviewer a named question and set criteria before the review. Validate the findings before proposing changes. Preserve evidence-backed disagreements that could affect a decision. In interactive mode, present material findings together with evidence, proposed fixes or deferrals, and consequences. Apply agreed refinements. In full-auto, resolve findings within the established behavior and permissions. If a finding disproves a design premise, return to design to reassess retained alternatives, or to investigation if the requirements or a shared premise are in doubt.

Match every round to the reviewed revision using its commit and path, retained snapshot or digest. Carry resolved findings and their rationale in chat or the existing report before a new round replaces any provider output. Run another focused round if the revision changes the basis of a finding, required evidence needs refreshing, or the user asks. Stop when required review applies and material findings are resolved or accepted. Surface unresolved findings if a user limit is reached, progress stalls, or required reviewers are unavailable. In full-auto, default to one pass and one warranted follow-up when no round budget was given.

Return the plan, review outcome, dispositions and any remaining decision. An end-to-end run can build within the accepted scope once the review gate is satisfied. A standalone review ends at this handoff.
