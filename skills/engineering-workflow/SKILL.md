---
name: engineering-workflow
description: Coordinate installed Matt Pocock, pstack and Google EGM skills for engineering changes. Use to select stages, manage handoffs and adjust the agent and review budget.
---

# Engineering workflow

Start at the first unresolved decision and end at the user's requested deliverable. Use the host’s skill invocation mechanism with the provider and skill name below. Where invocation is instruction-based, load and follow the installed entry point in place so its relative resources resolve. If a stage's skill or required capability is unavailable, identify the blocked stage and continue only with independent in-scope work.

| Decision | Invoke | Handoff |
| --- | --- | --- |
| What should the change do? | Local `clarify` → Matt Pocock’s `grill-me` or `grill-with-docs` | Settled behavior and acceptance examples |
| Which design handles the consequential case? | Local `compare` → a direct comparison or pstack’s `arena`. Use Matt Pocock’s `tdd` for an executable probe | Recommendation, evidence and who owns the choice |
| Is the plan ready to hand off? | Use Matt Pocock’s `to-spec` if a written spec is needed, then local `review-plan` → Google EGM’s `egm-review` | Reviewed document, findings and open decisions |
| How do we deliver the agreed behavior? | Local `build` → Matt Pocock’s `implement` or `tdd` | Verified change within the requested delivery scope |

Carry the decision from comparison into planning. Resolve testable uncertainty with a focused probe. If the user owns the remaining choice, wait for their decision before committing effort to one design. If they delegated it, carry the selected design forward. Return to the decision owner if later findings materially change the accepted tradeoff.

## Choose the coordination pattern at each stage

Use only the stages needed for the deliverable. Keep the interview in one conversation. Compare cheap, reversible choices there too. When a consequential design choice survives that comparison, use isolated arena candidates. At a plan handoff, use a fresh EGM reader. During implementation, give one owner responsibility for the integrated result. Each stage skill defines when to expand and when to stop.

Apply a request such as “use three candidates” to comparison, or “give the revised plan a second read” to review. Reassess at transitions and honor changes mid-stage. A user-specified whole-task ceiling applies across stages. In that case, include nested workers and judges when estimating cost, reserve capacity for explicitly requested later stages, and surface conflicts before dispatch. Otherwise choose effort locally. A completed arena does not consume the next stage's opportunity for a fresh read.
