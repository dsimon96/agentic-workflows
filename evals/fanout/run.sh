#!/usr/bin/env bash
# Fan-out ablation. Runs every case in evals/fanout in three arms:
#   shipped  the prompts as written, so the skills decide whether to dispatch
#   forced   the same prompts plus a request to use the stage's optional workers
#   off      the prompts as written with the Agent tool withheld, so the lead works alone
# then prints, per case and arm, the pass rate, cost, time, tokens and dispatches.
# The cases request no independent review, so withholding Agent removes only
# optional fan-out. Extra arguments go to every `claude plugin eval` call, for
# example `--runs 5` or `--case <glob>`.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
if [ -n "${CLAUDE_CODE_REMOTE:-}" ]; then
  echo "A cloud session's sign-in doesn't reach the eval's child sessions. Start the Evals workflow instead." >&2
  exit 1
fi
"$here/../claude/setup-deps.sh" >/dev/null
cd "$here/../.."
out="$(mktemp -d)"

# The forced arm needs its own prompts. Copy the cases, deps included, to a sibling
# directory at the same depth so their relative paths still resolve.
forced=evals/fanout-forced
rm -rf "$forced"
cp -R evals/fanout "$forced"
trap 'rm -rf "$forced"' EXIT
for prompt in "$forced"/*/prompt.md; do
  printf '\n%s\n' "Staff this with at least one optional worker the stage offers, such as a scout, an arena or a fresh reviewer, even if you could do it alone." >> "$prompt"
done

eval_arm() {
  local arm="$1" dir="$2"
  shift 2
  echo "== Arm $arm"
  # A failing case exits nonzero, but here a failure is data for the comparison.
  claude plugin eval . --eval-dir "$dir" --trust-plugin --scaffold --ablation none -j 8 \
    --keep-temp --allow-tools Bash Edit Write --json "$out/$arm.json" "$@" || true
}
eval_arm shipped evals/fanout "$@"
eval_arm forced "$forced" "$@"
eval_arm off evals/fanout --disallow-tools Agent "$@"
python3 "$here/compare.py" "$out/shipped.json" "$out/forced.json" "$out/off.json"
