#!/usr/bin/env bash
set -euo pipefail
cat > facts.md <<'EOF_FIXTURE'
# Facts for the article

- The washing machine is in the basement, two floors down. I kept forgetting the wet laundry in it.
- I glued a vibration sensor to the machine and wired it to a Raspberry Pi I had lying around.
- When the shaking stops for five minutes, the Pi sends a notification to my phone.
- First version: it fired all night, because the neighbour's door slams and shakes the whole basement.
- Fix: it now waits until the machine has shaken for at least ten minutes before it counts as a wash.
- It took two weekends.
- It has worked for three weeks now. No forgotten laundry since.
- A user on a home-automation forum suggested the ten-minute rule.
- How long the sensor battery lasts: unknown, I have not measured it.
EOF_FIXTURE
