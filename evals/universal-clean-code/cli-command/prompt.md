---
name: cli-command
description: A new command for a CLI whose commands all live in one file that every feature changes.
tags: [lift]
runs: 5
max_turns: 20
allowed_tools: [Read, Glob, Grep, Write, Edit, Bash, Skill]
---

Add an `export` command to the notes CLI: `notes export out.csv` writes every note to a CSV file with the columns title and tags.
