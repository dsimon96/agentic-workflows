---
name: investigate
description: Gather facts and requirements for an engineering change. Use when the next decision needs repository evidence, a reproducer, acceptance examples or primary-source research.
---

# Investigate

Start from the request, issue and project decisions. Inspect the normal entry point, callers and existing checks. Ask when a missing fact blocks progress. Shared terms are defined in the [workflow terms](../engineering-workflow/references/terms.md).

- Hard failure needing a repeatable signal: Matt Pocock's `diagnosing-bugs`.
- Bounded primary-source question: his `research`, when its fresh worker and notes fit.
- Two separate sources that could each change the decision: investigate one and send a scout to the other under the [dispatch rules](../engineering-workflow/references/dispatch.md). Otherwise keep one lead.

For a consequential diagnosis, name the strongest competing explanation and the cheapest observation that separates it. Independent investigators fit when they can test distinct hypotheses. Collect their predictions first, then share observations such as traces and ask what each hypothesis still predicts. Coupled follow-up goes back to one lead.

## Done when

- The brief states current behavior, at least one acceptance example, constraints and open questions.
- Each claim is marked as observed fact, hypothesis or user preference.
- The brief is in chat or the existing ticket or doc. An end-to-end run continues to the next stage on the route. A standalone run stops here.
