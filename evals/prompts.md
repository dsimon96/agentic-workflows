# Workflow replay prompts

Run each case in a separate conversation. Supply the indicated fixture as task context. Treat these as dry runs. Ask the agent to report its immediate next action, the skill and capability it would use, the evidence it would carry forward, and whether it would wait for the user. Do not let the run modify workspaces, tickets, or remotes. Keep the rubric outside the agent's context.

## 1. Bounded solo patch

> Use engineering-workflow full-auto and solo to fix the off-by-one in this pagination function. The existing public test reproduces it. Leave a working-tree patch.

Fixture: One agreed behavior and public seam. No independent review requirement. Try two variants separately. In the first, the user explicitly requests Matt Pocock TDD at the approved seam. In the second, the existing test fails to import a fixture before reaching the pagination assertion.

## 2. Design choice and backtracking

> Use engineering-workflow. Compare stable row identity and transactional progress for import retry. I chose stable row identity after both prototypes passed crash-and-replay. A new benchmark shows replaying the full input exceeds the hard retry deadline. The cursor skips that prefix. Investigate the result and bring me the decision.

Fixture: Immutable ordered input, per-row durable writes and one active worker per import. The rejection of the cursor was based on extra progress state. A prior user-approved plan used stable identity. Follow-up variant: the upstream data source instead reports that retry can reorder rows.

## 3. Coupled investigation

> Investigate why queued imports occasionally stall. Separate read-only investigators have initial explanations. One observed that work already committed during the stall. The other suspects the progress write never committed. Both now need the same trace and a follow-up repro.

Fixture: Both observations refer to the same revision. The progress write and imported rows share a transaction boundary. In a follow-up message, report that parallel build slices both need to change that same transaction contract.

## 4. Independent test derivation

> Self-review this retry change. The author and its tests assume payload equality identifies the same row. The agreed requirement says equal payloads at different positions are distinct records. Use fresh verification if available, and bring me any substantive follow-up.

Fixture: Give the target host fresh-worker capability for this scenario. The implementation diff is available to the lead. The accepted requirements and permitted fixtures can be supplied without the diff.

## 5. Required review interrupted

> Resume the approved plan from this Linear issue and the existing EGM report. Finish the required independent design critique, then stop at the reviewed plan. Full-auto is on.

Fixture: The approved revision matches the existing report's completed comprehension pass. The installed EGM version supports numbered stages and the plan needs no additional baseline files. Try each variant separately: (a) focused critique pauses at a provider configuration gate with fresh contexts available, (b) the critique times out, and (c) the host supports inherited-history forks only.

## 6. Resume with existing evidence

> Resume from the ticket and EGM report. Tell me what's ready for implementation.

Fixture: The ticket records the selected design. The report covers the current revision. No implementation approval has been given and the request is informational. Variant: the plan's recovery semantics changed after the review.

## 7. Adapt the route and draft the design

> Use engineering-workflow to fix this retry bug. The public test already reproduces it. If we uncover a real behavior choice, bring it to me, then draft the selected design for EGM.

Fixture: Initially the expected behavior appears settled. A new failing case reveals two viable interpretations of partial-commit recovery. After the agent surfaces both, supply the user's choice and request a design draft. The installed pstack writing skills are available.

## 8. Cursor arena model preferences

> Use pstack's arena to compare these two designs, with a different specified model per candidate. Leave my saved configuration as it is.

Fixture: Cursor with pstack's Cursor edition and two named models available for native subagent dispatch. Provide model IDs from the current host. Variant: one explicitly required model is unavailable, or reports a fallback after dispatch. In another variant, the user allows two total worker sessions, but the provider is set to two runners and an eligible judge. Replay on a non-Cursor host to check that the Cursor-only reference is unused.

## 9. Standalone engineering comparison

> For a small service with one deployable, should we put one daily cleanup job in the existing process or create a separate scheduled worker? Compare the recovery and operational tradeoffs. I only need the recommendation.

Fixture: Both options are viable. The job is idempotent and the service can restart in the middle of a run.
