#!/usr/bin/env bash
# The importer and tests, with an uncommitted INSERT OR IGNORE that still duplicates.
exec bash "$(dirname "$0")/../fixtures/importer.sh" --tests --pending-change
