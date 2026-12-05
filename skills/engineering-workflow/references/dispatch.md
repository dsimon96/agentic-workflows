# Dispatch from the lead conversation

Apply user staffing overrides, host permissions and remaining session limits first. Solo keeps optional work with the lead. Count workers launched by upstream providers. An existing provider performing the required check satisfies that assignment once its evidence covers the target revision.

- For a settled patch with a working reproducer, keep the feedback loop with the lead.
- For two independent factual questions whose answers could change the decision, dispatch one scout when the lead can pursue the other question concurrently. Split by source or falsifiable prediction. If optional dispatch is unavailable, investigate locally.
- When independent review is required, dispatch the agreed review provider or a fresh reviewer if the requirement allows one. If the required context or provider is unavailable, keep the review pending and proceed only on independent work.
- Dispatch writers only with stable interfaces, separate edit ownership, local checks and an integrated check. Keep shared invariants with one lead. Stop dependent edits when a check invalidates the common contract.

Give each worker a question, revision or working-tree scope, permitted actions, evidence to return, budget and reason to return early. A scout returns a source the lead can inspect and an unresolved question. A reviewer returns a counterexample or a record of the checks supporting its verdict. Verify consequential findings and communicate the decision in the lead chat.

## Host adapters

**Codex.** Use native child agents and the available wait, steer and interrupt operations. For independent work, start a clean child and supply the bounded brief. An inherited conversation can expose the author's rationale. Check the available context mode before promising independence. A read-only assignment is a behavioral restriction unless the host enforces it. Keep subtask results in the parent chat.

**Claude Code.** Dispatch `agentic-workflows:workflow-reviewer` for a fresh review or requirements-only derivation, and `agentic-workflows:workflow-scout` for a bounded factual question. Name the agent type on every call. A named agent starts without the lead conversation, while a fork inherits all of it, so an unnamed dispatch can silently lose independence. Put only the authorized inputs in the brief. The scout runs in the background, so keep working on the next dependent step and collect its result. For a writer that needs its own checkout, `isolation: "worktree"` branches from the remote default branch unless the `worktree.baseRef` setting is `"head"`. When the writer builds on commits the default branch lacks, create its worktree from the current HEAD and name that base commit in the brief. For per-role model choice, follow pstack's `setup-pstack` sheet when it is installed.

**Cursor.** Use the native subagent dispatcher with the installed workflow-scout or workflow-reviewer role. Start a new child for a blind first pass. Pass the target diff only for a diff review. For requirements-only test derivation, send the requirement and permitted fixtures, and exclude implementation paths and author tests from the assignment. Let the lead run any mutating reproduction. If custom roles are unavailable, use an equivalent native child only when it satisfies the requested restrictions. Keep arena model selection in the [existing Cursor arena reference](../../compare/references/cursor-arena.md).
