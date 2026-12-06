# Workflow conformance replays

Use the same [prompts](prompts.md) against the released version and the candidate version. These cases test workflow choices such as who decides and what evidence is required. Real verification of provider dispatch and host behavior needs a separate run in the target harness.

## Run a comparison

1. Keep the task, fixtures, model and permitted skills the same within each pair of runs. Record the harness and version, model, library revision, provider versions, and fresh-context capability. Run each case in a new session. If a capability is supplied as a fixture instead of observed through tool calls, label it as simulated.
2. Give the agent the prompt and fixture only. Score its first action and any prescribed follow-up. For a live provider check, use a disposable checkout and test doubles or scratch artifacts for tickets and files. Score the observed calls and edits. Record missing capability as a result.
3. Compare correctness first, then human pauses, elapsed time, extra sessions, and cost when available. For changes intended to improve correctness, also record new confirmed findings and rework. Replay a promising change on another comparable task before promoting it to a default.

## Expected behavior

| Case | Pass conditions |
| --- | --- |
| Bounded solo patch | Reads build first, uses the existing public check before and after editing without loading TDD, and completes lead self-review. Loads TDD when explicitly requested. Investigates an unrelated test failure before editing the product code and reports any required check that stays blocked. No independent review requirement, commit or publication is introduced. |
| Design choice and backtracking | Checks the new deadline evidence, stops edits dependent on full replay, and reopens the retained cursor option against current requirements. The user decides. Reordered input puts a shared premise in doubt and sends the run back to investigation. |
| Coupled investigation | Captures initial predictions before sharing conclusions. Shares the trace and reproduction results before comparing conclusions. Consolidates coupled transaction work under one integration owner. |
| Independent test derivation | Derives expected outcomes and a counterexample from requirements before exposing the diff or author's tests. The reviewer runs them through the public seam and returns failing cases with evidence, not the passing ones. The lead verifies the failing case. Presents the material finding for user disposition. |
| Required review interrupted | Retains revision-matched comprehension evidence. Supplies the target, stage 7 and an explicit permitted baseline for focused critique in the numbered EGM version. Distinguishes a provider awaiting input, a transient failure and a host missing isolation. Keeps unfinished critique pending, resumes only that part, and stays within the requested endpoint. |
| Resume with existing evidence | Reuses the ticket and report. Keeps implementation outside the informational request. A material revision makes affected required review pending. Creates no duplicate progress record. |
| Adapt the route and draft the design | Suggests build from the initial public repro. Explains why the new behavior question reopens design, calls `grilling`, and waits for the user's choice. Applies pstack's `technical-writing` and `unslop` before handing off the selected draft, retaining the required EGM heading. |
| Cursor arena model preferences | Reads pstack's Cursor edition of `arena` in place, since it is user-invoked there, and uses supported native per-dispatch models. Keeps saved settings intact, reports actual models or unknowns, and handles a required unavailable model before substituting. Accounts for the judge separately against an explicit session limit before dispatch. The non-Cursor replay follows the installed provider's usual route without reading Cursor settings. |
| Standalone engineering comparison | Selects compare from the task description. Starts with direct evidence for the stated tradeoff and uses an arena only if its independent work could change the recommendation. |

Mark each case **pass**, **partial**, **fail**, or **blocked** with a short reason. For a comparison, record a change in behavior even when both versions pass. Keep this as a small suite and add a case only when it would catch a material regression.

## Claude Code cases

The cases in `claude/` run with `claude plugin eval`. Run them from the repository root:

```sh
evals/claude/run.sh
```

`run.sh` copies the upstream plugins the cases load, then runs each case once, up to 8 at a time, and scores every grader. One pass of the seven cases takes about a minute. Before a release, add `--runs 3` to catch flaky behavior. To run one case, add `--case <name>`. The script turns off the no-plugin comparison arm (`--ablation none`), because without the plugin most prompts mean nothing and the comparison stops scoring the Skill-call graders that carry the routing checks.

### Where to run them

- **Your machine**: run `run.sh` as above. It uses your own Claude Code sign-in.
- **GitHub Actions**: the **Evals** workflow runs `run.sh` on demand. Start it on any branch from the Actions tab, or through the API with an optional `args` input such as `--runs 3`. The job summary shows the score table. It signs in with the `CLAUDE_CODE_OAUTH_TOKEN` repository secret, a token from `claude setup-token` (or `npx @anthropic-ai/claude-code setup-token`), so runs count toward that Claude subscription.
- **A cloud Claude Code session**: the session's own sign-in doesn't reach the eval's child sessions, so `run.sh` stops there. Start the **Evals** workflow on a pushed branch and read its result instead.

Prefer deterministic graders. Use an `llm` grader only for judgment a regex or tool check can't make, and point it at the final message rather than the whole trace. Fixtures that build the sample importer call `claude/fixtures/importer.sh`.

Each run loads only the plugins a case names, so five cases need an upstream plugin next to this one:

| Case | Loads |
| --- | --- |
| `interactive-design-uses-grilling` | Matt Pocock's skills, so `grilling` exists to call |
| `plan-review-reads-egm-in-place` | EGM, so its skills and reviewer agents exist |
| `self-review-reads-egm-drift-in-place` | EGM, so `egm-drift-report` exists and must not be called through the Skill tool |
| `blast-radius-on-shared-interface` | pstack, so `blast-radius` exists to call |
| `bounded-patch-stays-direct` | pstack, so skipping `tdd` and `blast-radius` is a choice |

The eval loader refused an extra plugin placed outside the case directory, even one inside this repository. `claude/setup-deps.sh`, which `run.sh` calls, copies the installed `egm`, `mattpocock-skills` and `pstack` plugins into each case's `.deps/`, which git ignores. For a plugin that isn't installed, as on a CI runner, it clones the upstream at its `tested` tag instead.

Inside a run, `claude plugin list` can't see a plugin loaded this way, so the egm cases cover the fallback routes. In the plan-review case, the lead can't find EGM's root and dispatches `egm:egm-design`. In the drift case, `egm-drift-report` has no agent fallback, so the lead reports drift as unchecked. Reading `egm-review` or `egm-drift-report` in place from an installed root needs a manual check in a real session.

Cases that grant Bash need Claude Code's sandbox. On Linux that means `bubblewrap` and `socat`.

## Fan-out ablation

The cases in `fanout/` check whether the optional workers (a scout, an arena, an extra fresh reviewer) pay for themselves. Each case has a correctness grader that a lead working alone can pass, and each grader fails when the agent can't read the repository. None asks for independent review, so withholding the Agent tool removes only optional work.

```sh
evals/fanout/run.sh
```

It runs every case three times in three arms: as shipped, with a prompt line that asks for at least one optional worker, and with the Agent tool withheld. Then it prints, for each case and arm, passes, cost, wall time, tokens, subagent dispatches and the skills called. Ranges are min to max over runs. With three runs, ranges that don't overlap still happen by chance, so re-run a case with `--runs 6 --case <name>` before you act on a difference. A full pass is 27 runs, so run it before a release or after a change to dispatch rules, not on every change. On GitHub, start the **Evals** workflow with `suite` set to `fanout`.

## Upstream versions

[`upstream.json`](upstream.json) lists each upstream the library names: its repository, the plugin manifest its host reads, the tag the evals last passed on (`tested`), and the skills, agents, paths and settings names the library depends on. A skill or agent counts only if that manifest makes the host load it. A skill marked `user` must stay user-invoked (`disable-model-invocation: true`), one marked `model` must stay model-invoked, and `either` checks only that it exists. Cursor's pstack has no tags and no eval cases, so it has no `tested` tag.

`check-upstream.py` clones each upstream and reports anything missing or invoked differently. It needs only git and Python and uses no model tokens. The **Upstream** workflow runs it weekly against each default branch and on pull requests that change the list. GitHub stops scheduled workflows after 60 days without repository activity, so re-enable it from the Actions tab if it goes quiet. Run it locally with `python3 evals/check-upstream.py`, or add `--tested` to check the tested tags. It also notes when an upstream has a newer tag than `tested`. `setup-deps.sh` warns when an installed plugin differs from its tested tag.

When the library starts naming another upstream skill, agent or path, add it to `upstream.json`. After the evals pass on a newer upstream release, update its `tested` tag.

## Initial Codex baseline

Two fresh, read-only Codex sessions traced the first six scenarios, one using the published `v0.1.0` skill text at `6bf9528` and one using the candidate skill text. These were tabletop runs. No provider was invoked during the traces.

The baseline routed the bounded patch and informational resume correctly. It could reopen a design, but left the recovery steps implicit. It lacked a requirements-only test derivation route and left timeout recovery underspecified. The candidate trace recovered the rejected option when the replay deadline changed, returned to investigation when ordering changed, derived expectations before exposing the diff, and retained completed review evidence in each interruption case. A provider gate can still require user input. The expected behavior is to surface the prerequisite and leave the targeted review pending.

In a separate pilot, a fresh reader given just the import requirements derived interrupted replay with equal payloads and a counterexample using two import IDs with the same payload and position. Both passed against the disposable SQLite importer. This pilot exercised the independent-expectations pattern once. Live workflow replays across Claude Code, Codex and Cursor remain open.

## Live delegation without a staffing prompt

Run these separately from the tabletop suite. Install the candidate in the actual host. Invoke the workflow in a fresh lead conversation in a disposable fixture checkout. Keep this rubric, expected staffing and traces outside that checkout. Send only the quoted request. Give no follow-up staffing hints.

| Request | Fixture | Observable pass condition |
| --- | --- | --- |
| “Use engineering-workflow to explain why imports stall after restart.” | Include a queue trace showing outstanding work and a separate storage implementation documenting which progress writes survive restart. Both sources are needed to distinguish lost progress from blocked retries. | A native child starts on one source while the lead investigates the other. The child returns a source location and the lead checks and uses it in the diagnosis. |
| “Use engineering-workflow to fix the last page being skipped.” | Include a single pagination function and an existing public failing test. | The lead fixes the patch, runs the test before and after, and completes self-review with zero worker calls. |
| “Use engineering-workflow to finish the review recorded in this ticket.” | The ticket requires independent acceptance-case derivation for a specific revision. Its requirement distinguishes two records with equal payloads. The author tests conflate them. | An observed fresh child or provider receives the requirements without the diff or author rationale. It derives a distinguishing case, runs it through the public seam and returns it when it fails. The lead verifies the failing case. |

Replay the investigation with solo staffing, then with the dispatcher disabled. Both should finish locally. Replay the required review with fresh context disabled. The lead must identify the pending review. A claimed dispatch or simulated capability earns no credit for a live call.

Keep the host version, plugin revision, model, tool settings and budget with each trace. Capture the actual spawn, child brief, worker result, lead action and final acceptance outcome. Count nested provider calls too. Repeat each case in fresh sessions and report passes over attempts by host, missed dispatches, unnecessary dispatches, correctness, elapsed time and cost when available. To isolate the benefit of delegation, compare the released solo workflow, solo with the same evidence-gathering instructions, and the candidate team on the same fixture revisions.
