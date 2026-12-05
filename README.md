# Personal engineering workflows

[Engineering-workflow](skills/engineering-workflow/SKILL.md) coordinates installed Matt Pocock, pstack and Google EGM skills. Use the whole workflow or invoke a stage directly. Each entry point follows the [Agent Skills format](https://agentskills.io/specification).

## Import the library

Use the repository root or the extracted package directory. The same seven skills ship in all formats. Install Matt Pocock’s skills, pstack, and Google EGM separately in your chosen harness. The library invokes the upstream skills already available there. Hosts can't pin a plugin's dependencies, so [`evals/upstream.json`](evals/upstream.json) records the upstream tags the evals last passed on, under `tested`. A weekly GitHub Actions job fails when a skill, agent or path the library names disappears or is renamed upstream. [Upstream check](evals/README.md#upstream-versions)

### Claude Code

Load the package for one session with `claude --plugin-dir /path/to/agentic-workflows`. For a persistent install, register the marketplace from GitHub's `main` branch, which holds releases, and install the plugin. To try unreleased work, register a local checkout of `dev` instead. Start with `/agentic-workflows:engineering-workflow`. The plugin also installs two subagents, `workflow-reviewer` and `workflow-scout`, which the workflow dispatches by name so that review and fact-finding start without the lead's conversation. Both agents also start without your `CLAUDE.md` files, and neither has the Edit or Write tools. The reviewer keeps Bash so it can run tests and reproductions. [Claude Code marketplace docs](https://code.claude.com/docs/en/plugins/create-marketplace)

```sh
claude plugin marketplace add dsimon96/agentic-workflows#main
claude plugin install agentic-workflows@agentic-workflows-local
```

### Codex

Register the same marketplace from `main` and install the plugin. Codex reads the root `plugin.json`, an [Agent Plugins](https://agent-plugins.org/) manifest whose `extensions."com.openai"` block holds the Codex display settings. In the ChatGPT desktop app, you can also select **Agentic Workflows** from the registered marketplace in the Plugins Directory. Start a new session and select `engineering-workflow` from the skill picker. [Codex plugin docs](https://developers.openai.com/plugins/build/plugins)

```sh
codex plugin marketplace add dsimon96/agentic-workflows --ref main
codex plugin add agentic-workflows@agentic-workflows-local
```

Codex plugins can't install agent roles, so the workflow needs no `.codex/agents/` files. It spawns a fresh child without the lead's history and tells it to read the plugin's reviewer or scout file. Children inherit your sandbox and approval settings. [Codex subagents](https://learn.chatgpt.com/docs/agent-configuration/subagents)

### Cursor

Cursor becomes Grok Build on 2026-12-07. Its docs keep the `.cursor-plugin/`, `~/.cursor/plugins/local` and `.cursor/` paths below, so these steps apply to both names. Use the Cursor plugin manifest in `.cursor-plugin/plugin.json` when importing this package. It loads the seven skills and the same `workflow-reviewer` and `workflow-scout` agents from `agents/` that Claude Code uses. Cursor documents only `name`, `description`, `model`, `readonly` and `is_background` for agents, and it loads Claude Code agent files for compatibility. Its docs don't mention the Claude Code fields in these files (`omitClaudeMd`, `disallowedTools`, `maxTurns` and `background`), so don't count on them there. On Cursor, the role prose is what keeps the agents from editing files. Cursor installs from the `main` branch, which holds releases. To test it locally, copy a checkout of `main` into `~/.cursor/plugins/local/agentic-workflows` and reload the window. For a project-local install without the plugin, copy the seven skill folders into `.cursor/skills/` and the two Markdown files from `agents/` into `.cursor/agents/`. Open a new Agent chat and select `engineering-workflow`. The lead returns worker findings in that chat. [Grok Build plugin reference](https://docs.grok.com/build/agents-window/reference/plugins) · [Grok Build subagents](https://docs.grok.com/build/agents-window/subagents)

The package also has a root `plugin.json` for Codex. Cursor's docs don't say which manifest wins when both are present. If **Customize** shows the skills but not the two agents, Cursor has loaded the root manifest. Use the project-local install for the agents in that case.

For a required independent review, the workflow can run the reviewer on a model from a different vendor than the lead's. It takes that model from the cross-judge pool in pstack's `setup-pstack` sheet, or from a model you name for the run. Third-party models bill as third-party usage, so without either the reviewer inherits the lead's model.

### Other Agent Skills harnesses

Import or copy the seven folders in `skills/` into the same skills directory recognized by your harness. Keep their folder names and contents, including `engineering-workflow/references/`, intact so relative links work. Start with `engineering-workflow`. Hosts that support the [Agent Plugins format](https://agent-plugins.org/) can use the root `plugin.json`.

## Branches and releases

`main` holds releases and is what every install tracks. Development happens on `dev`, the default branch, and pull requests target it. Pull requests don't change `version`.

To release, run the **Release** workflow from the Actions tab. Pick which part of the version to bump, or type an exact version such as `0.8.0`. Check **Preview only** to see the current version, the new one and the commits since the last release in the run's summary without releasing anything. A preview runs the same checks as a release, so it fails if the release would. A real run shows the same summary, then sets `version` in `plugin.json`, `.claude-plugin/plugin.json` and `.cursor-plugin/plugin.json`, commits that on `dev`, tags it `vX.Y.Z` and fast-forwards `main` to it. Claude Code updates an install only when `version` changes, and Codex and Cursor follow new commits on `main`, so installs see only releases.

## Make it the default

The library never invokes itself. Its skills load when you name them or when a request matches a skill's description. To route engineering work through the workflow by default, add a line like this to your user-level `AGENTS.md` (Codex, Cursor) or `CLAUDE.md` (Claude Code), or to a project's copy:

```md
For engineering changes where I want to agree on the design or review findings before code lands, use the agentic-workflows `engineering-workflow` skill. It routes the work; pstack, Matt Pocock and EGM skills are providers inside its stages.
```

pstack's session-start hook routes multi-file and design work to `poteto-mode`, but it gives user instructions and direct requests precedence. Either this line or an explicit request to use the workflow therefore settles which one routes. Inside a run, the workflow calls individual pstack skills and never loads `poteto-mode`.

## What's in the library

Each stage is a skill you can invoke on its own. The skill files own the rules, including which upstream skills each stage calls.

- [engineering-workflow](skills/engineering-workflow/SKILL.md) routes a change through the stages and sets [interactive or full-auto mode](skills/engineering-workflow/references/terms.md), staffing and review rounds. Its references cover [coordination and resuming in a fresh session](skills/engineering-workflow/references/coordination.md) and [how it invokes upstream and user-invoked skills on each host](skills/engineering-workflow/references/dispatch.md).
- [investigate](skills/investigate/SKILL.md) gathers facts, requirements and acceptance examples.
- [design](skills/design/SKILL.md) scopes the design and brings you the material tradeoffs.
- [compare](skills/compare/SKILL.md) weighs viable options, on its own or inside design.
- [review-plan](skills/review-plan/SKILL.md) checks whether a plan is ready to hand off.
- [build](skills/build/SKILL.md) implements in verified slices and runs the agreed checks through its [verify script](skills/build/scripts/verify).
- [self-review](skills/self-review/SKILL.md) checks the finished change against its design and acceptance evidence.

The library installs no hooks.

## Examples

- “Use engineering-workflow end to end. Investigate this retry issue, then grill me on the design. Bring me material review findings before acting on them.”
- “Use design to compare these retry strategies in an arena. Show me the tradeoffs so I can choose.”
- “Review this plan for handoff. Give the revised plan a second pass if we change the recovery contract.”
- “Run full-auto on this bounded patch, solo. Keep the result in the working tree.”

## Develop the library

Run `tests/verify_test.sh` to test the verify script. [`evals/README.md`](evals/README.md) covers the conformance replays and the upstream check. The Claude Code cases in `evals/claude/` make real model calls, so run them when you choose to spend that.
