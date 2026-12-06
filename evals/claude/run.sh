#!/usr/bin/env bash
# Runs the Claude Code eval suite: copies upstream plugins into the cases that load
# them, then runs every case once and scores every grader, up to 8 runs in
# parallel. Extra arguments go to `claude plugin eval`, for example `--runs 3` for
# the full release check or `--case <glob>`.
#
# The eval's child sessions sign in with EVAL_CLAUDE_CODE_OAUTH_TOKEN, a token from
# `claude setup-token` billed to your subscription, or EVAL_ANTHROPIC_API_KEY, a
# Console API key billed per use. A cloud Claude Code session needs one, because its
# own sign-in doesn't reach child processes. Either goes straight to the Anthropic
# API, not through the session's model proxy.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"

if [ -n "${EVAL_CLAUDE_CODE_OAUTH_TOKEN:-}" ] || [ -n "${EVAL_ANTHROPIC_API_KEY:-}" ]; then
  if [ -n "${EVAL_CLAUDE_CODE_OAUTH_TOKEN:-}" ]; then
    export CLAUDE_CODE_OAUTH_TOKEN="$EVAL_CLAUDE_CODE_OAUTH_TOKEN"
  else
    export ANTHROPIC_API_KEY="$EVAL_ANTHROPIC_API_KEY"
  fi
  unset CLAUDE_CODE_REMOTE ANTHROPIC_BASE_URL CLAUDE_CODE_PROVIDER_MANAGED_BY_HOST
elif [ -n "${CLAUDE_CODE_REMOTE:-}" ]; then
  echo "In a cloud session, set EVAL_CLAUDE_CODE_OAUTH_TOKEN (from \`claude setup-token\`) or EVAL_ANTHROPIC_API_KEY." >&2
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
