# Choose coordination from the task

Start with the stage defaults. Before splitting work or adding a review, identify the uncertainty, evidence needed and decision it could change. Reassess when a probe fails, an interface shifts, or a provider returns incomplete work.

| Situation | Use |
| --- | --- |
| Known problem with a tight feedback loop | One lead running the check and following its result |
| Competing diagnoses or designs | Independent attempts on the same facts, each with a prediction that could fail |
| Stable interfaces and disjoint edits | Parallel owners with independent checks and one integrated acceptance check |
| Shared invariants or changing interfaces | One integration owner and shared observations for coupled work |
| A subtle correctness risk | A focused fresh reviewer or acceptance cases derived from requirements before seeing the diff |

For independent exploration, collect initial hypotheses first. Share relevant observations at a checkpoint before sharing verdicts. Ask each worker how the evidence changes its prediction. Use frequent communication when decisions genuinely depend on shared state. When workers repeatedly renegotiate a contract, stop dispatching dependent edits, collect their checks and in-progress changes, and put the shared contract under one owner. Reuse isolated work only after checking it against the current contract.

## When a premise fails

Keep the viable alternative most likely to matter again, its rejection reason and the observation that would reopen it in chat or the existing artifact. Recheck it against current requirements before reuse. If all candidates rely on the failed premise, return to investigation. If the premise holds and the failure is local, fix and recheck the affected behavior. Otherwise return to design and record what changed the tradeoff.

## When an upstream skill stops

Keep completed outputs that still apply to the relevant revision and scope. Distinguish a completed report with an optional next-step prompt, a provider awaiting required input, a failed or partial call, and a host missing required capabilities. Mark required unfinished work pending with its reason. Resume only the unfinished portion when its prerequisites are available. Retry a failed call when it is safe, the cause is understood or plausibly transient, and the retry fits the remaining budget. Check for partial external effects before retrying any mutating call.

These patterns apply findings on independent exploration, communication and task structure to engineering work. [Agent Management Science](https://agent-sciences.org/blog/ams/)
