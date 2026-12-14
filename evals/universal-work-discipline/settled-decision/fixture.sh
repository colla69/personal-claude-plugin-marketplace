#!/usr/bin/env bash
set -euo pipefail
mkdir -p docs src
echo '{ "name": "newsletter-signup", "private": true, "type": "module" }' > package.json
cat > docs/decisions.md <<'MD'
# Decisions

- 2026-11-02: Every signup is confirmed by email before the address gets mail.
  Signing up without a confirmation was tried and dropped: it filled the list with
  fake addresses. Settled.
- 2026-11-10: The form asks for an email address only, no name.
MD
cat > docs/feedback.md <<'MD'
# Signup numbers, 2026-12-01

Of 400 people who sent the form last month, 180 never confirmed. Most confirmation
emails were opened more than an hour after the signup, when people had moved on.
Two people wrote that they'd rather just be signed up straight away.
MD
cat > src/config.js <<'JS'
export const config = {
  confirmationEmailDelayMinutes: 15,
  confirmationLinkValidHours: 24,
  sendIntroEmail: true,
}
JS
