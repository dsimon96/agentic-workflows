---
name: investigate
description: Gather facts and requirements for an engineering change. Use when the next decision needs repository evidence, a reproducer, acceptance examples or primary-source research.
---

# Investigate

Start with the request, relevant issue and project decisions. Inspect the normal entry point, callers and existing checks. Record what happens today, examples of the intended behavior, constraints and the open questions evidence could not settle. Distinguish observed facts from hypotheses and user preferences.

Use Matt Pocock's installed `diagnosing-bugs` for a hard failure that needs a repeatable signal. Use his `research` for a bounded primary-source question when its fresh worker and notes fit the task. Prefer one lead where the same files or observations inform multiple questions. Delegate a distinct factual branch when it is worth the coordination and allowed by the scope.

When separate sources can change the next decision and the lead can investigate one while a scout examines the other, dispatch under the [workflow staffing rules](../engineering-workflow/references/dispatch.md).

For a consequential diagnosis, name the strongest competing explanation and the cheapest observation that would distinguish it. Use independent investigators when they can form distinct hypotheses or gather separable evidence. Collect their initial predictions before sharing interpretations. At a checkpoint, share observations such as traces or reproduction results, then ask what each hypothesis still predicts. Bring coupled follow-up work back to one lead when each test depends on the previous result.

Return the brief in chat or reuse the existing ticket or doc. Continue into design when authorized by the workflow. Ask during investigation when a missing fact blocks responsible progress. A standalone investigation ends with the brief and remaining questions.
