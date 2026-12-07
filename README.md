# Personal engineering workflows

A short [engineering contract](CONTRACT.md) that tells coding agents how to route a change, when to ask you, how to build and how to review. The plugin loads it at the start of every session, so agents follow it without being asked, and it calls installed Matt Pocock, pstack and Google EGM skills where they help: `grilling` for design interviews, `arena` and `blast-radius` from pstack, and EGM for plan review and drift checks. Install those separately in your harness. Hosts can't pin a plugin's dependencies, so [`evals/upstream.json`](evals/upstream.json) records the upstream tags the evals last passed on, under `tested`. A weekly GitHub Actions job fails when a skill, agent or path the library names disappears or is renamed upstream. [Upstream check](evals/README.md#upstream-versions)

## Import the library

### Claude Code

Load the package for one session with `claude --plugin-dir /path/to/agentic-workflows`. For a persistent install, register the marketplace from GitHub's `main` branch, which holds releases, and install the plugin. To try unreleased work, register a local checkout of `dev` instead. [Claude Code marketplace docs](https://code.claude.com/docs/en/plugins/create-marketplace)

```sh
claude plugin marketplace add dsimon96/agentic-workflows#main
claude plugin install agentic-workflows@agentic-workflows-local
```

The plugin's session-start hook prints the contract into each new, resumed, cleared or compacted session. It only adds context: it never blocks anything and writes no files. The plugin also installs two subagents, `workflow-reviewer` and `workflow-scout`, which the contract dispatches by name so that review and fact-finding start without the lead's conversation. Both start without your `CLAUDE.md` files, and neither has the Edit or Write tools. The reviewer keeps Bash so it can run tests and reproductions.

### Codex

Register the same marketplace from `main` and install the plugin. Codex reads the root `plugin.json`, an [Agent Plugins](https://agent-plugins.org/) manifest whose `extensions."com.openai"` block holds the Codex display settings and whose `hooks` entry adds the same session-start hook. Open `/hooks`, trust the agentic-workflows hook, and start a new session. [Codex plugin docs](https://developers.openai.com/plugins/build/plugins)

```sh
codex plugin marketplace add dsimon96/agentic-workflows --ref main
codex plugin add agentic-workflows@agentic-workflows-local
```

Codex plugins can't install agent roles. For review and fact-finding the lead spawns a fresh child without its history and tells it to read the plugin's reviewer or scout file. Children inherit your sandbox and approval settings. [Codex subagents](https://learn.chatgpt.com/docs/agent-configuration/subagents)

### Grok Build (formerly Cursor)

Grok Build keeps Cursor's `.cursor-plugin/`, `~/.cursor/plugins/local` and `.cursor/` paths. Its session-start hooks can't add context, so after installing the plugin run `/setup-agentic-workflows`, which copies the contract to `~/.grok/rules/agentic-workflows.md`. Run it again after each plugin update. The plugin also loads the `workflow-reviewer` and `workflow-scout` agents from `agents/`. Grok Build documents only `name`, `description`, `model`, `readonly` and `is_background` for agents, so on Grok Build the role prose is what keeps them from editing files. [Grok Build plugin reference](https://docs.grok.com/build/agents-window/reference/plugins) · [Grok Build rules](https://docs.grok.com/build/features/project-rules)

### Other harnesses

Put [`CONTRACT.md`](CONTRACT.md) where your harness reads global instructions, such as a user-level `AGENTS.md`, and copy the two files in `agents/` where it reads agent roles. `/setup-agentic-workflows` can do this for you on hosts that load skills.

### Setup

`/setup-agentic-workflows` is the one skill in the plugin. It checks that the contract loads, installs it on hosts without the hook, keeps your own rules in `~/.config/agentic-workflows/local.md` (the hook appends that file after the contract, so it survives updates), and offers an `## Agent facts` section for a repository's `AGENTS.md` with its build, test and lint commands. It shows what it will write and waits for your confirmation.

For a required independent review, the contract can run the reviewer on a model from a different vendor than the lead's. It takes that model from the cross-judge pool in pstack's `setup-pstack` sheet, or from a model you name for the run.

## Branches and releases

`main` holds releases and is what every install tracks. Development happens on `dev`, the default branch, and pull requests target it. Pull requests don't change `version`.

To release, run the **Release** workflow from the Actions tab. Pick which part of the version to bump, or type an exact version such as `0.8.0`. Check **Preview only** to see the current version, the new one and the commits since the last release in the run's summary without releasing anything. A preview runs the same checks as a release, so it fails if the release would. A real run shows the same summary, then sets `version` in `plugin.json`, `.claude-plugin/plugin.json` and `.cursor-plugin/plugin.json`, commits that on `dev`, tags it `vX.Y.Z` and fast-forwards `main` to it. Claude Code updates an install only when `version` changes, and Codex and Cursor follow new commits on `main`, so installs see only releases.

## Examples

- "Use the engineering workflow end to end. Investigate this retry issue, then grill me on the design. Bring me material review findings before acting on them."
- "Compare these retry strategies in an arena. Show me the tradeoffs so I can choose."
- "Review this plan for handoff."
- "Full-auto and solo on this bounded patch. Keep the result in the working tree."

## Develop the library

[`evals/README.md`](evals/README.md) covers the conformance replays and the upstream check. The Claude Code cases in `evals/claude/` make real model calls, so run them when you choose to spend that.
