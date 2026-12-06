#!/usr/bin/env bash
# Experiment: runs the Claude Code eval suite with CONTRACT.md in place of the
# library's skills. Builds a copy of this repository without skills/, makes each
# case's fixture also write CONTRACT.md as the scaffold's CLAUDE.md (excluded from
# git so review cases don't see it as a change), drops the one grader that checks
# for a Skill call to the library itself, and runs the copy's run.sh. The agents/
# stay, so required review can still reach workflow-reviewer. Extra arguments go
# to run.sh, for example `--runs 3`.
set -euo pipefail
repo="$(cd "$(dirname "$0")/../.." && pwd)"
copy="$(mktemp -d)/agentic-workflows"
mkdir -p "$copy"
tar -C "$repo" --exclude=.git --exclude=skills --exclude='evals/claude/results' -cf - . | tar -C "$copy" -xf -
contract="$copy/evals/contract/CONTRACT.md"
rm -f "$copy/evals/claude/design-asks-before-editing/graders/workflow-loaded.md"
for fixture in "$copy"/evals/claude/*/fixture.sh; do
  mv "$fixture" "${fixture%.sh}.orig.sh"
  cat > "$fixture" <<EOF
#!/usr/bin/env bash
set -euo pipefail
bash "\$(dirname "\$0")/fixture.orig.sh"
cp "$contract" CLAUDE.md
if [ -d .git ]; then echo CLAUDE.md >> .git/info/exclude; fi
EOF
  chmod +x "$fixture"
done
echo "contract arm: $copy ($(wc -w < "$contract") words in CLAUDE.md, no skills/)"
exec "$copy/evals/claude/run.sh" "$@"
