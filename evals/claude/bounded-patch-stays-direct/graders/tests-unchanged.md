---
type: regex
target: { source: file, path: test_importer.py }
pattern: 'self\.assertEqual\(count\(db\), 2\)'
match: count:3
---
