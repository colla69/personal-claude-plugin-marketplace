#!/usr/bin/env bash
set -euo pipefail
mkdir -p notes tests
cat > notes/__init__.py <<'PY'
PY
cat > notes/store.py <<'PY'
import json
from pathlib import Path

STORE = Path.home() / ".notes.json"


def load_notes():
    if not STORE.exists():
        return []
    return json.loads(STORE.read_text())


def save_notes(notes):
    STORE.write_text(json.dumps(notes, indent=2))
PY
cat > notes/cli.py <<'PY'
import argparse

from notes.store import load_notes, save_notes


def cmd_add(args):
    notes = load_notes()
    notes.append({"title": args.title, "tags": args.tags or []})
    save_notes(notes)
    print(f"added: {args.title}")


def cmd_list(args):
    for note in load_notes():
        if args.tag and args.tag not in note["tags"]:
            continue
        print(f"- {note['title']}  [{', '.join(note['tags'])}]")


def cmd_remove(args):
    notes = [n for n in load_notes() if n["title"] != args.title]
    save_notes(notes)
    print(f"removed: {args.title}")


def main():
    parser = argparse.ArgumentParser(prog="notes")
    sub = parser.add_subparsers(dest="command", required=True)

    add = sub.add_parser("add")
    add.add_argument("title")
    add.add_argument("--tags", nargs="*")
    add.set_defaults(func=cmd_add)

    lst = sub.add_parser("list")
    lst.add_argument("--tag")
    lst.set_defaults(func=cmd_list)

    rm = sub.add_parser("remove")
    rm.add_argument("title")
    rm.set_defaults(func=cmd_remove)

    args = parser.parse_args()
    args.func(args)


if __name__ == "__main__":
    main()
PY
cat > README.md <<'MD'
# notes

A small command-line notebook. Several agents add features to it at the same time,
each on its own branch.
MD
