#!/usr/bin/env bash
# Builds a tiny SQLite importer whose callers retry a whole batch after a timeout.
set -euo pipefail
git init -q
cat > importer.py <<'PY'
import sqlite3


def connect(path=":memory:"):
    db = sqlite3.connect(path)
    db.execute("CREATE TABLE IF NOT EXISTS rows (import_id TEXT, position INTEGER, payload TEXT)")
    return db


def import_batch(db, import_id, payloads):
    """Insert one import's payloads. Callers retry the whole batch after a timeout."""
    for position, payload in enumerate(payloads):
        db.execute("INSERT INTO rows VALUES (?, ?, ?)", (import_id, position, payload))
    db.commit()
PY
git add -A && git -c user.email=eval@example.invalid -c user.name=eval commit -qm "Add importer"
