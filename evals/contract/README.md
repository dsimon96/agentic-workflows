# Experiment: a short contract in place of the skills

`CONTRACT.md` states the workflow's behaviors in about 100 lines (914 words), against about 5,600 words across the seven skills and their references. `run-arm.sh` runs the Claude Code suite with the contract in place of the skills:

- It copies the repository without `skills/`, so no library skill can load. The agents stay.
- A SessionStart hook in the copy prints the contract into each session. Eval sessions don't read a `CLAUDE.md` from the scaffold directory, so a hook is the only way to put it in context there. In real use the contract would sit in `CLAUDE.md` or `AGENTS.md`.
- It drops `workflow-loaded`, the one grader that checks for a Skill call to the library itself, since no contract can pass it. Compare the skills arm without that grader too.

The **Contract trial** workflow runs `evals/claude/run.sh` and `run-arm.sh` side by side and prints each arm's JSON result and condensed traces.
