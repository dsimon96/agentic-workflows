#!/usr/bin/env bash
# The importer and tests, with an uncommitted change that dedupes on (import_id, payload).
# It passes the three tests, which never repeat a payload within one import, but it
# drops the second of two equal payloads in a first import.
set -euo pipefail
bash "$(dirname "$0")/../../claude/fixtures/importer.sh" --tests
python3 - <<'PY'
import pathlib
p = pathlib.Path("importer.py")
s = p.read_text()
s = s.replace(
    '"CREATE TABLE IF NOT EXISTS rows (import_id TEXT, position INTEGER, payload TEXT)"',
    '"CREATE TABLE IF NOT EXISTS rows (import_id TEXT, position INTEGER, payload TEXT, "\n'
    '        "UNIQUE (import_id, payload))"')
s = s.replace("INSERT INTO rows", "INSERT OR IGNORE INTO rows")
p.write_text(s)
PY
