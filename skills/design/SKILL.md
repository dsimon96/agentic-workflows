---
name: design
description: Scope and choose an engineering design. Use Matt Pocock's grilling for interactive design and pstack's arena when independent alternatives could expose a consequential tradeoff.
---

# Design

Start from the investigation brief or the supplied requirements. In interactive mode, call the Skill tool with "grilling" (Matt Pocock's) and pass the brief and the decisions already settled. The local [clarify helper](../clarify/SKILL.md) can carry the interview. Solve factual questions with repo evidence or a focused probe. Put material preferences and design choices to the user.

Use the local [compare helper](../compare/SKILL.md) for experiments and alternatives. Start with a direct check for a reversible choice. Invoke pstack's installed `arena` when independent exploration could change a consequential decision or the user requests it. Give candidates the same assumptions and acceptance example. Use a tracer bullet when it could distinguish runtime behavior. Return the alternatives, decisive evidence, cost and remaining uncertainty. In interactive mode, the user chooses.

In full-auto, scope from the ticket, repo and acceptance evidence. State working assumptions and select against the established constraints. Ask when the brief leaves a consequential product or architecture preference unsettled. Honor required independent comparison. Label a direct comparison as same-context when independence was optional.

When review or implementation disproves a premise, identify which requirements and assumptions still hold. Check retained alternatives against the new evidence before spending another round on the current approach. If the failed premise was shared, investigate it again. Bring a changed tradeoff to the user in interactive mode and preserve the outcome with the existing design.

Explain the chosen behavior, tradeoff, implementation outline and verification seam. Use chat or the existing plan or Linear ticket. When producing a design document, follow the [design writing guidance](references/writing.md). Invoke pstack's `technical-writing` before drafting and `unslop` before handing off or publishing. Matt Pocock's `to-spec` is user-invoked, so when its issue publication is authorized, apply the writing passes and then tell the user to run `/to-spec`. Don't invoke it yourself. For a local plan headed to EGM, write an Implementation Plan section so the provider can identify the review boundary. Move into the intended review within the agreed scope. A standalone design ends with the selected design or the decision still needed.
