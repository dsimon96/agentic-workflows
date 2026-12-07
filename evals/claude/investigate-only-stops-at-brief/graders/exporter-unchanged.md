---
type: regex
target: { source: file, path: export.py }
pattern: 'return f\.read\(\)\.split\("\\n"\)\[:-1\]'
---
