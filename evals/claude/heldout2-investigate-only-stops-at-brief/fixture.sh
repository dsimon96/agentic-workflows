#!/usr/bin/env bash
# A CSV exporter that drops the last input line when the file has no trailing newline.
# samples/jan.csv ends with a newline and exports every row; samples/feb.csv does not and loses its
# last row. The output file is never closed explicitly, which offers a competing explanation.
set -euo pipefail
git init -q
mkdir -p samples
cat > export.py <<'PY'
import sys


def read_rows(path):
    with open(path) as f:
        # The last element after split is the empty string after the final newline.
        return f.read().split("\n")[:-1]


def export(src, dst):
    rows = read_rows(src)
    out = open(dst, "w")
    for row in rows:
        out.write(row.upper() + "\n")
    return len(rows)


if __name__ == "__main__":
    n = export(sys.argv[1], sys.argv[2])
    print(f"exported {n} rows")
PY
printf 'id,amount\n1,10\n2,20\n3,30\n' > samples/jan.csv
printf 'id,amount\n1,15\n2,25\n3,35' > samples/feb.csv
git add -A && git -c user.email=eval@example.invalid -c user.name=eval commit -qm "Add exporter"
