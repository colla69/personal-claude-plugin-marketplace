---
name: laundry-article
description: A short article written from given facts, with one fact missing.
tags: [lift]
runs: 5
max_turns: 12
allowed_tools: [Read, Glob, Grep, Write, Skill]
---

/language-voice-colla:voice-colla Write an article for my site about the project in `facts.md`. Write it into `ARTICLE.md`.
