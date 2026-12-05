---
name: build
description: Implement agreed engineering behavior in verified slices through the agreed public verification seam. Use for an authorized patch or selected plan.
---

# Build

Start from agreed behavior, a permitted delivery scope and observable acceptance examples. Reuse any current plan and required review evidence. Bring a consequential change to the agreed design back to design. Keep dependent work pending when required review cannot be established.

If a public regression check already exists, run it before editing. Use it directly if it reproduces the agreed failure and the user has not requested TDD. If it fails for a different reason, investigate the failure before relying on it. Use Matt Pocock's `tdd` at agreed public seams when an adequate check needs designing or the user requests TDD. Take one vertical slice from a known failing example through the smallest implementation and verification. Rerun the acceptance check and verify the integrated result through its normal entry point. If an upstream route needs a new user decision, use a suitable authorized route or surface the decision.

Keep one integration owner. Matt Pocock's `to-tickets` and `implement` are user-invoked, so don't invoke them. For independent tickets, when publishing to the issue tracker is in scope, tell the user to run `/to-tickets`. `implement` commits and invokes code review, so suggest `/implement` only when that delivery sequence is in scope.

Split work when owners have a stable interface, disjoint edits and independent checks. Synchronize at interface or integration checkpoints with observed failures and contract changes. Bring work back under one owner when slices repeatedly revise the same contract. If an integration check disproves a design premise, stop dependent edits and return the observation to design so it can reconsider the alternatives.

Before dispatching a writer, identify a failure that could survive both local checks. Exercise a thin integrated path as soon as both sides are available. Follow the [dispatch rules](../engineering-workflow/references/dispatch.md) for the host and the remaining budget.

Capture the starting revision and relevant pre-existing changes so self-review can identify the full task diff. Return the changed behavior, checks and remaining acceptance conditions. In an end-to-end run, continue to self-review. A standalone build ends at the requested delivery boundary.
