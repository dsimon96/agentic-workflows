# Choose arena models in Cursor

Read this only in Cursor. The Cursor edition of pstack's `arena` reads `arena runners` and `arena cross-judge pool` from `~/.cursor/rules/pstack-models.mdc`. Each runner is one candidate, and the pool supplies eligible judges.

For standing preferences, run pstack's `setup-pstack` when asked, using model IDs the current subagent tool accepts. For one run, pass the requested models through the arena's native per-dispatch model field and leave saved settings unchanged.

Check runner count and models against the tool and the user's limits before dispatch. If a requested model is rejected, use the user's allowed fallback, or ask before substituting a required one. Report any effective model that differs, label it unverified when the host returns no metadata, and say whether the cross-judge ran and models differed.

EGM Goldfish model selection in Cursor is deferred until its provider can dispatch with fresh context and the requested model.

[pstack arena](https://github.com/cursor/plugins/blob/main/pstack/skills/arena/SKILL.md) · [pstack model setup](https://github.com/cursor/plugins/blob/main/pstack/skills/setup-pstack/SKILL.md)
