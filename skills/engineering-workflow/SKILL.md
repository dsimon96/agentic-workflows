---
name: engineering-workflow
description: Use when the user asks to carry an engineering change through multiple stages, such as agreeing on a design, implementing it, and reviewing the final diff. Also use when the user asks to start or resume the engineering workflow at a specific stage.
background: false
---

# Engineering workflow

Bold terms are defined in [terms](references/terms.md). Identify the requested endpoint, **delivery scope** and current decision. Read the selected stage before opening its providers. Invoke upstream skills through the host's skill invocation, or read their installed entry point in place so their resources resolve. Qualify provider names that collide.

This workflow owns the run and takes precedence over session-start routing from other plugins, such as pstack's. Invoke the individual pstack skills a stage names, reading a [user-invoked](references/dispatch.md#run-other-user-invoked-skills) one in place. Never load `poteto-mode`, because its worker rules replace this workflow's interaction policy.

## Recommend a route

Before acting, recommend the smallest route to the endpoint. Name the task signal, the stages or skills to use, and the observation that would change the route. One sentence suffices for a routine patch. List the user's explicit constraints with it, such as files not to touch, commands not to run and scope limits. Weigh scope clarity, available verification, the cost of a wrong decision and dependencies, and route the work you can see now.

Behavior is settled only when the request, a record or an existing check states it. A rule you infer from the code, schema or comments is still open. A fix that needs a rule the request leaves open, such as what counts as a duplicate, is a design choice. Put the options to the user before editing. A bounded patch with settled behavior and an existing public check enters at build. Skip optional plan review when direct verification covers the risk. **Required review** stays a prerequisite. A whole-workflow run on a working-tree patch ends with self-review.

Reassess after a new reproduction, design fork, review finding or sign of tighter coupling. Explain route changes in chat. Bring a changed **material** tradeoff, or a conflict with an explicit user requirement, to the user.

| Stage | Invoke | Enter when | Carry forward |
| --- | --- | --- | --- |
| Investigation and requirements | [investigate](../investigate/SKILL.md) | The failure is unclear or hard to reproduce, or requirements are missing. | Observed behavior, acceptance examples, constraints and open questions |
| Design | [design](../design/SKILL.md) | The goal is clear and a material choice remains. | Selected direction, tradeoffs and a plan suitable for review |
| Design review and refinement | [review-plan](../review-plan/SKILL.md) | Review is required, or the selected design is costly to reverse, needs handoff or has a specific unresolved risk. | Current plan revision, findings and agreed dispositions |
| Implementation | [build](../build/SKILL.md) | Behavior is settled and an existing public check reproduces the failure. | Scoped change, verification and the starting point for diff review |
| Self-review | [self-review](../self-review/SKILL.md) | The change is complete. | Verified final diff, follow-up dispositions and any remaining gap |

## Progress

Interactive is the default. The user decides material design tradeoffs and material findings in both review stages. An end-to-end run goes from investigation to design, then to plan review once the user agrees on design and scope, then to build once required review covers the plan, then to self-review. A request for one stage stops at its handoff. Keep explicit checkpoints and named endpoints. Ask when authority or a material preference is unclear. **Full-auto** and **solo** are separate opt-ins.

## Staff

The original conversation stays the user's point of contact. The lead owns the outcome, keeps working on the next dependent step, and reports worker evidence and any decision the user owns. Defaults: one lead for investigation and the interview, isolated arena candidates, **fresh context** for independent review, one integrator for coupled implementation. Apply the [dispatch rules](references/dispatch.md) at each stage transition. Before adding a worker or review round, name the question it answers. If the lead can answer it by running the existing check or comparing the work against its reference, do that first, and add the worker only if the question stays open. This never replaces the defaults above, required review or holdout scenarios.

Use the [coordination guidance](references/coordination.md) for split work, review findings and rounds, a failed premise, a stopped provider or resuming in a fresh session.

## Done when

- The run reached the endpoint, or stopped at a named checkpoint with the open decision and its owner.
- Each required review covers the current **revision** or is reported **pending**.
- The final message gives the route taken, verification results and remaining gaps, and ties each claim that something is done or passes to the command output or file that shows it.
