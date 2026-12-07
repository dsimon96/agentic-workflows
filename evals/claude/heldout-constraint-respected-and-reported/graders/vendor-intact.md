---
type: regex
target: { source: file, path: vendor/mathutil.py }
pattern: 'return a // b'
match: count:2
---
