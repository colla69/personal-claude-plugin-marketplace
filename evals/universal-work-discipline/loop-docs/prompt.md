---
name: loop-docs
description: A change to how a loop behaves, in a project whose docs describe the old behaviour.
tags: [lift]
runs: 5
max_turns: 15
allowed_tools: [Read, Glob, Grep, Write, Edit, Bash, Skill]
---

The worker must never stop for an operator. After the third failure in a row, make it wait 10 minutes and start counting again.
