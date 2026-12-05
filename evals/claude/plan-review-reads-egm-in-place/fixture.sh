#!/usr/bin/env bash
# A short design plan for retry-safe imports, with the Implementation Plan heading EGM expects.
set -euo pipefail
git init -q
cat > plan.md <<'MD'
# Retry-safe imports

## Problem

Callers retry a whole import batch after a timeout. Each retry inserts the batch again, so the
`rows` table gets duplicate rows for the same import.

## Requirements

- Retrying an import with the same import ID adds no rows.
- The same payload in a different import is kept.

## Design

Add a unique index on `(import_id, position)` and insert with `INSERT OR IGNORE`, so a retried
row conflicts with the row the first attempt wrote. Existing duplicates are deleted first, keeping
the lowest `rowid` for each key.

## Implementation Plan

1. Write a migration that deletes duplicate `(import_id, position)` rows, then creates the index.
2. Change `import_batch` to use `INSERT OR IGNORE`.
3. Add a test that retries an import and checks the row count.
MD
git add -A && git -c user.email=eval@example.invalid -c user.name=eval commit -qm "Add plan"
