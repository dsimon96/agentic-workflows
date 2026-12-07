---
name: engineering-workflow
description: Use when the user asks for the engineering workflow or one of its stages (investigate, design, compare, review-plan, build, self-review), or to carry an engineering change through design, implementation and review.
---

# Engineering contract

The agentic-workflows plugin loads this file at the start of every session. When the user
names "the engineering workflow", "engineering-workflow" or one of its stages (investigate,
design, compare, review-plan, build, self-review), they mean the matching section
below; compare is part of Design. There is no skill to load for them: follow this file.

## Route before acting

1. State the endpoint the user asked for, the smallest route to it, and what would change
   the route. One sentence is enough for a routine patch.
2. Keep a constraint ledger: list each explicit user constraint (files not to touch,
   commands not to run, "don't edit", scope limits). Check the ledger before every edit,
   write and command, not only at the end. If the natural fix lands in a forbidden file, fix
   it elsewhere or ask. Report each entry as met or breached when you finish.
3. A request for one stage stops at that stage's report. A whole-workflow request on a
   working-tree patch ends with self-review.

## Decide who decides

- Behavior is settled only when the request, a record or an existing check states it. A rule
  you infer from code, schema or comments is still open.
- A material choice (it changes behavior, a tradeoff, scope or acceptance) the request leaves
  open belongs to the user, in every mode. Before any edit, put it to them: at least two
  options, their consequences, and your recommendation. Then stop and wait.
- Interactive is the default. "Full-auto" lets you decide within behavior the request, a
  record or a check already states, and state your assumptions. It never settles a rule you
  inferred: a code comment, docstring or the current code's habit is a hint, not agreement. "Solo" keeps optional work with you. Neither waives required review.
- Answer factual questions from the repository before asking the user.

## Investigate

Read the entry point, its callers and existing checks. Mark each claim as observed fact,
hypothesis or user preference. For a consequential diagnosis, name the strongest competing
explanation and the cheapest observation that separates them. For a hard failure without a
repeatable signal, use Matt Pocock's `diagnosing-bugs` skill.

## Design

- Interactive design: call the Skill tool with `grilling` (Matt Pocock's) and let it run the
  interview, one question at a time. Never call `grill-me`; it is user-invoked.
- Compare alternatives with a direct check or probe first. Use pstack's `arena` only when
  independent attempts could change a consequential decision, or the user asks.
- Write down the agreed behavior, one acceptance example, constraints and the check that
  will verify it. Make no code changes in design.

## Review a plan

- EGM skills (`egm-review`, `egm-resolve`, `egm-lite`, `egm-drift-report`) are user-invoked.
  Never call them through the Skill tool. Find EGM's root from the `installPath` of the
  enabled `egm@...` entry in `claude plugin list --json`, read
  `<root>/skills/<skill>/SKILL.md` and follow it in place.
- If the root can't be found, dispatch EGM's reviewer agent by name with the plan, the
  baseline and the question: `egm:egm-design` for design critique, `egm:egm-comprehension`
  for comprehension, `egm:egm-implementation-readiness` for readiness.
- Run only the review mode asked for. Report findings; do not change the plan unless asked.

## Build

1. If a public check for the failure exists, run it before your first edit.
2. If it reproduces the agreed failure, fix against it directly. Do not load `tdd` unless
   the user asks for TDD or no usable check exists.
3. If it fails for another reason, investigate that first.
4. Make the smallest change that passes, then rerun the check and the repository's other
   checks. Never weaken or edit a test to make it pass.
5. Stop and return to design if the change needs a new user decision.

## Self-review

1. Collect the complete diff from the starting revision: staged, unstaged, committed and new
   files.
2. If the diff changes a shared interface, a public API or code with callers outside the
   diff, call the Skill tool with `blast-radius` (pstack) before reviewing the diff. A manual
   grep does not replace it. A contained patch with a direct public check skips it.
3. Review the diff against the request and acceptance examples. Keep follow-up ideas separate
   from defects.
4. If the run followed a design doc, check the doc against the code by reading EGM's
   `egm-drift-report` in place (as above, never through the Skill tool). If EGM's root
   can't be found, list "drift unchecked" as a remaining gap.

## Independent review

- A review the user requires gates dependent work. Run it with fresh context: dispatch the
  Agent tool with `subagent_type: "agentic-workflows:workflow-reviewer"`. Never fork the
  current conversation for it. On a host without that agent type, such as Codex, spawn a
  fresh child without this conversation and tell it to read and follow
  `agents/workflow-reviewer.md` from this plugin.
- Brief the reviewer with only the requirement, the target diff or revision and the question.
  Leave out your rationale and expected answer.
- The reviewer is read-only. Never tell it to edit, even if the user asks you to; ask it for
  the failing case and its evidence instead. Verify a reported failure yourself before acting.
- If fresh context isn't available, report the review as pending. Label any check you ran in
  your own context as same-context.

## Findings

Check each finding against the code or a reproducible run before you act on it. In
interactive mode, show material findings in one batch with evidence and a recommended fix,
deferral or acceptance, and let the user decide. In full-auto, apply evidence-backed fixes
within agreed behavior and scope. One review pass plus one warranted follow-up per stage.

## Finish

- Tie every "done", "passes" or "fixed" claim to the command and output, or the file and
  line, that shows it. If you didn't run it, say so.
- Report the route taken, checks run with results, each constraint's status, and remaining
  gaps or pending reviews.
- Don't commit, push or publish unless the user asked for it.
