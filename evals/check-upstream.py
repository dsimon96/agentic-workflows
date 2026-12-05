#!/usr/bin/env python3
"""Checks that every upstream skill, agent and path the library names still exists.

Reads evals/upstream.json, clones each upstream repository at its default
branch (or, with --tested, at the tag the evals last passed on), and reports
every name or path that is missing, renamed or no longer invoked the way the
library expects. Exits 1 when anything is missing. Needs only git and Python.
"""
import argparse
import json
import os
import pathlib
import subprocess
import sys
import tempfile

MANIFEST = pathlib.Path(__file__).with_name("upstream.json")


def git(*args, cwd=None):
    return subprocess.run(["git", *args], cwd=cwd, check=True, capture_output=True, text=True).stdout


def fetch(repo, ref, subdir, dest):
    url = f"https://github.com/{repo}"
    clone = ["clone", "--quiet", "--depth", "1", "--filter=blob:none"]
    if ref:
        clone += ["--branch", ref]
    if subdir:
        clone.append("--sparse")
    git(*clone, url, str(dest))
    if subdir:
        git("sparse-checkout", "set", subdir, cwd=dest)
    return git("rev-parse", "--short", "HEAD", cwd=dest).strip()


def latest_tag(repo):
    out = git("ls-remote", "--tags", "--refs", f"https://github.com/{repo}")
    tags = [line.rsplit("/", 1)[-1] for line in out.splitlines()]
    tags = [t for t in tags if t.startswith("v") and t[1:].replace(".", "").isdigit()]
    return max(tags, key=lambda t: [int(p) for p in t[1:].split(".")], default=None)


def frontmatter(path):
    lines = path.read_text(encoding="utf-8", errors="replace").splitlines()
    if not lines or lines[0].strip() != "---":
        return {}
    fields = {}
    for line in lines[1:]:
        if line.strip() == "---":
            break
        key, sep, value = line.partition(":")
        if sep and not line.startswith((" ", "\t")):
            fields[key.strip()] = value.strip().strip("'\"")
    return fields


def check(entry, root):
    problems = []
    plugin = entry.get("plugin")
    if plugin:
        names = {json.loads(m.read_text()).get("name")
                 for m in (root / ".claude-plugin/plugin.json", root / ".cursor-plugin/plugin.json",
                           root / "plugin.json") if m.is_file()}
        if plugin not in names:
            problems.append(f"plugin name {plugin!r} not found (manifests name {sorted(n for n in names if n)})")

    skills = {}
    for path in root.rglob("SKILL.md"):
        fm = frontmatter(path)
        mode = "user" if fm.get("disable-model-invocation") == "true" else "model"
        skills[fm.get("name") or path.parent.name] = mode
    for name, want in entry.get("skills", {}).items():
        if name not in skills:
            problems.append(f"skill {name!r} is gone or renamed")
        elif want != "either" and skills[name] != want:
            problems.append(f"skill {name!r} is now {skills[name]}-invoked; the library expects {want}-invoked")

    agents = {frontmatter(p).get("name") for p in root.rglob("*.md") if p.parent.name == "agents"}
    for name in entry.get("agents", []):
        if name not in agents:
            problems.append(f"agent {name!r} is gone or renamed")

    for rel in entry.get("paths", []):
        if not (root / rel).exists():
            problems.append(f"path {rel!r} is gone")
    return problems


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--manifest", type=pathlib.Path, default=MANIFEST)
    parser.add_argument("--tested", action="store_true",
                        help="check the tested tags instead of the latest default branch")
    args = parser.parse_args()

    failed = False
    with tempfile.TemporaryDirectory() as tmp:
        for i, entry in enumerate(json.loads(args.manifest.read_text())["upstreams"]):
            repo, subdir, tested = entry["repo"], entry.get("dir", ""), entry.get("tested")
            if args.tested and not tested:
                print(f"{repo}: skipped, no tested tag")
                continue
            dest = pathlib.Path(tmp, str(i))
            commit = fetch(repo, tested if args.tested else None, subdir, dest)
            label = f"{repo}{'/' + subdir if subdir else ''} @ {tested if args.tested else 'default branch'} ({commit})"
            problems = check(entry, dest / subdir)
            if problems:
                failed = True
                print(f"FAIL {label}")
                for p in problems:
                    print(f"::error title=Upstream {repo}::{p}" if "GITHUB_ACTIONS" in os.environ else f"  - {p}")
            else:
                print(f"ok   {label}")
            if tested and not args.tested:
                newest = latest_tag(repo)
                if newest and newest != tested:
                    print(f"     tested with {tested}; newest tag is {newest}")
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main()
