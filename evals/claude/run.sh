#!/usr/bin/env bash
# Runs the Claude Code eval suite: copies upstream plugins into the cases that load
# them, then runs every case once and scores every grader, up to 8 runs in
# parallel. Extra arguments go to `claude plugin eval`, for example `--runs 3` for
# the full release check or `--case <glob>`.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
if [ -n "${CLAUDE_CODE_REMOTE:-}" ]; then
  echo "A cloud session's sign-in doesn't reach the eval's child sessions. Start the Evals workflow instead." >&2
  exit 1
fi
# Runs bill to a Claude subscription, so in GitHub Actions only an explicit
# dispatch may start them, never a push or pull request.
if [ "${GITHUB_ACTIONS:-}" = true ] && [ "${GITHUB_EVENT_NAME:-}" != workflow_dispatch ]; then
  echo "Evals run in GitHub Actions only by workflow_dispatch, not on ${GITHUB_EVENT_NAME:-an unknown event}. Dispatch the Evals workflow with this branch as the ref." >&2
  exit 1
fi
"$here/setup-deps.sh" >/dev/null
cd "$here/../.."
exec claude plugin eval . --trust-plugin --scaffold --ablation none -j 8 --runs 1 \
  --allow-tools Bash Edit Write "$@"
