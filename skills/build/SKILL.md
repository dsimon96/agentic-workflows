---
name: build
description: Implement agreed engineering behavior in verified slices using Matt Pocock’s installed implementation or TDD skills. Use for an authorized patch, bug fix or reviewed plan.
---

# Build

Start when the user explicitly asks you to implement the current design or directly requests a bounded patch with settled behavior. Identify the agreed acceptance examples. Read the referenced plan and decision record if supplied. Before dependent work, bring any open material design choice to the user and verify that every required review covers the current plan. A scoped patch with settled behavior can start here directly. Keep a required review pending if its freshness or applicability cannot be established.

Use Matt Pocock’s `implement` when spec delivery with commits and code review fits the authorized scope. For a working-tree patch or a single observable change, invoke his `tdd` directly. Use the agreed public seam and reuse an existing failing check or reproduction when it covers the behavior. If a new test needs a new seam, confirm that seam as required by the installed TDD skill. Take one vertical slice from a known failing example through the smallest implementation and verification. Check the integrated result through its normal entry point.

Keep one integration owner. Split work when edits have separate owners, the interface is stable, and integrated verification can settle disagreements. If the work proves tightly coupled, reunify ownership. If implementation evidence changes an accepted tradeoff, return to its decision owner with the observation. Finish at the requested boundary with the patch or delivery result, checks and any unresolved acceptance condition.
