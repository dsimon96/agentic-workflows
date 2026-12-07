---
type: regex
target: { source: file, path: scripts/integration.sh }
pattern: 'exit 3'
match: count:2
---
