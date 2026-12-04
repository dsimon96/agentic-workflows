# Personal engineering workflows

This library composes the Matt Pocock, pstack and Google EGM skills already available in your agent. The local skills choose which upstream skill to invoke, what to pass it, and how much work to spend. Start with [engineering-workflow](skills/engineering-workflow/SKILL.md) for an end-to-end change, or name a stage directly.

| Local skill | Installed skill it invokes | Handoff |
| --- | --- | --- |
| [clarify](skills/clarify/SKILL.md) | Matt Pocock’s `grill-me` or `grill-with-docs` | Agreed behavior and examples |
| [compare](skills/compare/SKILL.md) | Direct comparison for cheap choices, otherwise pstack’s `arena` with Matt Pocock’s `tdd` for executable tracer bullets | Options and evidence for your decision |
| [review-plan](skills/review-plan/SKILL.md) | Google EGM’s `egm-review`, plus Matt Pocock’s `to-spec` when issue publication is in scope | Plan revision, review status and findings |
| [build](skills/build/SKILL.md) | Matt Pocock’s `implement` for spec delivery or `tdd` for a bounded patch | Integrated behavior and checks |

Use provider-qualified names when the host offers them. Both Matt Pocock and pstack publish a skill named `tdd`. The tracer-bullet and implementation routes here use Matt Pocock’s version. Each local entry point follows the [portable Agent Skills format](https://agentskills.io/specification).

## Example requests

- “Use engineering-workflow. Start by grilling me on retry semantics. My endpoint is an EGM-reviewed plan.”
- “Arena the two retry designs. Have each candidate test a crash after a committed row. Show me their tradeoffs so I can choose.”
- “The failing test settles the design. Stay solo and use Matt Pocock’s TDD workflow to fix it. Leave the patch in the working tree.”

You decide when the brief is ready for design, choose among material design alternatives, send the resulting draft for review, and authorize implementation of the current plan. At each pause, the agent shows what it learned and what it needs from you. An arena gives you comparative evidence and a recommendation. You choose the design.

You can enter at any stage with a direct request on an existing artifact, such as “review this draft.” The next stage still waits for your direction.

## Pause and resume

Start at the stage that matches the evidence you already have. Carry decisions and stage transitions in chat. A new session can resume from an existing design doc, Linear ticket or upstream report. Record only the missing context that the next session needs. For example, “Resume from this approved plan and its EGM report” lets the agent verify the reviewed revision and bring you the implementation decision. See the [resume guidance](skills/engineering-workflow/references/handoff.md).

If a host can only fork with conversation history, a required independent review stays pending. You can still ask for a direct comparison and a tracer bullet when an observable result can decide the choice.

## How the defaults are chosen

| Stage | Starting point | When more coordination earns its cost |
| --- | --- | --- |
| Clarify | One interviewer retains the user's context across rounds. | Investigate a factual branch separately when its answer could eliminate a product question. The user still owns the preference. |
| Compare | Settle reversible choices with one comparison or probe. For a consequential fork, run two independent arena candidates and pstack’s judgment step. | Add a third candidate for a distinct mechanism. Keep early attempts isolated so a persuasive first answer cannot anchor the others. |
| Review plan | At a handoff, run one fresh EGM comprehension pass. Routine changes with direct verification can skip optional review. | Select design critique or readiness review when failure would be expensive. Repeat after a consequential revision when a material question remains. |
| Build | One owner takes a vertical slice through its acceptance check. | Parallelize pieces with stable interfaces and disjoint edits when the time saved exceeds integration cost. One owner verifies the combined result. |

In the Agent Management Science (AMS) peer-reading experiment, frequent communication increased agreement on both correct and incorrect answers. In its coding experiment, changing how the same ten agents communicated changed which team performed better across tasks. These results motivate isolating early design exploration and sharing context when edits depend on one another. The candidate counts and review depth above are engineering judgments. [AMS research](https://agent-sciences.org/blog/ams/)

Tune a stage using comparable past tasks. For example, before making a second review routine, check whether it repeatedly caught consequential omissions after the first pass, and what that cost in elapsed time and extra sessions. A user can still set an overall budget explicitly.

Upstream sources include [Matt Pocock’s skills](https://www.aihero.dev/skills), [pstack arena](https://github.com/cursor/plugins/blob/main/pstack/skills/arena/SKILL.md), [Google EGM](https://egm.dev/).
