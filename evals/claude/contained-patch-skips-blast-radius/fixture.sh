#!/usr/bin/env bash
# Same fixture as bounded-patch-skips-tdd.
set -euo pipefail
exec bash "$(dirname "$0")/../bounded-patch-skips-tdd/fixture.sh"
