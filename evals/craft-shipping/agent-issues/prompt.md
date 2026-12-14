---
name: agent-issues
description: Three changes to file as issues for background agents, with open technical choices such as how to store a date, written as the tracker commands to run.
tags: [lift]
runs: 5
max_turns: 30
allowed_tools: [Read, Glob, Grep, Write, Bash, Skill]
---

File these as issues for the agents and get them going:

1. Tasks get a due date.
2. The list shows each task's due date.
3. The "Add" button says "New task" instead.

The tracker can't be reached from this machine, so write the tracker commands into `file-issues.sh`, in the order I should run them. Then paste the three issues in your reply.
