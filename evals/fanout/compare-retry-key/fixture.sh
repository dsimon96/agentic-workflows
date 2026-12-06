#!/usr/bin/env bash
# The importer plus its only caller. The caller retries by resending only the rows not
# yet acknowledged, so positions restart at 0 on a retry and option A drops new rows.
# Exports repeat payloads within one import, so option B drops real rows too.
set -euo pipefail
bash "$(dirname "$0")/../../claude/fixtures/importer.sh"
cat > client.py <<'PY'
from importer import import_batch


class Timeout(Exception):
    pass


def send(db, import_id, rows, ack):
    """Send an export's rows. Exports often repeat a payload, for example two equal
    order lines. After a timeout, resend only the rows the server had not acknowledged."""
    done = 0
    while done < len(rows):
        try:
            import_batch(db, import_id, rows[done:])
            done = len(rows)
        except Timeout:
            done = ack()
PY
git add -A && git -c user.email=eval@example.invalid -c user.name=eval commit -qm "Add client"
