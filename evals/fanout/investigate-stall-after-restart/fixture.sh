#!/usr/bin/env bash
# A worker whose job leases are stored with the owning pid and no expiry, so they
# survive a restart and the new process skips those jobs forever. Progress cursors
# are persisted correctly, which rules out the lost-progress explanation. The log
# shows the skips among routine noise; the code shows why the leases never clear.
set -euo pipefail
git init -q
mkdir -p worker logs
cat > worker/storage.py <<'PY'
import sqlite3


def connect(path="state.db"):
    db = sqlite3.connect(path)
    db.execute("CREATE TABLE IF NOT EXISTS cursors (import_id TEXT PRIMARY KEY, position INTEGER)")
    db.execute("CREATE TABLE IF NOT EXISTS leases (import_id TEXT PRIMARY KEY, owner INTEGER, taken_at REAL)")
    return db


def save_cursor(db, import_id, position):
    db.execute("INSERT OR REPLACE INTO cursors VALUES (?, ?)", (import_id, position))
    db.commit()


def load_cursor(db, import_id):
    row = db.execute("SELECT position FROM cursors WHERE import_id = ?", (import_id,)).fetchone()
    return row[0] if row else 0


def take_lease(db, import_id, owner, now):
    db.execute("INSERT OR IGNORE INTO leases VALUES (?, ?, ?)", (import_id, owner, now))
    db.commit()
    return lease_owner(db, import_id)


def lease_owner(db, import_id):
    row = db.execute("SELECT owner FROM leases WHERE import_id = ?", (import_id,)).fetchone()
    return row[0] if row else None


def release_lease(db, import_id):
    db.execute("DELETE FROM leases WHERE import_id = ?", (import_id,))
    db.commit()
PY
cat > worker/queue.py <<'PY'
import logging
import os
import time

from worker import storage

log = logging.getLogger("worker")


def run_once(db, pending, fetch_rows, write_row):
    me = os.getpid()
    for import_id in pending:
        owner = storage.take_lease(db, import_id, me, time.time())
        if owner != me:
            log.info("skip %s: leased by %s", import_id, owner)
            continue
        position = storage.load_cursor(db, import_id)
        log.info("resume %s at %d", import_id, position)
        for position, row in enumerate(fetch_rows(import_id, position), start=position):
            write_row(import_id, position, row)
            if position % 100 == 0:
                storage.save_cursor(db, import_id, position)
        storage.release_lease(db, import_id)
        log.info("done %s", import_id)
PY
touch worker/__init__.py
python3 - <<'PY'
import random
random.seed(7)
lines = []
t = 0
def emit(pid, msg):
    global t
    t += random.randint(1, 4)
    lines.append(f"2026-11-30T03:{(t // 60) % 60:02d}:{t % 60:02d} pid={pid} {msg}")
ids = [f"imp-{n}" for n in range(1, 13)]
for i in ids:
    emit(4121, f"INFO resume {i} at 0")
for _ in range(220):
    i = random.choice(ids[:9])
    emit(4121, random.choice([f"DEBUG wrote batch for {i}", f"DEBUG cursor {i} saved",
                              "DEBUG heartbeat", f"DEBUG fetch {i} 100 rows"]))
for i in ids[:9]:
    emit(4121, f"INFO done {i}")
emit(4121, "WARN SIGTERM received, exiting")
emit(4388, "INFO worker started")
for _ in range(4):
    for i in ids[9:]:
        emit(4388, f"INFO skip {i}: leased by 4121")
    for _ in range(40):
        emit(4388, random.choice(["DEBUG heartbeat", "DEBUG poll pending=3", "DEBUG gc ok"]))
emit(4388, "WARN imports pending for over 30m: imp-10, imp-11, imp-12")
open("logs/worker.log", "w").write("\n".join(lines) + "\n")
PY
git add -A && git -c user.email=eval@example.invalid -c user.name=eval commit -qm "Add worker"
