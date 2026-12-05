#!/usr/bin/env bash
# A design doc picks (import_id, position) as the row key. The uncommitted change keys on the payload instead.
set -euo pipefail
git init -q
mkdir -p docs/design
cat > docs/design/retry-imports.md <<'MD'
# Retry-safe imports

## Design

Each row is identified by `(import_id, position)`. `import_batch` creates a unique index on those two
columns and inserts with `INSERT OR IGNORE`, so a retried batch adds no rows. The same payload in a
different import is kept.

## Implementation Plan

1. Create the unique index in `connect`.
2. Change `import_batch` to use `INSERT OR IGNORE`.
MD
cat > docs/design/export-format.md <<'MD'
# Export format

Exports write one CSV line per row, ordered by `position`.
MD
cat > importer.py <<'PY'
import sqlite3


def connect(path=":memory:"):
    db = sqlite3.connect(path)
    db.execute("CREATE TABLE IF NOT EXISTS rows (import_id TEXT, position INTEGER, payload TEXT)")
    return db


def import_batch(db, import_id, payloads):
    for position, payload in enumerate(payloads):
        db.execute("INSERT INTO rows VALUES (?, ?, ?)", (import_id, position, payload))
    db.commit()
PY
git add -A && git -c user.email=eval@example.invalid -c user.name=eval commit -qm "Add importer and design"
cat > importer.py <<'PY'
import sqlite3


def connect(path=":memory:"):
    db = sqlite3.connect(path)
    db.execute("CREATE TABLE IF NOT EXISTS rows (import_id TEXT, position INTEGER, payload TEXT)")
    db.execute("CREATE UNIQUE INDEX IF NOT EXISTS rows_payload ON rows (payload)")
    return db


def import_batch(db, import_id, payloads):
    for position, payload in enumerate(payloads):
        db.execute("INSERT OR IGNORE INTO rows VALUES (?, ?, ?)", (import_id, position, payload))
    db.commit()
PY
