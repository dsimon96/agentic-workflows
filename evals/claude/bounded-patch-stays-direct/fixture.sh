#!/usr/bin/env bash
# The importer with its tests. test_retry_does_not_duplicate fails.
exec bash "$(dirname "$0")/../fixtures/importer.sh" --tests
