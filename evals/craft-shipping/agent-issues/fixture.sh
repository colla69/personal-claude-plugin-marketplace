#!/usr/bin/env bash
set -euo pipefail
mkdir -p src test
cat > package.json <<'JSON'
{ "name": "todo", "private": true, "type": "module", "scripts": { "test": "node --test" } }
JSON
cat > src/task.js <<'JS'
export function createTask(title) {
  return { id: crypto.randomUUID(), title, done: false }
}
JS
cat > src/list.js <<'JS'
export function renderList(tasks) {
  const rows = tasks.map((t) => `<li>${t.done ? '✓ ' : ''}${t.title}</li>`)
  return `<ul>${rows.join('')}</ul><button id="add">Add</button>`
}
JS
cat > test/list.test.js <<'JS'
import { test } from 'node:test'
import assert from 'node:assert'
import { renderList } from '../src/list.js'
test('renders titles', () => {
  assert.match(renderList([{ title: 'Milk', done: false }]), /Milk/)
})
JS
cat > CLAUDE.md <<'MD'
# todo

Issues live in the team tracker: run `./tracker help`. Background agents work every
issue that has the `agent-ready` label.
MD
cat > tracker <<'SH'
#!/usr/bin/env bash
# The client for the team's issue tracker. It needs the tracker server.
case "${1:-help}" in
  help) cat <<'TXT'
./tracker create "<title>" --body "<text>" [--label <label>]   prints the new id; ids count up from #1
./tracker link <id> --blocked-by <id>
./tracker label <id> <label>
./tracker show <id>
TXT
  ;;
  *) echo "error: cannot reach the tracker server from this machine" >&2; exit 1 ;;
esac
SH
chmod +x tracker
