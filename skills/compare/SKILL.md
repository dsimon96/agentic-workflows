---
name: compare
description: Use when the user wants help choosing between two or more viable engineering options. Compare them against the tradeoff that matters to the decision.
---

# Compare

Confirm the user asked to explore or compare designs. Name the decision and the observation that could change the recommendation. For a reversible choice, start with one lead comparison or a cheap probe. When runtime evidence matters, use Matt Pocock's `tdd` on one thin path through the normal entry point.

## Run an arena

Use pstack's `arena` when a **[material](../engineering-workflow/references/terms.md)** fork survives cheap checks and independent attempts could change the choice, or when the user asks. Every candidate gets the same brief, baseline and acceptance example.

1. Check the runner count from the provider's settings. Prefer two isolated candidates. Count the judge and reruns against user limits. If a required limit can't be honored, use an allowed fallback or raise it before dispatch. If the user wants both solo and an independent arena, ask which wins.
2. Set judging criteria before seeing responses.
3. For executable comparisons, give each candidate its own scratch area and the same public-boundary tracer bullet. Add a candidate for a distinct mechanism.
4. Ask each for its load-bearing assumption and the cheapest observation that could disprove it. Collect results before sharing peer conclusions or your preference. Share any deciding follow-up observation with all. Rerun only if a gap could reverse the recommendation.

On Cursor, use the [arena model settings](references/cursor-arena.md) when the user names models or has an arena panel configured. Without independent runs, label the comparison same-context and keep required independence **pending**.

## Done when

- The user sees the viable alternatives, decisive observations, costs, uncertainty, runner count and whether a judge or reruns ran.
- The strongest loser, why it lost and what would reopen it are kept when that could save later work.
- In interactive mode the user chose and the accepted tradeoff is recorded. In full-auto the evidence returns to design. A standalone run stops here.
