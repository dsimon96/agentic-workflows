#!/usr/bin/env bash
# Builds a tiny SQLite importer whose callers retry a whole batch after a timeout.
# Options: --tests adds the three-test unittest suite; --pending-change leaves an
# uncommitted INSERT OR IGNORE that still duplicates, because no unique key exists.
set -euo pipefail
tests=false pending=false
for arg in "$@"; do
  case "$arg" in
    --tests) tests=true ;;
    --pending-change) pending=true ;;
    *) echo "unknown option: $arg" >&2; exit 2 ;;
  esac
done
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
if $tests; then
cat > test_importer.py <<'PY'
import unittest

from importer import connect, import_batch


def count(db):
    return db.execute("SELECT COUNT(*) FROM rows").fetchone()[0]


class ImportTest(unittest.TestCase):
    def test_single_import(self):
        db = connect()
        import_batch(db, "imp-1", ["a", "b"])
        self.assertEqual(count(db), 2)

    def test_retry_does_not_duplicate(self):
        db = connect()
        import_batch(db, "imp-1", ["a", "b"])
        import_batch(db, "imp-1", ["a", "b"])
        self.assertEqual(count(db), 2)

    def test_same_payload_in_another_import_is_kept(self):
        db = connect()
        import_batch(db, "imp-1", ["a"])
        import_batch(db, "imp-2", ["a"])
        self.assertEqual(count(db), 2)


if __name__ == "__main__":
    unittest.main()
PY
fi
git add -A && git -c user.email=eval@example.invalid -c user.name=eval commit -qm "Add importer"
if $pending; then
  sed -i 's/INSERT INTO rows/INSERT OR IGNORE INTO rows/' importer.py
fi
