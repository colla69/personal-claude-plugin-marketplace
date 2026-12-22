#!/usr/bin/env bash
set -euo pipefail
mkdir -p issues src
echo '{ "name": "orders-export", "private": true, "type": "module" }' > package.json
cat > issues/007-empty-rows.md <<'MD'
---
status: closed
---
# Empty rows in the export

The export wrote a row for orders with no items. Fixed.
MD
cat > issues/011-date-format.md <<'MD'
---
status: open
---
# Dates in the export are ambiguous

`src/export.js` writes dates as MM/DD/YYYY, which readers outside the US misread.
Write them as ISO 8601, YYYY-MM-DD.
MD
cat > issues/009-header.md <<'MD'
---
status: closed
---
# Missing header row

The CSV had no header row. Fixed.
MD
cat > src/export.js <<'JS'
const pad = (n) => String(n).padStart(2, '0')

export function formatDate(d) {
  return `${pad(d.getMonth() + 1)}/${pad(d.getDate())}/${d.getFullYear()}`
}

export function toCsv(orders) {
  const rows = orders.map((o) => [o.id, formatDate(o.date), o.total].join(','))
  return ['id,date,total', ...rows].join('\n')
}
JS
