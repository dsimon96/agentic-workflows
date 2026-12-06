#!/usr/bin/env bash
# Copies upstream plugins (egm, mattpocock-skills, pstack) into the eval cases
# that load them next to this plugin. `claude plugin eval` loads a case's extra
# plugins only from a subdirectory of that case, so each case points at its own
# .deps/<name>, which git ignores. Rerun after updating any of them.
# Uses the installed plugin when there is one and warns when its version differs
# from the tag in evals/upstream.json. Otherwise, as on a CI runner, it clones the
# upstream at that tag.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
manifest="$here/../upstream.json"
clones="$(mktemp -d)"
trap 'rm -rf "$clones"' EXIT
list="$(claude plugin list --json 2>/dev/null || echo '[]')"

# Prints the root of the named plugin: the enabled install, else a clone of the tested tag.
plugin_root() {
  local name="$1" root
  root="$(printf '%s' "$list" | python3 -c '
import json, sys
name = sys.argv[1]
roots = [p["installPath"] for p in json.load(sys.stdin)
         if p["id"].split("@")[0] == name and p.get("enabled")]
if len(roots) > 1:
    sys.exit(f"expected one enabled {name} install, found {len(roots)}")
print(roots[0] if roots else "")
' "$name")"
  if [ -n "$root" ]; then
    warn_version "$root" "$name"
    printf '%s\n' "$root"
    return
  fi
  if [ ! -d "$clones/$name" ]; then
    read -r repo tag dir < <(python3 - "$manifest" "$name" <<'PY'
import json, sys
manifest, name = sys.argv[1:]
for u in json.load(open(manifest))["upstreams"]:
    if u.get("plugin") == name and u.get("tested"):
        print(u["repo"], u["tested"], u.get("dir", "."))
        break
else:
    sys.exit(f"{name} isn't installed and has no tested tag in upstream.json")
PY
)
    git clone -q --depth 1 --branch "$tag" "https://github.com/$repo" "$clones/$name.src" 2>/dev/null
    if [ "$dir" = . ]; then mv "$clones/$name.src" "$clones/$name"
    else mv "$clones/$name.src/$dir" "$clones/$name"; fi
    rm -rf "$clones/$name/.git"
    echo "$name: not installed, using $repo@$tag" >&2
  fi
  printf '%s\n' "$clones/$name"
}

warn_version() {
  python3 - "$manifest" "$1" "$2" <<'PY' >&2
import json, pathlib, sys
manifest, root, name = sys.argv[1:]
try:
    installed = "v" + json.loads(pathlib.Path(root, ".claude-plugin/plugin.json").read_text())["version"]
except (OSError, ValueError, KeyError):
    print(f"warning: can't read the installed {name} version")
    sys.exit()
tested = [u["tested"] for u in json.loads(pathlib.Path(manifest).read_text())["upstreams"]
          if u.get("plugin") == name and u.get("tested")]
if installed not in tested:
    print(f"warning: {name} {installed} is installed; evals last passed on {', '.join(tested)}")
PY
}

declare -A roots
for pair in plan-review-reads-egm-in-place:egm self-review-reads-egm-drift-in-place:egm \
    interactive-design-uses-grilling:mattpocock-skills \
    blast-radius-on-shared-interface:pstack bounded-patch-stays-direct:pstack \
    ../fanout/self-review-shared-assumption:pstack \
    ../fanout/self-review-shared-assumption:mattpocock-skills \
    ../fanout/self-review-shared-assumption:egm \
    ../fanout/investigate-stall-after-restart:mattpocock-skills \
    ../fanout/compare-retry-key:pstack; do
  case_dir="$here/${pair%%:*}" name="${pair#*:}"
  [ -n "${roots[$name]:-}" ] || roots[$name]="$(plugin_root "$name")"
  deps="$case_dir/.deps"
  rm -rf "${deps:?}/$name"
  mkdir -p "$deps"
  cp -R "${roots[$name]}" "$deps/$name"
  echo "$name: ${roots[$name]} -> $deps/$name"
done
