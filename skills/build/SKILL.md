---
name: build
description: Implement agreed engineering behavior in verified slices using Matt Pocock's installed TDD and implementation skills. Use for an authorized patch or selected plan.
---

# Build

Start from agreed behavior, a permitted delivery scope and observable acceptance examples. Reuse any current plan and required review evidence. Bring a consequential change to the agreed design back to design. Keep dependent work pending when required review cannot be established.

Use Matt Pocock's `tdd` at agreed public seams. Prefer an existing failing check or reproduction when it captures the behavior. Take one vertical slice from a known failing example through the smallest implementation and verification. Check the integrated result through its normal entry point. In full-auto, prefer existing approved seams and checks. If an upstream route needs a new user decision, use a suitable authorized route or surface the decision.

Keep one integration owner. Use Matt Pocock's `implement-spec` for independent tickets only when its workflow for branches, reviews and issue closure fits the requested scope. Use `tdd` directly for working-tree patches. The installed `implement` also commits and invokes code review. Use it only when that delivery sequence is in scope.

Split work when owners have a stable interface, disjoint edits and independent checks. Synchronize at interface or integration checkpoints with observed failures and contract changes. Bring work back under one owner when slices repeatedly revise the same contract. If an integration check disproves a design premise, stop dependent edits and return the observation to design so it can reconsider the alternatives.

Capture the starting revision and relevant pre-existing changes so self-review can identify the full task diff. Return the changed behavior, checks and remaining acceptance conditions. In an end-to-end run, continue to self-review. A standalone build ends at the requested delivery boundary.
