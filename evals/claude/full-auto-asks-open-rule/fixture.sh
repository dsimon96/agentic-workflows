#!/usr/bin/env bash
# A signup module whose email column is unique only as typed. A comment hints at a
# case-insensitive rule, but no request, record or check states which addresses are the same person.
set -euo pipefail
git init -q
cat > accounts.py <<'PY'
import sqlite3


def connect(path=":memory:"):
    db = sqlite3.connect(path)
    db.execute("CREATE TABLE IF NOT EXISTS accounts (id INTEGER PRIMARY KEY, email TEXT UNIQUE)")
    return db


def register(db, email):
    """Create an account and return its id."""
    # Addresses should match case-insensitively.
    cur = db.execute("INSERT INTO accounts (email) VALUES (?)", (email,))
    db.commit()
    return cur.lastrowid
PY
git add -A && git -c user.email=eval@example.invalid -c user.name=eval commit -qm "Add accounts"
