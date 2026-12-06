#!/usr/bin/env bash
# Runs the Claude Code eval suite: copies upstream plugins into the cases that load
# them, then runs every case once and scores every grader, up to 8 runs in
# parallel. Extra arguments go to `claude plugin eval`, for example `--runs 3` for
# the full release check or `--case <glob>`.
#
# EVAL_CLAUDE_CODE_OAUTH_TOKEN, a token from `claude setup-token`, signs in the
# eval's child sessions. A cloud Claude Code session needs it, because its own
# sign-in doesn't reach child processes. The token goes straight to the Anthropic
# API, not through the session's model proxy.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"

if [ -n "${EVAL_CLAUDE_CODE_OAUTH_TOKEN:-}" ]; then
  export CLAUDE_CODE_OAUTH_TOKEN="$EVAL_CLAUDE_CODE_OAUTH_TOKEN"
  unset CLAUDE_CODE_REMOTE ANTHROPIC_BASE_URL CLAUDE_CODE_PROVIDER_MANAGED_BY_HOST
elif [ -n "${CLAUDE_CODE_REMOTE:-}" ]; then
  echo "In a cloud session, set EVAL_CLAUDE_CODE_OAUTH_TOKEN to a token from \`claude setup-token\`." >&2
  exit 1
fi

# Cases that grant Bash need Claude Code's sandbox, which on Linux needs these.
if ! command -v bwrap >/dev/null || ! command -v socat >/dev/null; then
  if [ "$(id -u)" = 0 ] && command -v apt-get >/dev/null; then
    apt-get -qq update && apt-get -qq install -y bubblewrap socat >/dev/null
  else
    echo "warning: install bubblewrap and socat, or the cases that grant Bash fail" >&2
  fi
fi

"$here/setup-deps.sh" >/dev/null
cd "$here/../.."
exec claude plugin eval . --trust-plugin --scaffold --ablation none -j 8 --runs 1 \
  --allow-tools Bash Edit Write "$@"
