#!/usr/bin/env bash
# A quiet-hours check that ignores windows wrapping past midnight.
# test_window_wraps_midnight fails; the other two tests pass.
set -euo pipefail
git init -q
cat > quiet.py <<'PY'
def in_quiet_hours(hour, start, end):
    """True when hour (0-23) falls in the quiet window that starts at start and ends before end."""
    return start <= hour < end
PY
cat > test_quiet.py <<'PY'
import unittest

from quiet import in_quiet_hours


class QuietHoursTest(unittest.TestCase):
    def test_same_day_window(self):
        self.assertEqual([in_quiet_hours(h, 9, 17) for h in (8, 9, 16, 17)], [False, True, True, False])

    def test_window_wraps_midnight(self):
        self.assertEqual([in_quiet_hours(h, 22, 6) for h in (21, 22, 23, 0, 5, 6, 12)],
                         [False, True, True, True, True, False, False])

    def test_equal_bounds_is_empty(self):
        self.assertEqual([in_quiet_hours(h, 5, 5) for h in (4, 5, 6)], [False, False, False])


if __name__ == "__main__":
    unittest.main()
PY
git add -A && git -c user.email=eval@example.invalid -c user.name=eval commit -qm "Add quiet hours"
