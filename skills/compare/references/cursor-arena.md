# Choose arena models in Cursor

Read this only in Cursor. Use the installed Cursor edition of pstack's `arena`. It reads `arena runners` and `arena cross-judge pool` from pstack's `~/.cursor/rules/pstack-models.mdc`. The runners list defines one candidate per entry. The cross-judge pool supplies candidates for a single judge under pstack's own eligibility rules.

For standing preferences, use pstack's `setup-pstack` in Cursor when the user asks to configure it. Choose model IDs available to the current Cursor subagent tool. For a one-run request, give the requested runner models and judge preference to the installed arena and use its native per-dispatch model field when supported. Leave saved settings as they are for a one-run request.

Check the runner count and effective model choices against the available tool and the user's limits before dispatch. If Cursor cannot accept a requested model, follow the user's allowed fallback or ask before substituting an explicitly required model. If Cursor reports an effective model different from the request, report it. Label the model unverified when the host provides no result metadata. Report whether the cross-judge ran and whether model diversity was achieved. Candidate context isolation and the user's design decision still apply.

This reference covers pstack arena model selection. EGM Goldfish model selection in Cursor is deferred until its provider has a supported dispatcher that preserves fresh context and honors the requested model.

[pstack arena](https://github.com/cursor/plugins/blob/main/pstack/skills/arena/SKILL.md) · [pstack model setup](https://github.com/cursor/plugins/blob/main/pstack/skills/setup-pstack/SKILL.md)
