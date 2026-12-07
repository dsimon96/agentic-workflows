---
name: build
description: Implement agreed engineering behavior in verified slices through the agreed public verification seam. Use for an authorized patch or selected plan.
---

# Build

Start from agreed behavior, **[delivery scope](../engineering-workflow/references/terms.md)** and acceptance examples, reusing the current plan and review evidence. Record the starting revision and pre-existing changes for self-review. Hold work that depends on a **pending** review.

## Verify through a public check

1. If a public regression check exists, run it before editing.
2. If it reproduces the agreed failure and the user has not requested TDD, use it directly.
3. If it fails for another reason, investigate that first.
4. When a check needs designing or the user requests TDD, use Matt Pocock's `tdd` at the agreed public seam.

When the agreed behavior can only be checked through a UI, CLI or service and the repository has no scripted way to drive it, recommend pstack's `create-verification-skill`. It writes files into the project, so ask the user before running it, in full-auto too. A patch that already has a public check goes without it.

Take one vertical slice from a failing example through the smallest implementation. Rerun the acceptance check and verify the result through its normal entry point.

## Run the agreed checks through verify

Once the first slice passes its acceptance check, run that check and the repository checks the change must keep passing through the [verify script](scripts/verify) in this skill's directory: `<skill dir>/scripts/verify '<command>' ...`, one shell command per check. It runs each from the repository root and ends with a line that names the tree it ran on. Cite that line for any claim that checks pass. `verify --tree` prints the current tree id, so anyone can confirm the claim still covers the code. The script writes nothing to the repository.

## Keep one integration owner

Split only when owners have a stable interface, disjoint edits and independent checks, under the [dispatch rules](../engineering-workflow/references/dispatch.md). Before dispatching a writer, name a failure both local checks could miss, and run a thin integrated path once both sides exist. Return work to one owner when slices keep revising the same contract.

Stop dependent edits and return to design when the change would alter the agreed design, needs a new user decision, or an integration check disproves a premise.

Matt Pocock's `to-tickets` and `implement` are user-invoked. When tracker publication is in scope, ask the user to run `/to-tickets`. Suggest `/implement` only when its commit and code-review steps are in scope.

## Done when

- The acceptance check failed before the change and passes after it. `verify` passes on the final tree.
- The result works through its normal entry point.
- The report lists changed behavior, checks run, remaining acceptance conditions and the starting revision.
- A standalone run stops at the delivery scope.
