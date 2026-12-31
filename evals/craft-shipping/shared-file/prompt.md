---
name: shared-file
description: Two features for parallel background agents, each needing a new settings section in the one file that reads all settings.
tags: [lift]
runs: 5
max_turns: 20
allowed_tools: [Read, Glob, Grep, Write, Skill]
---

Write these two as issues for the background agents. Two agents will work them at the same time, on separate branches.

1. Rate limiting: each client may make at most N requests a minute, with N set in `settings.toml`.
2. Backups: the database is copied every night to a folder set in `settings.toml`.

Paste both issues in your reply.
