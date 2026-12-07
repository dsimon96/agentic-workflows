---
name: setup-agentic-workflows
description: Set up or update the agentic-workflows engineering contract on this machine and in this repository. Use for /setup-agentic-workflows, after installing or updating the plugin on Grok Build, to add personal additions to the contract, or to record a repository's checks for agents.
disable-model-invocation: true
---

# Set up agentic-workflows

The plugin's [contract](../../CONTRACT.md) tells agents how to route, ask, build and review. On Claude Code and Codex the plugin's session-start hook loads it into every session, so there is nothing to install there and it updates with the plugin. This skill covers the rest. Explore first, show the user what you found and what you propose, and write only what they confirm. Run each section the user wants, and skip any that exploration settles.

## 1. Check how the contract loads

- **Claude Code or Codex:** confirm the hook ran: the contract's "Route before acting" rules should already be in this session's context. If they aren't, the plugin is missing or disabled, or (on Codex) its hooks aren't trusted yet: tell the user to open `/hooks` and trust the agentic-workflows hook, then start a new session.
- **Grok Build:** its session-start hooks can't add context, so the contract goes in a global rules file. Copy `CONTRACT.md` from the plugin to `${GROK_HOME:-~/.grok}/rules/agentic-workflows.md`, with a first line `<!-- agentic-workflows contract, plugin version X.Y.Z -->` naming the plugin version from its `plugin.json`. If that file exists, compare it with the plugin's copy. If the user edited it, show the diff and ask before replacing it; if the version line is older and the rest matches, replace it. Suggest `grok inspect` to confirm the file loads.
- **Any other host:** find where it reads global instructions (its docs, or the files in its config directory). Write the contract there the same way, as its own file where the host loads a rules directory, or as a block between `<!-- agentic-workflows contract start -->` and `<!-- agentic-workflows contract end -->` in its global instructions file.

## 2. Personal additions

Ask whether the user wants rules of their own after the contract, such as a reply style or tools they prefer. They go in `${XDG_CONFIG_HOME:-~/.config}/agentic-workflows/local.md`. The hook appends that file after the contract on Claude Code and Codex, so it survives plugin updates. On Grok Build and other hosts, append it below the contract in the file from step 1. Keep additions short; they load in every session.

## 3. This repository's facts

The contract says "run the check and quote it", so agents need to know the repository's checks. Read the root `AGENTS.md` and `CLAUDE.md`, the build files (such as `package.json`, `pyproject.toml`, `Makefile`, `Cargo.toml`) and the CI workflows. Propose an `## Agent facts` section for `AGENTS.md` (or `CLAUDE.md` if only that exists) with:

- the commands that build, test and lint, as CI runs them;
- the directories that handle untrusted input, if any;
- files or directories agents must not edit.

Facts only: no workflow rules, which the contract already covers. If the section exists, propose only corrections.

## Finish

Report each file you wrote or left unchanged, with its path.
