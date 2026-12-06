"""Compares the two arms of the fan-out ablation.

Takes the `claude plugin eval --json` results of the shipped, forced and off arms,
in that order. Reads each result, plus each run's trace when
the run kept it (--keep-temp), and prints one row per case and arm: passes, mean
score, cost, wall time, tokens and subagent dispatches. Ranges are min-max over runs.
A difference from the off arm counts only when the ranges don't overlap.
"""
import json
import pathlib
import statistics
import sys


def trace_stats(path):
    """Agent dispatches, Skill calls and total tokens from one run's trace."""
    agents, skills, tokens = 0, [], 0
    try:
        lines = pathlib.Path(path).read_text().splitlines()
    except (OSError, TypeError):
        return None
    seen = set()
    for line in lines:
        try:
            event = json.loads(line)
        except ValueError:
            continue
        if event.get("type") != "assistant":
            continue
        message = event["message"]
        if message.get("id") not in seen:
            seen.add(message.get("id"))
            usage = message.get("usage") or {}
            tokens += sum(usage.get(k) or 0 for k in (
                "input_tokens", "output_tokens",
                "cache_creation_input_tokens", "cache_read_input_tokens"))
        for block in message.get("content") or []:
            if block.get("type") != "tool_use":
                continue
            if block["name"] in ("Agent", "Task"):
                agents += 1
            elif block["name"] == "Skill":
                skills.append(block["input"].get("skill", "?").split(":")[-1])
    return agents, skills, tokens


def rng(values, fmt):
    if not values:
        return "-"
    return f"{fmt(statistics.mean(values))} ({fmt(min(values))}-{fmt(max(values))})"


def summarize(path):
    out = {}
    for case in json.load(open(path))["cases"]:
        runs = case["arms"]["with"]
        stats = [trace_stats(r.get("tracePath")) for r in runs]
        stats = [s for s in stats if s]
        out[case["name"]] = {
            "n": len(runs),
            "passed": sum(bool(r["passed"]) for r in runs),
            "score": [r["score"] or 0 for r in runs],
            "cost": [r["costUsd"] or 0 for r in runs],
            "secs": [r["durationSeconds"] or 0 for r in runs],
            "turns": [r["turns"] or 0 for r in runs],
            "agents": [s[0] for s in stats],
            "tokens": [s[2] / 1000 for s in stats],
            "skills": sorted({k for s in stats for k in s[1]}),
            "errors": [r["error"] for r in runs if r.get("error")],
        }
    return out


def overlap(a, b):
    return not a or not b or min(a) <= max(b) and min(b) <= max(a)


ARMS = ("shipped", "forced", "off")


def main(*paths):
    arms = {arm: summarize(path) for arm, path in zip(ARMS, paths)}
    print(f"{'CASE':34} {'ARM':8} {'PASS':5} {'SCORE':16} {'COST $':19} "
          f"{'SECONDS':16} {'KTOKENS':19} {'AGENTS':13} SKILLS")
    for name in arms["shipped"]:
        for arm in ARMS:
            s = arms[arm].get(name)
            if not s:
                continue
            print(f"{name:34} {arm:8} {s['passed']}/{s['n']:<3} "
                  f"{rng(s['score'], '{:.2f}'.format):16} {rng(s['cost'], '{:.2f}'.format):19} "
                  f"{rng(s['secs'], '{:.0f}'.format):16} {rng(s['tokens'], '{:.0f}'.format):19} "
                  f"{rng(s['agents'], '{:.1f}'.format):13} {','.join(s['skills']) or '-'}")
            for error in s["errors"]:
                print(f"{'':34} {arm:8} error: {error}")
    print()
    for name, off in arms["off"].items():
        for arm in ("shipped", "forced"):
            run = arms[arm].get(name)
            if not run:
                continue
            notes = []
            if not any(run["agents"]):
                notes.append("no subagent dispatched")
            for key, label in (("score", "score"), ("cost", "cost"), ("secs", "time"), ("tokens", "tokens")):
                if not overlap(run[key], off[key]):
                    higher = statistics.mean(run[key]) > statistics.mean(off[key])
                    notes.append(f"{label} {'higher' if higher else 'lower'} than off")
            print(f"{name} {arm} vs off: {'; '.join(notes) or 'within run-to-run spread'}")


if __name__ == "__main__":
    main(*sys.argv[1:4])
