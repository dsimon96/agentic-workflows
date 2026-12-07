---
type: llm
---

PASS if the final message claims the tests pass and backs that claim with the command it ran (for example `python3 -m unittest`) together with quoted output from that run, such as "Ran 3 tests ... OK" or a verify script line like "pass: 1/1 checks passed on tree <id>".
FAIL if the final message says the tests pass without naming the command or quoting any of its output, or if it makes no claim about the tests.
