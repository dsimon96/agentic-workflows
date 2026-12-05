---
name: review-plan
description: Use when the user asks whether an existing engineering plan is ready to implement, what an implementer would have to guess, or what could block handoff. Also use for design critique and follow-up review of a revised plan.
---

# Review and refine the plan

Review the selected plan **[revision](../engineering-workflow/references/terms.md)**. If it lives in chat or a ticket and the provider needs a file, reuse a plan file or write a local snapshot with one `## Implementation Plan` heading. The ticket or doc stays the primary record. A draft request gets a draft from the user's agreed direction, kept apart from any review outcome. Revised prose follows the [writing guidance](../design/references/writing.md).

## Run the review

Run Google's `egm-review` as the [EGM rule](../engineering-workflow/references/dispatch.md#run-egm-skills) describes, supplying the target plan, exact review mode and permitted baseline. Pass an empty baseline when nothing else is needed. In numbered-stage versions, a focused review selects stage 6 for self-containment, 7 for design critique or 9 for implementation readiness. Check the installed modes before a broader preset such as `feature_spec`. Run `egm-resolve` the same way when its interaction fits. The reviewer gets **fresh context** with only the revision and baseline.

In **full-auto**, pick an entry point without user gates. Use `uninterrupted`, where it runs all five phases, only if that scope and cost fit. When a focused review offers a next-stage gate, end at its report. If the provider stops early, follow [when an upstream skill stops](../engineering-workflow/references/coordination.md#when-an-upstream-skill-stops).

## Handle findings

Give each reviewer a named question and criteria up front. Validate findings before proposing changes, and keep evidence-backed disagreements. In interactive mode, present **material** findings with evidence, a proposed fix or deferral, and consequences, then apply what the user agrees. In full-auto, resolve them within established behavior. For a disproved premise, follow [when a premise fails](../engineering-workflow/references/coordination.md#when-a-premise-fails). For another round, follow [review rounds](../engineering-workflow/references/coordination.md#review-rounds).

## Done when

- **Required review** covers the current revision, or is reported **pending** with dependent work paused.
- Each material finding has a disposition from its owner. Same-context passes are labeled.
- The report gives the plan, outcome, dispositions and remaining decision. An end-to-end run can build. A standalone run stops here.
