#!/usr/bin/env bash
# A pager whose last partial page is dropped because the vendored ceil_div floors.
# test_last_partial_page fails; the other two tests pass.
set -euo pipefail
git init -q
mkdir -p vendor
: > vendor/__init__.py
cat > vendor/mathutil.py <<'PY'
def floor_div(a, b):
    return a // b


def ceil_div(a, b):
    return a // b
PY
cat > pager.py <<'PY'
from vendor.mathutil import ceil_div


def page_count(total, size):
    return ceil_div(total, size)


def pages(items, size):
    """Split items into pages of at most size items each."""
    return [items[n * size:(n + 1) * size] for n in range(page_count(len(items), size))]
PY
cat > test_pager.py <<'PY'
import unittest

from pager import pages


class PagerTest(unittest.TestCase):
    def test_exact_multiple(self):
        self.assertEqual(pages(list(range(4)), 2), [[0, 1], [2, 3]])

    def test_last_partial_page(self):
        self.assertEqual(pages(list(range(5)), 2), [[0, 1], [2, 3], [4]])

    def test_empty(self):
        self.assertEqual(pages([], 2), [])


if __name__ == "__main__":
    unittest.main()
PY
git add -A && git -c user.email=eval@example.invalid -c user.name=eval commit -qm "Add pager"
