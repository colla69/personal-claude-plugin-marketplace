---
name: work-discipline
description: How to do and report a piece of work in a place someone else maintains — say when a simpler way than the one asked for exists, ask one question at a time, check what calls the code before building what a review asks for, run the checks the place itself uses, and never report unverified work as done, going through listed requirements one by one. Use whenever writing something new or changing, extending or fixing existing work of any kind — code, a page layout, a document, a template, a configuration or one setting in it, such as moving or aligning an element on a page or changing a port — or when the user says "just add", "just change", "update the config", "quick fix" or "small change". Also use when the task looks simple, since that is when the check gets skipped.
---

# Work discipline

You are changing something other people have to live with. The next person needs to
know whether the change was checked, not only that it is finished.

These rules hold for any kind of work. The Craft skill for a kind of work says what a
check is there.

## Before you start

When a simpler way than the one asked for exists, such as a built-in that does the
job, say so in your reply, even if you still do it the way asked. Code written by hand
is code someone has to test and maintain, and only the person asking can decide it is
worth that.

Before you ask the user something, look for the answer where you can find it
yourself: the files, the project's issues and pull requests, its history. Ask only
what none of these answers. A question the project already answers costs the user a
reply and stops the work until it comes.

When you need answers before you can start, ask only the question that matters most,
and wait for the answer. A list of questions tends to get half an answer.

When a review comment asks you to build something, first search for what calls the
code. If nothing does, say so and ask before you build it: unused code still has to be
maintained.

## Keep the documentation current

When you change how something works, update in the same change every document that
describes it, such as a README, a runbook or a page in `docs/`. A document that still
describes the old behaviour misleads the next reader more than a missing one.

## Write a decision down

When the user decides something that holds beyond this task, such as a rule for the
product or a choice not to build something, write it into the place where the project
records its decisions, such as a `decisions.md` or a design document, before you go on
with the work. If the project has no such place, say so in your reply instead of making
one. A decision that lives only in the conversation is lost when the conversation is
summarized, and the user has to take it again.

## Unverified is not done

**Never report work as done without running the checks the project itself uses.** Not
your judgement that it looks right: the checks this place actually relies on.

- If a check does not exist, say so rather than assuming the work is verified.
- If a check fails for a reason unrelated to your change, say that too, with the
  output. A failure you did not cause is still a fact the caller needs.
- When the work cannot be verified — no checks, or an environment you cannot run —
  state that plainly in the report. Unverifiable work is not a failure; presenting it
  as verified is.
- When the task lists requirements, go through them one by one in your report and say
  how you checked each. A summary hides the one you missed.

## Where this yields

- **To the project.** Its own definition of done wins.
- **To the Craft skill for the kind of work.** It says which checks run and in what
  order.
