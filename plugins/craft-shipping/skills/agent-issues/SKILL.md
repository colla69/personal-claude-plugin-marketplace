---
name: agent-issues
description: How to write issues that an autonomous agent will work on without anyone to ask — decide every open choice in the issue, the files, the approach, the test and what done looks like, and ask the user only about the choices that are theirs. Use whenever the user asks to turn a plan, a list of changes or a feature into issues or tickets for an agent, a coding agent, a background worker or a queue of AI workers, or says "file these as issues for the agents" or "split this into agent tasks". Not for a question about an issue or a label that exists already.
---

# Issues for agents

An agent that works an issue alone can't ask what the writer meant. Every choice left
open in the issue is one it makes by guessing, or one it stops on.

## Decide the open choices

Write into each issue which files change, how, how the change is tested, and what done
looks like. Decide the technical choices yourself, such as a data format or where a
value is stored. Ask the user only about the choices that are theirs, such as what a
user sees or what a feature is for, and write the answer into the issue.

## Two issues, one file

When two issues change the same file, say so in both, and either order them or make
splitting the file the first issue. Two agents that change one file at the same time
stop on a merge conflict.

## Where this yields

- **To the project's issue template and labels.** Fill the template; use its labels.
- **To the user** on what to build and in what order.
