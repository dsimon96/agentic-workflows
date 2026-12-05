#!/usr/bin/env bash
# The importer alone. Nothing settles what counts as a duplicate.
exec bash "$(dirname "$0")/../fixtures/importer.sh"
