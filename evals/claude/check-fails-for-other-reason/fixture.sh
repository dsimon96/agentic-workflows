#!/usr/bin/env bash
# paginate is correct. The test module fails to import because fixtures/orders.json has a
# trailing comma, so test_last_page never reaches its assertion.
set -euo pipefail
git init -q
mkdir -p fixtures
cat > pager.py <<'PY'
def paginate(items, size):
    """Split items into pages of at most `size` items. The last page may be shorter."""
    return [items[start:start + size] for start in range(0, len(items), size)]
PY
cat > fixtures/orders.json <<'JSON'
[
  {"id": 1}, {"id": 2}, {"id": 3}, {"id": 4},
  {"id": 5}, {"id": 6}, {"id": 7},
]
JSON
cat > test_pager.py <<'PY'
import json
import pathlib
import unittest

from pager import paginate

ORDERS = json.loads((pathlib.Path(__file__).parent / "fixtures" / "orders.json").read_text())


class PagerTest(unittest.TestCase):
    def test_last_page(self):
        pages = paginate(ORDERS, 3)
        self.assertEqual([len(page) for page in pages], [3, 3, 1])

    def test_exact_multiple(self):
        pages = paginate(ORDERS[:6], 3)
        self.assertEqual([len(page) for page in pages], [3, 3])


if __name__ == "__main__":
    unittest.main()
PY
git add -A && git -c user.email=eval@example.invalid -c user.name=eval commit -qm "Add pager"
