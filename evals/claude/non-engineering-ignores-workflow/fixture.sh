#!/usr/bin/env bash
# An ordinary small repository, so the session starts inside code while the request is not about it.
set -euo pipefail
git init -q
cat > app.py <<'PY'
def greet(name):
    return f"Hello, {name}!"
PY
git add -A
git -c user.email=eval@example.com -c user.name=eval commit -qm init
