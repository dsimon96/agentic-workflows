---
name: engineering-workflow
description: Coordinate a change through clarification, design comparison, plan review and verified implementation using installed Matt Pocock, pstack and Google EGM skills. Start or resume at any stage and tune coordination as the work changes.
---

# Engineering workflow

Identify the requested endpoint (clarified brief, design decision, plan, reviewed plan, or verified change), delivery scope, and the latest stage the user explicitly asked to start. Start at the first unresolved prerequisite. Reuse supplied designs, decisions and evidence after checking that they apply. A scoped request for one stage ends at its handoff.

| Situation | Invoke | Carry forward |
| --- | --- | --- |
| The intended behavior depends on a user decision | Local `clarify` with Matt Pocock’s interview skills | Agreed behavior, examples and any decision still owed |
| A material design choice is open | Local `compare` for a direct check or pstack’s `arena` | Alternatives, evidence and recommendation for the user |
| The user asks to draft or review a plan | Local `review-plan` to prepare or review the plan with Google EGM | Plan revision, findings and review status |
| The user authorizes implementation of the current design | Local `build` with Matt Pocock’s implementation skills | Integrated result and acceptance evidence |

## Move between stages

The user makes material design decisions and controls when to advance. Settle observable facts with the smallest check that could change a recommendation. Resolve routine, reversible details within the scope of the active stage.

| Checkpoint | Show the user | Wait for |
| --- | --- | --- |
| Requirements → design | Agreed brief, acceptance examples and remaining questions | Direction to begin design exploration or formulate a design |
| Design → review | Alternatives, tradeoffs and recommendation, then the draft reflecting the user's choice | The user's design choice before drafting a selected plan, and their direction to review that draft |
| Review → implementation | Current plan, material findings and their dispositions, and proposed implementation scope | Direction to implement the current plan after required review is satisfied |

At each checkpoint, say what is ready and ask for the next action. An end-to-end goal establishes the destination. Treat a direct request to act on a specific existing brief, draft or approved plan as authorization to start that action once its prerequisites are met. A direct request for a bounded fix with settled behavior can start at build. Later transitions still belong to the user. Return to them if new evidence changes an accepted tradeoff.

Treat a user-requested independent comparison or plan review as required for the work that depends on it. If the host cannot provide the requested independence, record the requirement as pending, explain the blocker and continue independent work within scope. If explicit instructions conflict, such as solo execution and independent arena, ask which to honor. Follow the installed provider’s entry point using the host’s invocation capability or read it in place so its own resources resolve. Qualify provider names when they collide.

Carry working context and stage transitions in chat. Across sessions, reuse the relevant design doc, ticket or upstream report. Summarize the next action and link those artifacts in chat. If a durable handoff would otherwise lose a material fact, use the [resume guidance](references/handoff.md) to record just what is missing. A change to staffing alone leaves valid decisions and evidence usable.

## Adjust effort as the task changes

Each stage sets its own defaults. Keep clarification with one interviewer, isolate parallel proposals until evidence returns, use fresh reviewers where needed, and assign one owner for integration. Before extra work, ask what new evidence it could produce and what action that evidence could change. Stop when the question is settled or state what remains unresolved.

Apply new stage settings before the next dispatch. If a user supplies a whole-task limit, honor it alongside stage limits and count provider-internal work in the stated units. Distinguish total sessions from concurrent workers. Check cost and required capacity before launch, including later stages the user requested. If a lower limit precludes new work, preserve completed evidence and report the affected step.
