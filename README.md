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

To release, run the **Release** workflow from the Actions tab with the new version, such as `0.8.0`. It sets `version` in `plugin.json`, `.claude-plugin/plugin.json` and `.cursor-plugin/plugin.json`, commits that on `dev`, tags it `vX.Y.Z` and fast-forwards `main` to it. Claude Code updates an install only when `version` changes, and Codex and Cursor follow new commits on `main`, so installs see only releases.

## Make it the default

The library never invokes itself. Its skills load when you name them or when a request matches a skill's description. To route engineering work through the workflow by default, add a line like this to your user-level `AGENTS.md` (Codex, Cursor) or `CLAUDE.md` (Claude Code), or to a project's copy:

```md
For engineering changes where I want to agree on the design or review findings before code lands, use the agentic-workflows `engineering-workflow` skill. It routes the work; pstack, Matt Pocock and EGM skills are providers inside its stages.
```

pstack's session-start hook routes multi-file and design work to `poteto-mode`, but it gives user instructions and direct requests precedence. Either this line or an explicit request to use the workflow therefore settles which one routes. Inside a run, the workflow calls individual pstack skills and never loads `poteto-mode`.

## Verified checks

Build and self-review run the agreed checks through [`skills/build/scripts/verify`](skills/build/scripts/verify). It runs each check from the repository root, shows the output of failures, and ends with a line naming the tree id it ran on. A "checks pass" claim cites that line, and `verify --tree` shows whether it still covers the current code, so a result from before the last edit shows up as stale. The script needs only bash and git, and writes nothing to the repository or your environment. The library installs no hooks. Run `tests/verify_test.sh` to test the script.

## Stages

| Stage | Default | When to add depth |
| --- | --- | --- |
| [Investigate](skills/investigate/SKILL.md) | Gather facts, requirements and acceptance examples. | Use Matt Pocock's `diagnosing-bugs` for a hard repro or `research` for a bounded primary-source investigation. |
| [Design](skills/design/SKILL.md) | Scope the design with Matt Pocock's `grilling`. The user chooses material tradeoffs. | Use pstack's `arena` when independent candidates could change the choice. The [compare](skills/compare/SKILL.md) helper also works on its own. |
| [Design review and refinement](skills/review-plan/SKILL.md) | Read Google's `egm-review` in place and give it the target, exact mode, and permitted baseline for the smallest fresh review that answers the question. | Use `egm-resolve` where appropriate. Re-review after material refinements when the previous evidence no longer applies. |
| [Build](skills/build/SKILL.md) | One owner reuses an existing public check when it reproduces the agreed failure. | Use Matt Pocock's `tdd` to design a check or when requested. When behavior can only be checked through a UI, CLI or service with no scripted driver, the workflow recommends pstack's `create-verification-skill` and asks before running it. Run `/to-tickets` or `/implement` yourself when their tracker and commit steps fit the scope. |
| [Self-review](skills/self-review/SKILL.md) | Run pstack's `blast-radius` first when the change has callers outside the diff, then inspect the complete task diff and acceptance evidence. When the run used a design doc, check it for drift with EGM's `egm-drift-report`. | Use EGM Lite's standalone diff review for a fresh pass, Matt Pocock's `code-review` for spec and standards, or `thermos` (from pstack, or its own plugin on Cursor) for a deeper audit. |

## Adapt the route as you learn

The flowchart shows an end-to-end implementation request. If you invoke a stage directly, start there and stop at its handoff.

```mermaid
flowchart TD
    Start(["engineering-workflow"])
    Start -->|Full workflow| Investigate["`**Investigate**
investigate
Optional · diagnosing-bugs
or research`"]
    Investigate --> Design["`**Design**
design · grilling if interactive
Optional · compare, arena`"]
    Design --> Review["`**Plan review if needed**
review-plan · egm-review
Optional · egm-resolve`"]
    Review --> Build["`**Build and verify**
build · tdd when needed or requested`"]
    Build --> SelfReview["`**Self-review**
self-review
blast-radius when callers sit outside the diff
Optional · egm-lite, code-review, or thermos
egm-drift-report when a design doc was used`"]
    SelfReview --> Done(["Deliver with verification results"])
    Start -->|Bounded patch| Build
```

Take the bounded-patch route when behavior is settled, an existing public check reproduces the failure, and no plan review is required. Return to design if new evidence overturns a premise or reveals a behavior choice. When self-review leads to agreed fixes, return to build and rerun the affected checks. The agent explains material route changes in chat. [Routing guidance](skills/engineering-workflow/SKILL.md#recommend-a-route)

When producing or refining a design document, the workflow uses pstack's `technical-writing` and `unslop`. It keeps the agreed requirements and evidence intact. [Design writing guidance](skills/design/references/writing.md)

On Cursor, configure arena runners and the cross-judge pool through pstack's `setup-pstack`. You can also request models for one run when Cursor's native subagent dispatch accepts them. EGM Goldfish model selection on Cursor is deferred. [Cursor arena settings](skills/compare/references/cursor-arena.md)

## Interaction and review rounds

In **interactive mode**, the agent brings you design choices and batches of material findings from design review and self-review. You decide how to handle the follow-ups. An end-to-end request allows routine stage transitions within scope. Named endpoints and explicit checkpoints still apply.

Both review stages can run multiple rounds. After an agreed fix, repeat the affected review or check when it could change the verdict. Carry forward resolved findings and stop when required evidence covers the current revision and remaining findings have a disposition.

Use **full-auto** explicitly for bounded work. The agent scopes from the existing request and evidence, applies fixes within agreed behavior, and pauses for consequential choices the brief leaves open. Each review stage starts with one pass and can use one targeted follow-up unless you set another round budget. You can request solo staffing separately. Required independent review remains pending if the host cannot supply fresh context.

## Examples

- “Use engineering-workflow end to end. Investigate this retry issue, then grill me on the design. Bring me material review findings before acting on them.”
- “Use design to compare these retry strategies in an arena. Show me the tradeoffs so I can choose.”
- “Review this plan for handoff. Give the revised plan a second pass if we change the recovery contract.”
- “Run full-auto on this bounded patch, solo. Keep the result in the working tree.”

## Resume a workflow

Carry working context in chat. For a new session, point to the existing design doc, Linear ticket or upstream report. Record only missing facts that affect what the next session can do. Verify review evidence against the current revision and ask when a material decision is still pending. [Resume guidance](skills/engineering-workflow/references/coordination.md#resume-in-a-fresh-session)

## Why the stages use different coordination

Agent Management Science experiments found that more peer communication increased agreement on both correct and incorrect answers, and that the better team structure varied by task. This workflow uses isolated proposals for uncertain design forks, shared context for coupled implementation, and fresh reviewers when independence would answer a distinct question. The defaults are engineering judgments. Adjust each stage against observed defects, rework, elapsed time and cost. [AMS research](https://agent-sciences.org/blog/ams/)

Reassess coordination when new evidence changes the question or the work becomes coupled. Keep a viable alternative and the evidence that would reopen it when that could save later work. For a subtle correctness risk, a fresh reviewer can derive holdout scenarios from requirements before seeing the diff, run them, and show the implementer only the ones that fail. [Coordination guidance](skills/engineering-workflow/references/coordination.md)

Use the [conformance replays](evals/README.md) to compare workflow versions across harnesses. Record whether the run simulated provider behavior or exercised live calls. On Claude Code, the cases in `evals/claude/` check observable behavior with `claude plugin eval`. Each run makes real model calls, so run them when you choose to spend that.

The library invokes upstream skills in place. Qualify names when the host offers them. Matt Pocock and pstack both publish `tdd`. Check the provider's delivery behavior before invocation. For example, `to-spec` publishes to the issue tracker and `implement` commits and calls code review. It never calls a user-invoked skill, one that sets `disable-model-invocation: true`, through the Skill tool. For Matt Pocock's `to-spec`, `to-tickets` and `implement`, it asks you to run the slash command. It reads EGM skills from EGM's install root and follows them in the lead conversation. It does the same for any other provider skill the host marks user-invoked, which on Cursor includes most of pstack and the separate `thermos` plugin. [EGM rule](skills/engineering-workflow/references/dispatch.md#run-egm-skills) [Matt Pocock's skills](https://www.aihero.dev/skills), [pstack](https://github.com/cursor/plugins/tree/main/pstack), [Google EGM](https://egm.dev/).
