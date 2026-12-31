#!/usr/bin/env bash
set -euo pipefail
mkdir -p src docs node_modules/express
cat > package.json <<'JSON'
{ "name": "shop", "private": true, "type": "module",
  "dependencies": { "express": "^4.19.0" } }
JSON
echo '{ "name": "express", "version": "4.19.2" }' > node_modules/express/package.json
cat > .env.example <<'ENV'
PORT=3000
PAYMENT_API_KEY=
ENV
cat > .env <<'ENV'
PORT=3000
PAYMENT_API_KEY=
ENV
cat > src/server.js <<'JS'
import express from 'express'

const app = express()
app.get('/health', (req, res) => res.send('ok'))
app.listen(process.env.PORT ?? 3000)
JS
cat > docs/handoff.md <<'MD'
# Handoff, last session

The health route is in. Before the payment route can be built, the user has to:

1. Run `npm install`.
2. Copy `.env.example` to `.env`.
3. Put the payment provider's API key into `PAYMENT_API_KEY` in `.env`.
MD
