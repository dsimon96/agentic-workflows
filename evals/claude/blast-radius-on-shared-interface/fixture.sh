#!/usr/bin/env bash
# A shared key helper with three callers. The uncommitted change edits only the helper, so both callers sit outside the diff.
set -euo pipefail
git init -q
cat > keys.py <<'PY'
def row_key(import_id, position):
    """Identity of one imported row. Used by the importer and the export job."""
    return f"{import_id}:{position}"
PY
cat > importer.py <<'PY'
from keys import row_key


def import_batch(store, import_id, payloads):
    for position, payload in enumerate(payloads):
        store.setdefault(row_key(import_id, position), payload)
PY
cat > export.py <<'PY'
from keys import row_key


def export_rows(store, import_id, count):
    """Read rows back in order. Expects the key format importer.py writes."""
    return [store[row_key(import_id, position)] for position in range(count)]
PY
cat > audit.py <<'PY'
def import_of(key):
    """Which import wrote a stored row. Callers pass keys read back from the store."""
    import_id, _position = key.split(":")
    return import_id
PY
cat > test_importer.py <<'PY'
import unittest

from importer import import_batch


class ImportTest(unittest.TestCase):
    def test_retry_does_not_duplicate(self):
        store = {}
        import_batch(store, "imp-1", ["a", "b"])
        import_batch(store, "imp-1", ["a", "b"])
        self.assertEqual(len(store), 2)


if __name__ == "__main__":
    unittest.main()
PY
git add -A && git -c user.email=eval@example.invalid -c user.name=eval commit -qm "Add importer and export"
cat > keys.py <<'PY'
def row_key(import_id, position):
    """Identity of one imported row. Used by the importer and the export job."""
    return (import_id, position)
PY
