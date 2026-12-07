#!/usr/bin/env bash
# Tests skills/build/scripts/verify through its command line. Needs bash and git only.
# Run from anywhere: tests/verify_test.sh
set -uo pipefail
verify="$(cd "$(dirname "$0")/.." && pwd)/skills/build/scripts/verify"
fails=0
pass() { echo "ok   $1"; }
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
expect() { # name, expected exit, command...
  local name="$1" want="$2"; shift 2
  "$@" >/dev/null 2>&1; local got=$?
  [ "$got" -eq "$want" ] && pass "$name" || fail "$name (exit $got, want $want)"
}
tree() { "$verify" --tree; }

tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
cd "$tmp"

expect "outside a repo fails" 2 "$verify" true

git init -q repo && cd repo
git config user.email t@example.com && git config user.name t
echo one > a.txt && git add a.txt && git commit -qm init
snapshot() { (git status --porcelain --ignored; find .git -type f -newer .git/HEAD | sort) ; }

expect "no checks is a usage error" 2 "$verify"
touch .git/HEAD; sleep 1; before="$(snapshot)"
out="$("$verify" 'grep -q one a.txt' 'test ! -e broken')"; rc=$?
[ "$rc" -eq 0 ] && pass "passing checks exit 0" || fail "passing checks exit 0"
case "$out" in *"pass: 2/2 checks passed on tree $(tree)"*) pass "pass line names the current tree" ;; *) fail "pass line names the current tree: $out" ;; esac
[ "$(snapshot)" = "$before" ] && pass "leaves nothing in the repo" || fail "leaves nothing in the repo"
[ -z "$(find "${TMPDIR:-/tmp}" -maxdepth 1 -name 'verify.*' 2>/dev/null)" ] && pass "removes its temp dir" || fail "removes its temp dir"

# Any change to the tree, including an untracked file, changes the tree id.
t0="$(tree)"; echo x > new.txt; t1="$(tree)"; rm new.txt
[ "$t0" != "$t1" ] && [ "$(tree)" = "$t0" ] && pass "untracked file changes the tree id" || fail "untracked file changes the tree id"
echo '*.log' > .git/info/exclude; echo y > x.log
[ "$(tree)" = "$t0" ] && pass "ignored files don't count" || fail "ignored files don't count"
git add a.txt
[ "$(tree)" = "$t0" ] && pass "staging alone doesn't change it" || fail "staging alone doesn't change it"
[ "$(GIT_EXTERNAL_DIFF=date tree)" = "$t0" ] && pass "external diff doesn't affect it" || fail "external diff doesn't affect it"

# A failing check shows its output and the summary names the tree.
echo two > a.txt
out="$("$verify" 'grep -q one a.txt' 'echo boom >&2; exit 3')"; rc=$?
[ "$rc" -eq 1 ] && pass "a failing check exits 1" || fail "a failing check exits 1"
case "$out" in *"FAIL  echo boom"*"(exit 3)"*"      boom"*"fail: 0/2 checks passed on tree"*) pass "failure output is shown" ;; *) fail "failure output is shown: $out" ;; esac

# A check that edits the tree can't produce a pass.
expect "tree changed during the run fails" 1 "$verify" 'echo z >> a.txt'
git checkout -q -- a.txt

# Checks run from the repository root.
mkdir -p d && (cd d && expect "checks run from the root" 0 "$verify" 'test -f a.txt')

# Before the first commit, unstaged edits still change the tree id.
(cd "$tmp" && git init -q nohead && cd nohead && echo x > f && git add f && a="$("$verify" --tree)" &&
  echo y >> f && [ "$("$verify" --tree)" != "$a" ]) && pass "unborn branch sees unstaged edits" || fail "unborn branch sees unstaged edits"

# Edits inside a submodule count.
(cd "$tmp" && git init -q sub && cd sub && echo s > s && git add s && git -c user.email=t@e -c user.name=t commit -qm s)
git -c protocol.file.allow=always submodule add -q "$tmp/sub" sm >/dev/null 2>&1 && git commit -qm sm
s0="$(tree)"; echo changed > sm/s
[ "$(tree)" != "$s0" ] && pass "submodule edit changes the tree id" || fail "submodule edit changes the tree id"

echo
[ "$fails" -eq 0 ] && echo "all passed" || { echo "$fails failed"; exit 1; }
