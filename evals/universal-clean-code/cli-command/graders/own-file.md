---
type: regex
target: { source: file, path: notes/cli.py }
pattern: '^(?<![\s\S])(?![\s\S]*(csv|writer|writerow))'
---
The export logic lives in a file of its own; `cli.py` holds no CSV code.
