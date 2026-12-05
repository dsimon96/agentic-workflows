#!/usr/bin/env bash
# Copies installed upstream plugins (egm, mattpocock-skills, pstack) into the
# eval cases that load them next to this plugin. `claude plugin eval` loads a
# case's extra plugins only from a subdirectory of that case, so each case points
# at its own .deps/<name>, which git ignores. Rerun after updating any of them.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
list="$(claude plugin list --json)"
for pair in plan-review-reads-egm-in-place:egm self-review-reads-egm-drift-in-place:egm \
    interactive-design-uses-grilling:mattpocock-skills \
    blast-radius-on-shared-interface:pstack contained-patch-skips-blast-radius:pstack; do
  case_dir="$here/${pair%%:*}" name="${pair#*:}"
  deps="$case_dir/.deps"
  root="$(printf '%s' "$list" | python3 -c '
import json, sys
name = sys.argv[1]
roots = [p["installPath"] for p in json.load(sys.stdin)
         if p["id"].split("@")[0] == name and p.get("enabled")]
if len(roots) != 1:
    sys.exit(f"expected one enabled {name} install, found {len(roots)}")
print(roots[0])
' "$name")"
  rm -rf "${deps:?}/$name"
  mkdir -p "$deps"
  cp -R "$root" "$deps/$name"
  echo "$name: $root -> $deps/$name"
done
