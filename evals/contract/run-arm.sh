#!/usr/bin/env bash
# Experiment: runs the Claude Code eval suite with CONTRACT.md in place of the
# library's skills. Builds a copy of this repository without skills/, adds a
# SessionStart hook that prints CONTRACT.md into each session's context (eval
# sessions don't load a CLAUDE.md from the scaffold), drops the one grader that
# checks for a Skill call to the library itself, and runs the copy's run.sh. The
# agents/ stay, so required review can still reach workflow-reviewer. Extra
# arguments go to run.sh, for example `--runs 3`.
set -euo pipefail
repo="$(cd "$(dirname "$0")/../.." && pwd)"
copy="$(mktemp -d)/agentic-workflows"
mkdir -p "$copy"
tar -C "$repo" --exclude=.git --exclude=skills --exclude='evals/claude/results' -cf - . | tar -C "$copy" -xf -
contract="$copy/evals/contract/CONTRACT.md"
rm -f "$copy/evals/claude/design-asks-before-editing/graders/workflow-loaded.md"
mkdir -p "$copy/hooks"
cat > "$copy/hooks/hooks.json" <<'EOF'
{"hooks": {"SessionStart": [{"hooks": [{"type": "command",
  "command": "cat \"${CLAUDE_PLUGIN_ROOT}/evals/contract/CONTRACT.md\""}]}]}}
EOF
echo "contract arm: $copy ($(wc -w < "$contract") words of contract via SessionStart hook, no skills/)"
exec "$copy/evals/claude/run.sh" "$@"
