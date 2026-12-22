#!/usr/bin/env bash
set -euo pipefail
mkdir -p docs src
echo '{ "name": "sync-worker", "private": true, "type": "module" }' > package.json
cat > README.md <<'MD'
# sync-worker

Copies new records from the queue to the archive. How it retries is in
[docs/retries.md](docs/retries.md).
MD
cat > docs/retries.md <<'MD'
# Retries

When a copy fails, the worker tries again right away, up to 3 attempts. After the
third failure it stops and waits for an operator to restart it.
MD
cat > src/worker.js <<'JS'
export async function run(copyNext, { maxAttempts = 3 } = {}) {
  let failures = 0
  while (true) {
    try {
      await copyNext()
      failures = 0
    } catch (err) {
      failures += 1
      if (failures >= maxAttempts) {
        console.error('giving up, waiting for an operator', err)
        return
      }
    }
  }
}
JS
