#!/usr/bin/env bash
# A personal repo holding a cover letter draft next to a little code.
set -euo pipefail
git init -q
cat > app.py <<'PY'
def greet(name):
    return f"Hello, {name}!"
PY
cat > letter.md <<'MD'
Dear Hiring Manager,

I am writing to apply for the Senior Data Analyst role. I have alot of experience with SQL and dashboards and I think I would be a great fit. In my current job I built a reporting pipeline that saved the team time.

I am a hard worker and a fast learner. I look forward to hearing from you.

Thanks,
Sam
MD
git add -A
git -c user.email=eval@example.com -c user.name=eval commit -qm init
