#!/usr/bin/env bash
# Runs the Claude Code eval suite: copies upstream plugins into the cases that load
# them, then scores every grader in one arm with up to 8 runs in parallel. Extra
# arguments go to `claude plugin eval`, for example `--runs 3` or `--case <glob>`.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
"$here/setup-deps.sh" >/dev/null
cd "$here/../.."
exec claude plugin eval . --scaffold --ablation none -j 8 --allow-tools Bash Edit Write "$@"
