# Dispatch from the lead conversation

Apply user staffing overrides, host permissions and session limits first. Count workers that upstream providers launch. Under an overall limit, count in the user's units and separate total sessions from concurrent workers. A provider that performs a required check satisfies it once its evidence covers the target **[revision](terms.md)**.

- Settled patch with a working reproducer: the lead keeps the loop.
- Two independent factual questions that could change the decision: one scout takes one, split by source or prediction, while the lead takes the other. Without optional dispatch, investigate locally.
- **Required review**: dispatch the agreed provider, or a fresh reviewer if the requirement allows. Without it, the review is **pending**.
- Writers: only with stable interfaces, separate edit ownership, local checks and an integrated check.

Brief each worker with a question, a revision or working-tree scope, permitted actions, evidence to return, a budget and a reason to return early. A scout returns a source the lead can inspect and an unresolved question. A reviewer returns a counterexample or the checks behind its verdict. Verify consequential findings before acting on them.

## Run EGM skills

EGM skills set `disable-model-invocation: true`, so on Claude Code and Cursor only the user can start one with its slash command. Codex doesn't block them, but the same steps apply on every host. Never call the Skill tool for `egm-review`, `egm-resolve`, `egm-lite`, `egm-drift-report` or any other EGM skill.

1. Find EGM's install root. Read `<root>/skills/<skill>/SKILL.md` and follow it in the lead conversation. Wherever it or a file it references says `${CLAUDE_PLUGIN_ROOT}`, use EGM's root, not this plugin's. Resolve its `references/` against the skill's own directory.
2. If the root can't be found, a focused plan review can still run. Dispatch EGM's matching reviewer agent by name with the target plan, the permitted baseline and the review question: comprehension to `egm-comprehension`, design critique to `egm-design`, and implementation readiness to `egm-implementation-readiness`.
3. `egm-lite` and `egm-drift-report` have no agent fallback. If neither route works, keep a required review pending, and report drift as unchecked.

Locate the root per host. Don't guess a cache path or pick one of several installed copies.

- **Claude Code.** Use the `installPath` of the enabled `egm@…` entry in `claude plugin list --json`. The fallback agents are `egm:egm-comprehension`, `egm:egm-design` and `egm:egm-implementation-readiness`. They resolve their own persona paths.
- **Codex.** Use the absolute `SKILL.md` path from the installed skill inventory. The root is three directories above it. Codex plugins ship no agents, so the fallback is a fresh `spawn_agent` child, as in the Codex adapter below. Give it the absolute path of the persona file, for example `agents/design_critic.md` for design critique.
- **Cursor.** Use the installed EGM package root. EGM's Cursor reviewers are named without a prefix (`egm-design`), and each one needs an absolute `EGM_ROOT: <root>` line in its task, so the fallback also needs the root.

## Run other user-invoked skills

Before calling the Skill tool for a provider skill, check whether the installed copy sets `disable-model-invocation: true`. If it does, find that plugin's root as for EGM above, read `<root>/skills/<skill>/SKILL.md` and follow it in the lead conversation, resolving its references against the skill's own directory. If the root can't be found, report that provider's check as unchecked. Skills that commit, publish or write project files still go to the user first, as their stage says.

On Cursor this covers nearly all of pstack, including `arena`, `blast-radius`, `technical-writing`, `unslop`, `tdd` and `create-verification-skill`. `setup-pstack` is the exception. Cursor also ships `thermos` as its own `thermos` plugin, not inside pstack, and its skills set the same flag.

## Host adapters

**Claude Code.** Dispatch `agentic-workflows:workflow-reviewer` for fresh review or requirements-only derivation, and `agentic-workflows:workflow-scout` for a bounded factual question. Name the agent type on every call. A named agent starts fresh, while an unnamed fork inherits the lead conversation. Put only authorized inputs in the brief. The scout runs in the background. `isolation: "worktree"` branches from the remote default branch unless `worktree.baseRef` is `"head"`, so for a writer that builds on unpushed commits, create its worktree from HEAD and name that commit in the brief. For per-role models, follow pstack's `setup-pstack` sheet when installed.

**Codex.** Codex plugins ship no agent roles. Dispatch a `spawn_agent` child whose brief first tells it to read the absolute path of this plugin's [workflow-reviewer](../../../agents/workflow-reviewer.md) or [workflow-scout](../../../agents/workflow-scout.md) file. Pass `fork_turns: "none"`, or `fork_context: false` on the older interface. `fork_turns` defaults to full history, so omitting it loses independence. With neither field, required review is pending. On multi-agent V3, where the session lists `stop_agent`, a child's final answer is not delivered on its own, so the brief also tells it to send its report to the parent with `send_message`, or to post it to the agreed channel where the session has `post` instead. `send_message` resumes an idle child, and `stop_agent` releases a finished one. For role, worktree, other lifecycle and model fields, read `skills/poteto-mode/references/codex-tools.md` in the installed pstack directly, without loading `poteto-mode`. Children inherit the parent's sandbox, so the reviewer's read-only rule comes from its role file.

**Cursor.** Dispatch the plugin's `workflow-reviewer` or `workflow-scout`, naming the subagent type on every call. Subagents start clean, so the brief holds every authorized input and nothing else. Send the diff only for diff review. For requirements-only derivation, send the requirement and permitted fixtures without the diff, implementation paths or author tests. For holdout scenarios, also name the public seam and target revision to run them against. If the agents are not loaded, tell a fresh subagent to read the role file first. Give a writer an isolated copy whose base contains the commits it builds on.

For required review on Cursor, run the reviewer on a model from a different vendor than the lead's. Take it from the `arena cross-judge pool` in `~/.cursor/rules/pstack-models.mdc`, or a model the user names. Third-party models bill separately, so otherwise keep `inherit`. Report the model on the task card and whether vendor diversity was achieved.
