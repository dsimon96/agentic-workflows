---
name: engineering-workflow
description: Use when the user asks to carry an engineering change through multiple stages, such as agreeing on a design, implementing it, and reviewing the final diff. Also use when the user asks to start or resume the engineering workflow at a specific stage.
---

# Engineering workflow

Identify the requested endpoint, scope and current decision. Read the selected stage before opening its providers. Use the host's installed skill invocation or read the installed entry point in place so its resources resolve. Qualify provider names when they collide.

A bounded patch with settled behavior and an existing public check can enter at build. Use that check directly when it reproduces the agreed failure and the user has not requested TDD. Skip optional plan review when direct verification covers the risk. A user-requested or agreed required review stays a prerequisite. If the user invokes the whole workflow for a working-tree patch, finish with self-review within that delivery scope. A direct invocation of build stops at its own handoff.

## Recommend an approach

Once you know enough to choose the next step, recommend the smallest route that can reach the requested endpoint. Name the task signal, the stages or skills worth using, and the next observation that could change the route. For a routine patch, a sentence is enough. Use the [routing guidance](references/routing.md) when the task is uncertain, consequential or changes shape.

Reassess after a new reproduction, an unsettled design fork, a review finding or evidence that work is more coupled than expected. Explain material route changes in chat. Continue routine, reversible work within scope. Bring a changed material tradeoff or a conflict with an explicit user requirement to the user.

| Stage | Invoke | Carry forward |
| --- | --- | --- |
| Investigation and requirements | [investigate](../investigate/SKILL.md) | Observed behavior, acceptance examples, constraints and open questions |
| Design | [design](../design/SKILL.md) | Selected direction, tradeoffs and a plan suitable for review |
| Design review and refinement | [review-plan](../review-plan/SKILL.md) | Current plan revision, findings and agreed dispositions |
| Implementation | [build](../build/SKILL.md) | Scoped change, verification and the starting point for diff review |
| Self-review | [self-review](../self-review/SKILL.md) | Verified final diff, follow-up dispositions and any remaining gap |

## User decisions and progression

Interactive is the default. For interactive design, call the Skill tool with "grilling" (Matt Pocock's). The user chooses material design tradeoffs and decides how to handle material findings in both review stages. Present review findings together with evidence, a recommendation and the consequences. Carry out approved fixes and use a targeted follow-up round when needed. Reopen design if evidence changes an accepted tradeoff.

For an end-to-end request, advance from investigation into design within scope. Once the user agrees on the design and scope, run the intended design review. Once the user resolves material findings and required review applies to the plan, build if implementation is in scope. Self-review follows implementation in an end-to-end run. Keep explicit user checkpoints and named endpoints. A scoped request for one stage stops at its handoff. Ask when authority or a material user preference remains unclear.

**Full-auto** is explicit opt-in for bounded work. Scope from the request, ticket and repository, state assumptions and decide within established behavior and permissions. Proceed through the requested endpoint. Surface choices that would change a material behavior, tradeoff or scope the brief does not settle. Choose upstream workflows that support the requested interaction level and honor commit, publication and deployment boundaries. **Solo** controls staffing independently of full-auto.

## Coordination and handoffs

Once invoked, this workflow owns the run. The user's request to use it takes precedence over session-start routing from other plugins, such as pstack's. Invoke the individual pstack skills a stage names, such as `arena`, `thermos` or `technical-writing`. Do not load `poteto-mode`, because its worker rules replace this workflow's interaction policy.

Keep the original conversation as the user's point of contact. The lead owns the outcome, works on the next dependent step, and brings back worker evidence, its effect on the plan, and any decision the user owns. Apply the [dispatch rules](references/dispatch.md) when choosing staff at a stage transition or when the available evidence changes.

Keep one lead for the investigation and interview. Isolate arena candidates until their evidence is in. Use fresh context when independent review matters and one integrator for coupled implementation. Apply stage-specific overrides before dispatch. When the user sets an overall limit, count provider-internal work in the stated units and distinguish total sessions from concurrent workers.

Reassess staffing when uncertainty, dependencies or available evidence change. Before adding a worker or review round, name the question it answers, the evidence it returns and what would change the next action. Use the [coordination guidance](references/coordination.md) for split work, backtracking or interrupted provider runs.

When a check disproves a premise of the selected design, stop dependent refinement. Revisit retained alternatives against the new evidence. Return to investigation if the requirement or a shared premise is in doubt, or to design if the requirements still hold. Bring a changed material tradeoff back to the user in interactive mode. Continue work independent of the invalidated premise.

Each review stage supports multiple rounds. In full-auto, start with one pass and allow a targeted follow-up when warranted. Honor any user-specified round budget for that stage. Surface unresolved findings if another round would exceed the limit or repeat the same work. If required independence is unavailable, keep the review pending for the relevant revision and pause dependent work. Label optional same-context review accordingly.

Carry working context in chat. For a fresh session, reuse the relevant design doc, ticket or provider report. Use the [resume guidance](references/handoff.md) to verify applicable decisions and record only missing context.
