#!/bin/sh
# Prints the engineering contract into the session's context at session start.
# Claude Code and Codex add a SessionStart hook's plain output to the model's context.
# Personal additions in ~/.config/agentic-workflows/local.md follow it, so they survive
# plugin updates. Prints nothing else, writes nothing and never blocks the session.
root="${CLAUDE_PLUGIN_ROOT:-${PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}}"
cat "$root/CONTRACT.md"
local_file="${XDG_CONFIG_HOME:-$HOME/.config}/agentic-workflows/local.md"
if [ -f "$local_file" ]; then
  printf '\n## Personal additions\n\n'
  cat "$local_file"
fi
exit 0
