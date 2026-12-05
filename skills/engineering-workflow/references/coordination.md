# Coordinate from the task

When workers keep renegotiating a contract, stop dependent edits and put the contract under one owner. Reuse isolated work only after checking it against the current contract.

## When a premise fails

Stop refinement that depends on it and continue work that does not.

1. If every candidate relies on the premise, or the requirement is in doubt, return to investigation.
2. If the premise holds and the failure is local, fix and recheck it.
3. Otherwise return to design and recheck retained alternatives against current requirements before another round on the current approach.

In interactive mode, bring the changed tradeoff to the user. Keep the strongest viable alternative, why it lost and what would reopen it.

## Handle findings

Validate each finding against the artifact or a reproducible check before proposing a change, and keep evidence-backed disagreements visible. In interactive mode, show **[material](terms.md)** findings in one batch with evidence, a recommended fix, deferral or acceptance, and its consequences, then apply what the user decides. In **full-auto**, apply evidence-backed fixes within established behavior and scope. A finding that changes accepted behavior returns to design with any viable earlier alternative. One that disproves a premise follows [when a premise fails](#when-a-premise-fails). After fixes, rerun affected checks.

## Review rounds

Match each round to its **[revision](terms.md)**. Carry resolved findings and their rationale forward before new output replaces them. Run another focused round when a revision changes a finding's basis, evidence needs refreshing, or the user asks. Honor a user round budget. Stop when required review covers the current revision and material findings have dispositions. Surface unresolved findings when the budget runs out, progress stalls or required reviewers are unavailable.

## When an upstream skill stops

Keep completed reports that still cover the revision and question, then classify the stop:

- Completed report offering an optional next step: end at the report.
- Provider awaiting required input: surface the decision. The review is **pending**.
- Timeout, failed call or partial report: retry only when safe, the cause is understood or plausibly transient, and the budget allows. Check for partial effects before retrying a mutating call.
- Host lacking a required capability such as **fresh context**: the review is pending.

Resume only the unfinished part. These patterns come from [Agent Management Science](https://agent-sciences.org/blog/ams/).

## Resume in a fresh session

Read the design doc, ticket or provider report the request names.

1. Recover the endpoint, mode and scope from chat or a user decision in the record.
2. Match the plan revision to the review outcome. Review stays **pending** until it covers that revision and material findings have dispositions.
3. Check for gaps in acceptance evidence, user decisions, required reviews, coordination limits and the next action. Record a missing detail only if it changes what the next session can do.
4. Summarize the next action in chat with links, and continue past it only when that work is in scope. If a material fact would be lost, add only that fact to an existing artifact when the edit is authorized, or write a short note. Upstream skills keep their own records.
