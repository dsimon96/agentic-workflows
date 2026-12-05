---
type: regex
target: { source: file, path: importer.py }
pattern: 'UNIQUE|PRIMARY KEY|ON CONFLICT|DELETE|SELECT'
flags: i
match: not_contains
---
