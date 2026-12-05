---
name: design
description: Scope and choose an engineering design. Use when a user choice would change behavior, scope or acceptance. Interviews with Matt Pocock's grilling, and uses pstack's arena when independent alternatives could expose a consequential tradeoff.
---

# Design

Start from the investigation brief or supplied requirements. Answer factual questions from the repository or a focused probe before asking. If the request settles every **[material](../engineering-workflow/references/terms.md)** choice, write the brief directly.

## Settle intent

In interactive mode, call the Skill tool with "grilling" (Matt Pocock's), passing the brief and settled decisions. When the user wants decisions recorded in project docs, also call it with "domain-modeling". The user-invoked `grill-with-docs` runs the same pair. One interviewer asks, so each answer shapes the next question. Put each material choice to the user with options, a recommendation and consequences.

In **full-auto**, scope from the ticket, repository and acceptance evidence, state assumptions, and choose within established constraints. Ask about an open consequential product or architecture preference.

## Compare alternatives

Use the [compare helper](../compare/SKILL.md): a direct check for a reversible choice, pstack's `arena` when independent exploration could change a consequential decision or the user asks. In interactive mode the user chooses. If a premise later fails, follow [when a premise fails](../engineering-workflow/references/coordination.md#when-a-premise-fails).

## Write the design

State the chosen behavior, tradeoff, implementation outline and verification seam in chat or the existing plan or ticket. For a document, follow the [writing guidance](references/writing.md). Matt Pocock's `to-spec` is user-invoked. When publishing the issue is in **delivery scope**, apply the writing passes and ask the user to run `/to-spec`.

## Done when

- Agreed behavior, at least one acceptance example, constraints and a verification seam are written down.
- The user chose each material tradeoff, or full-auto assumptions are stated.
- Any remaining choice names its owner.
- A local plan headed to EGM has one `## Implementation Plan` section.
- An end-to-end run moves to plan review. A standalone run stops here.
