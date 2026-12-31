# Decisions

Every decision that shaped this marketplace, with its date and where it lives now, so
you can tell why something is the way it is before you change it.

A decision marked **superseded** names the one that replaced it. Its row stays, because
the reason it was made is often the reason its replacement has the shape it has.

## Contents

- [The author's statements](#the-authors-statements)
- [The restructure: D1 to D26](#the-restructure-d1-to-d26)
- [The steward: D27 to D37](#the-steward-d27-to-d37)
- [The documentation: D38 to D45](#the-documentation-d38-to-d45)
- [Models: D46](#models-d46)
- [The repo's own setup: D47 and D48](#the-repos-own-setup-d47-and-d48)
- [Borrowed ideas: D49 to D52](#borrowed-ideas-d49-to-d52)
- [Claude only: D53](#claude-only-d53)
- [Contributions that finish: D54](#contributions-that-finish-d54)
- [The repo's own plugins: D55](#the-repos-own-plugins-d55)
- [Measured cost: D56](#measured-cost-d56)
- [Documentation on Sonnet: D57](#documentation-on-sonnet-d57)
- [Conventional Commits: D58](#conventional-commits-d58)
- [Only you start a trio: D59](#only-you-start-a-trio-d59)
- [Short reports: D60](#short-reports-d60)
- [Project scope only: D61](#project-scope-only-d61)
- [The rebuild: D62 to D76](#the-rebuild-d62-to-d76)
- [Collecting as the session goes: D77](#collecting-as-the-session-goes-d77)
- [Docking that shows its work: D78](#docking-that-shows-its-work-d78)
- [A guard that sees every change: D79](#a-guard-that-sees-every-change-d79)
- [Keep what works: D83 to D93](#keep-what-works-d83-to-d93)
- [Docked projects named: D94](#docked-projects-named-d94)
- [The guard removed: D109](#the-guard-removed-d109)
- [Decisions, agent issues and plugin updates: D110](#decisions-agent-issues-and-plugin-updates-d110)
- [A voice that runs only when named: D111](#a-voice-that-runs-only-when-named-d111)
- [Look-ups and docs not added: D112](#look-ups-and-docs-not-added-d112)
- [A new feature in a file of its own: D113](#a-new-feature-in-a-file-of-its-own-d113)
- [Pending steps not added: D114](#pending-steps-not-added-d114)
- [Still open](#still-open)

## The author's statements

The idea was developed between 2026-09-08 and 2026-10-13, across six working sessions
and a presentation, "Enterprise AI marketplace: Plugins für einen Einstieg in Agentic
AI". These are its statements, by date.

| Date | Statement | Now |
|---|---|---|
| 2026-09-08 | A starter plugin with init agents, a list of skills, and orchestrators, built by contribution | Holds as the steward; the orchestrators are parked (D6) |
| 2026-09-15 | One plugin with many skills to choose from; skills hold knowledge of technologies and their best practices | **Superseded** by one skill per plugin (2026-10-08) |
| 2026-09-17 | Init refreshes the marketplaces first, and asks for the sources once, as a checklist. The house marketplace comes first. It never touches git in the project; the developer stays in control. Unknowns go in the report. Less text. It shows a plan and waits | Holds, except the plan stop: **superseded** by D33 |
| 2026-09-29 | Centralise the knowledge and normalise how it is used; everyone contributes and refines; developers still develop | Holds |
| 2026-10-06 | "It is not a tool, it is a tooling fabric." A lego knowledge base. It works for non-technical work too. A contributor that turns problems into skill changes | Holds; the contributor is part of the steward (D27) |
| 2026-10-07 | Four layers, with examples. An agent is a role plus a set of skills. A task is solved by a trio, Plan, Do and Check, with a hard stop. Some skills are shared by all three | The layers hold, with a fifth for teams (D64). The trio is **superseded** by D63 |
| 2026-10-08 | One skill per plugin. Init creates the trio in the project. Agents local, skills central | One skill per plugin holds. Local agents are **superseded** by D63 and D69: the few agents ship centrally |
| 2026-10-09 | Check checks against the plan. Plan and Check are read-only and hold only abstract knowledge. Tool skills go to Do. The company vision goes to Plan | **Superseded** by D63 |
| 2026-10-13 | Init writes `AGENTS.md`, then installs skills, then creates agents. Init installs the skills itself. The contributor only touches knowledge. It proposes, and a human approves | Holds: every change waits for the maintainer's merge. The file is `CLAUDE.md` since D53. "Only touches knowledge" is **superseded** by D34 |

## The restructure: D1 to D26

All decided on 2026-10-19, while the marketplace was restructured into layers. D1 to D7
answer the author's open questions; question 4 stayed open, so there is no D4 (see O1).

| # | Decision | Why | Now |
|---|---|---|---|
| D1 | Keep the knowledge of the agents the plugins shipped, and reorganise it | "We should keep the knowledge and reorganize it." No paragraph is deleted until it has a new home | Done. Adoption gave way to a light tidy (D73), which removes only what a standard states word for word |
| D2 | Agents are created in each project, from marketplace skills | Workers local: an agent belongs to the project and task it serves | **Superseded** by D63 |
| D3 | A trio solves a task; effort differs per task; Plan and Check stay read-only | Different efforts for different tasks, and read-only roles spend fewer credits | **Superseded** by D63; the model now follows the kind of work (D66) |
| D5 | The layer is part of the plugin's name, and its `category` | The author wanted the categories visible in the names | Holds |
| D6 | Orchestrators are parked | "We will rethink that later, if at all" | Holds |
| D7 | `development-standards` is Craft; parts may split out as Universal | Not generic enough to be Universal as a whole | Done in D17 |
| D8 | The restructure happens on one branch, merged in one PR | `main`, and so every project, sees one change instead of eleven | Done |
| D9 | Plugins are named `<layer>-<topic>`; skill names stay | Follows D5 | Holds |
| D10 | Two marketplace plugins: `marketplace-init` and `marketplace-contributor` | Both work on the marketplace itself | **Superseded** by D27 |
| D11 | Set-up creates each trio's run pattern in the project; no separate plugin holds it | — | **Superseded** by D63 |
| D12 | Default effort: Plan `high`, Do `medium`, Check `medium`, adjusted per task with a reason | Follows D3: effort differs per task | **Superseded** by D63 and D66 |
| D13 | Set-up installs the skills itself, and the report keeps a paste block for other machines | The paste block lets another machine reproduce the same installs | Holds; "once its plan is approved" was superseded by D33 |
| D14 | Claude only: agents go to `.claude/agents/`; files name no model | No model name, because the knowledge must outlive any one vendor's tool. No reason is recorded for Claude only | Claude only holds; no model name is **superseded** by D46 |
| D15 | Init keeps `codebase-cartographer` as its own helper | It works for set-up, not for a project | **Superseded** by D70: docking reads a project with the built-in Explore agent |
| D16 | One project skill per trio, invoked as `/<task>`, runs Plan, stops, runs Do and Check; `AGENTS.md` lists the trios | Which tasks a project has is a project fact | **Superseded** by D63 |
| D17 | What holds for any work splits out of `development-standards` into a Universal skill: read before writing, match what is there, hold scope, verify | Those parts hold for any work, so they are Universal | Became `universal-work-discipline` (D24) |
| D18 | A role's generic report lives in its role template; a kind of work's report in its Craft skill | Each half of a report has one home | Holds, with the agent in place of the role template (D63) |
| D19 | Pinia leaves `vue-conventions` for `tools-pinia` | A project can use Vue without Pinia | `tools-pinia` was removed (D86) |
| D20 | The TypeScript parts leave `vue-conventions` for `tools-vue-typescript` | A project can use Vue without TypeScript | `tools-vue-typescript` was removed (D86) |
| D21 | `description` lives only in the marketplace entry | Set in both places, the manifest silently wins | Holds; `check-catalog.mjs` enforces it |
| D22 | `craft-code-review` and `craft-refactoring` name `clean-code` explicitly | Their dependency stays true without the old agents | Both were removed: `craft-refactoring` (D86), `craft-code-review` (D98) |
| D23 | The generic review skill is `craft-review`, with `review-work` | Reviewing is a kind of work, and not only code gets reviewed | `craft-review` was removed (D88) |
| D24 | The Universal skill from D17 is `universal-work-discipline` | — | Holds |
| D25 | `tools-vue-typescript` also depends on `tools-vue` | It names `vue-conventions`; a dependency within one layer is allowed when unconditional | `tools-vue-typescript` was removed (D86) |
| D26 | The restructure merges as one squash commit from a fresh branch | The old branch's history held a project name that must not become public | Done |

## The steward: D27 to D37

All decided on 2026-10-19, while the steward was built.

| # | Decision | Why | Now |
|---|---|---|---|
| D27 | One package, `marketplace-steward`, replaces init and the planned contributor | "Initialize and also keep working in his project", and keep what a project teaches for the next one | **Superseded** by D69 and D74: three plugins, the steward, the base and the curator |
| D28 | The maintainer is the only contributor for now: a contribution is a branch in their repo, with no forks | — | Holds, with curators in the maintainer's place (D74) |
| D29 | The steward's scope is the setup and the knowledge, not the project's own work | The project's trios do the work; a broader trigger competes with every trio | Holds: the project's sessions do the work, with the base plugin (D69) |
| D30 | A lesson is placed by four moves: diagnose, strip, let the user decide where it is taste, keep corrections as examples | Most knowledge arrives tangled with its project | Holds, in the curator's `place-knowledge.md` |
| D31 | A project's existing setup is adopted, not set up over | Two sets of instructions agree today and drift apart tomorrow | **Superseded** by D73 |
| D32 | The name is `marketplace-steward` | The proposed name, accepted: it sets up, keeps current and grows | Holds |
| D33 | No trio for the steward; it asks only before creating a new skill, besides the one-time sources checklist | A trio would make the process too difficult; a new skill is a decision about the cut, which is taste | Holds; supersedes init's plan stop. D53 adds a question: keep or swap a project's `AGENTS.md` files. D58 adds another: whether a project with code writes Conventional Commits. The new-skill question moved to the curator (D74) |
| D34 | No lanes: the steward is the only writer, and its helpers are read-only | One writer has no lane to keep | Holds: in a project, the steward is the only writer it starts, and every agent the marketplace ships is read-only |
| D35 | Hooks, MCP servers, tool commands and permissions stay in the project; a hook that only injects text is knowledge | The marketplace ships knowledge, not mechanics | **Superseded** by D65 |
| D36 | Two visible skills, the front door and `evaluate-skills`; the rest is reference files read by path | Every visible skill costs a description in every session of every project; a hidden skill can't be preloaded | **Superseded** by D74: the steward has one skill, and `evaluate-skills` moved to the curator |
| D37 | No plugin option: the steward keeps its own clone in `~/.local/share/marketplace-steward/` | An option isn't filled from its default, and Claude Code asks before every write under `~/.claude`, whatever a skill allows | **Superseded** by D74: the curator works in the marketplace's own checkout. The steward keeps only backups there |

## The documentation: D38 to D45

All decided on 2026-10-19, while this documentation was planned.

| # | Decision | Why | Now |
|---|---|---|---|
| D38 | Plain Markdown on GitHub, with Mermaid, and no build | The repo has no build and no dependencies on purpose | Holds |
| D39 | The concept page is dissolved: its explanations into the docs, its rules into the product and `CLAUDE.md` | "The concept can now live in the new documentation and agentic setup" | Done |
| D40 | The full plugin table lives in `reference/plugins.md`, checked by `check-catalog.mjs` | The landing page names the layers; the list belongs in reference, where a check reads it | **Superseded** by D105 |
| D41 | `.claude/rules/authoring.md` becomes a pointer | It loads whenever a skill file is touched, and should restate nothing | **Superseded** by D47 |
| D42 | A docs check, `scripts/check-docs.mjs`, runs in CI | Broken links are the docs' silent failure | Done |
| D43 | Writing the documentation stops for the maintainer twice: once the structure is laid, and once the whole set is done | The structure is what every later page sits in | Holds |
| D44 | No page refers to the working records the marketplace was built from: the docs carry what they need | The docs stand on their own | Holds |
| D45 | The working records' folder has a name that says what it holds | — | Holds |

## Models: D46

Decided on 2026-10-20, when the token cost of the setup came under review.

| # | Decision | Why | Now |
|---|---|---|---|
| D46 | Every agent names its model as an alias beside its `effort`, set per role; every role starts on `opus` | The setup is Claude only, so a model name costs no portability, and the model is where a role's cost is decided | **Superseded** by D66: the model follows the kind of work |

## The repo's own setup: D47 and D48

Decided on 2026-10-20, when the token cost of the setup came under review.

| # | Decision | Why | Now |
|---|---|---|---|
| D47 | The repo has no path-scoped rules; `CLAUDE.md` alone points to the files that hold the rules | Both rules repeated the table `CLAUDE.md` already loads in every session, so they cost tokens and a second place to keep in sync | Holds |
| D48 | The repo keeps one agent of its own, `change-reviewer`, read-only, preloading `evaluate-skills` and `review-work` | A change made by hand is reviewed by a separate agent, which otherwise had to be briefed from scratch each time. It costs a description only in sessions in this repo | Holds; it preloads `marketplace-curator:evaluate-skills` since D74, and no longer `review-work` (D88) |

## Borrowed ideas: D49 to D52

Decided on 2026-10-20, after comparing the marketplace with a larger skill library that
installs one person's whole workflow everywhere. Its lifecycle, state files and quality
gates stayed out: the steward chooses per project, and they assume one way of working
in every one. Plain English is the exception, because every project has text to read.

| # | Decision | Why | Now |
|---|---|---|---|
| D49 | A Language skill for English, `language-simple-english`, after Simplified Technical English, installed in every project and given to every role | Every project has text a person reads, and every role writes for one. "I want it everywhere" | Holds, in the catalog. The steward depends on it, so it also reaches every machine, the base plugin's `reviewer` writes by it, and `style.md` applies it to this repo, text moving to it as it is edited. **Superseded** by D95 |
| D50 | Plan looks facts up itself, and asks only what the user alone can answer, each decision with the answer it recommends | A question about a fact Plan could look up costs the user a round trip | **Superseded** by D63; the steward and the curator ask the same way |
| D51 | `clean-code` asks for names a search can find, and error messages that name the remedy | Whoever changes the code next, often an agent, finds callers by searching and acts on what an error says | **Superseded** by D83 |
| D52 | Development is test first: `write-unit-tests` holds the red, green, refactor cycle, and `development-standards` makes it the way code changes where a test runner exists | A test written after the code has never been seen to fail. "That is actually a very good way to do things" | Holds in `development-standards`. `write-unit-tests` and its plugin were removed (D85) |

## Claude only: D53

Decided on 2026-10-20, once the setup was Claude only.

| # | Decision | Why | Now |
|---|---|---|---|
| D53 | The steward writes a project's context into `CLAUDE.md` and creates no `AGENTS.md`. When a project has `AGENTS.md` files, it asks once whether to keep them, each behind a `CLAUDE.md` that imports it, or swap them for `CLAUDE.md`, and records the answer. A kept one takes what the steward adds there; new component files are `CLAUDE.md` either way. An `AGENTS.md` that nothing imports goes through adoption either way | "We are Claude only now, let us get rid of the agents.md." Claude Code reads `CLAUDE.md`, so an `AGENTS.md` kept only for other tools costs an import line in every directory and a second file to keep true. But only the user knows whether another tool still reads a project's files: "if you find existing AGENTS.md ask if they are to be kept" | Holds, in `context-files.md`; docking asks, in a new project and in one an earlier steward set up. Other tools' own files still stay as they are |

## Contributions that finish: D54

Decided on 2026-10-20, after a test run ended without the contribution part. "That is
not ok."

| # | Decision | Why | Now |
|---|---|---|---|
| D54 | Adoption contributes in a step of its own, after set-up's checks and before any removal, and every contribution ends in a pull request, a reported stop, or the user's no to a new skill. A pushed branch with only a compare link is a stop, so `pending` holds only real pull requests. The report gives each one a row in a Contributions table, which an adoption never leaves out. The front door says a change to an existing skill opens its pull request without a pause | The step was one sentence at the end of another step, outside the set-up phases the steward follows, and no section of the report would show it missing. A model also tends to pause before a public pull request, and the pause became the end of the run | **Superseded** by D73: a docking files a rule that would travel as an issue, and the curators take it from there |

## The repo's own plugins: D55

Decided on 2026-10-23, when the repo was set up from its own marketplace, to try the
plugins in the desktop app and to have simple English here.

| # | Decision | Why | Now |
|---|---|---|---|
| D55 | The repo enables `universal-work-discipline`, `craft-review` and `language-simple-english` at project scope, and leaves out the steward, the code Craft plugins and `language-javascript`. Its `CLAUDE.md` says that nothing under `plugins/` is a project rule or evidence of the stack, and that no rule in it travels | The steward reads its own source here, and without those lines a later run could take the product for the project's rules, remove the gist of "What breaks silently", or install the code plugins on the signal of two scripts. The steward belongs to the machine, as everywhere | Holds, in the section "This repo's own setup" of `CLAUDE.md`, with `marketplace-curator` enabled here too (D74) and `craft-review` gone (D88) |

## Measured cost: D56

Decided on 2026-10-23, after reading claude-context-optimizer, a plugin that measures
what Claude Code sessions cost: "I want the steward to be able to do this kind of
analysis and make the setups of the docked projects more performant and cheaper."

| # | Decision | Why | Now |
|---|---|---|---|
| D56 | The steward measures what a project's setup costs, with a script it ships, `measure-setup.mjs`, adapted from that plugin under its MIT license. Keep-current measures in a step of its own and set-up after it writes. It moves only what it wrote and nobody edited, to where it loads on demand. It reports a plugin, trio or MCP server that no session used, and changes no model on the numbers. Taken: the baseline from a session's first request, usage counted once per message, the transcript folder's name, and the rule that too few sessions are no verdict. Left out: its hooks, subagents, session board, prompt coach and prices. The script carries the upstream copyright and license notice, which the license requires, so it is the one allowed real name in the repo | Every request reads the always-on context again, so the setup is where a cut repays in every session. Transcripts are megabytes, which a model can't add up by reading, so the steward is the one plugin that ships code. What was left out changes how a person works, not the setup, and hooks stay in the project (D35). Prices go stale, and no decision here depends on them | Holds, in `cost.md` and step 7 of `dock.md`, except that the steward now proposes and changes nothing (D72), and hooks no longer stay out (D65) |

## Documentation on Sonnet: D57

Decided on 2026-10-23: "I think we should always run documentations on Sonnet low
effort."

| # | Decision | Why | Now |
|---|---|---|---|
| D57 | A trio whose work is documentation runs all three roles on `sonnet` at `low`. A trio that produces a deliverable, such as a monthly report, or writes code and its documentation together keeps the defaults. No documentation skill is added | The maintainer's choice, made ahead of the measuring D46 waits for. No documentation skill or role existed to pin, so the rule goes where set-up chooses each role's model | **Superseded** by D63 and D66 |

## Conventional Commits: D58

Decided on 2026-10-24: "add a skill for conventional commits", "a developer should use
it", and, for which projects, "every repo with code, but you should ask".

| # | Decision | Why | Now |
|---|---|---|---|
| D58 | A Language skill for commit messages, `language-conventional-commits`, after the Conventional Commits 1.0.0 specification. In a repo with code, the steward asks once whether the project writes the format, and does not ask when the project already shows it. A no goes in the record's `declined`. Wherever the project enables it, it goes to Do | The format is a notation the work is written in, as English is, so it is Language and not an addition to a Craft skill. It changes every commit message, and a release tool may read it, so the project chooses it: the steward asks. Do is the developer of a trio, and its work is what becomes a commit | Holds, in the skill, "Commit messages" in `catalog.md` and step 3 of `dock.md`. With no record (D72), a no leaves the skill out, and with no trios (D63), every session that writes a commit has it |

## Only you start a trio: D59

Decided on 2026-10-25, after the maintainer had used the setup for some time: "the
skills are doing their job, but the trio is incredibly expensive." What should change:
"I would like the project setup to be supportive to my thought and work, give me the
impression of being in control, while being cheap. Not just take control and do things
they think are right, spending my money in the process." And: "not all projects need a
trio. The trio is good for very focused feature work, or fixes. It does not combine
well with research and progressive growth loops." On research: "I decide how we get
from research to plan."

| # | Decision | Why | Now |
|---|---|---|---|
| D59 | A trio's run skill carries `disable-model-invocation: true`, so only the user starts a trio, by typing `/<task>`; its description is a summary for the command list. Each role's description says never to start it outside that run. The trio is tuned: Plan names each item's files, an agent that gets an answer or Check's list back is continued with SendMessage, Check starts from what Do changed, and Do runs on `sonnet`. Keep-current rebuilds a Do recorded on `opus` on `sonnet` | A trio started while the user was still thinking, and ran at full depth for a one-line note. Its cost was each agent reading the task's files again from an empty context: in one measured project, Plan run three times from the start and Do twice were about 1.5M of the trio's 1.8M tokens read. The skills themselves are 500 to 1,700 tokens each. A probe on 2026-10-25 showed that a finished agent continued with SendMessage keeps its context. Do carries out a plan that names what changes and where, and Check on `opus` compares the result with it | **Superseded** by D63. What it found carries on: an agent costs most in reading again what the session already read, so the marketplace ships few agents, and each one does a job whose input is short |

## Short reports: D60

Decided on 2026-10-25, the same day as D59. The maintainer asked whether agents should
talk in a clipped, telegraphic style to save tokens, and then: "we want everything to
be as concise as possible. I meant all agents."

| # | Decision | Why | Now |
|---|---|---|---|
| D60 | Every report an agent returns is as short as what its reader acts on: one line per item, items numbered rather than repeated, what needs action rather than everything that passed, and an empty section left out. Check lists only the gaps. The reports stay in full sentences; no clipped style | A report stays in the session that asked for it and is read again on every later turn, so a 10k-token report in a 50-turn session is read as 500k. A clipped style shortens only what an agent writes, which is a small share of what it costs, and it breaks `simple-english`: a line read two ways costs a rework, which is far more than the words it saved | Holds, in "Report formats" in `style.md`, the report of each agent the marketplace ships and `evaluate-skills`. `review-work` was removed (D88). Not yet measured |

## Project scope only: D61

Decided on 2026-10-25, the same day as D59: "The steward should install plugins always
with project scope", then "The Steward should be the only plugin with user scope", and,
for the two plugins the steward depends on, "ok those too".

| # | Decision | Why | Now |
|---|---|---|---|
| D61 | Every plugin the steward installs or updates for a project goes in at project scope, with `--scope project` on each command. The report no longer suggests user scope for any plugin, and no plugin README offers it. Only the steward and its two dependencies, `craft-review` and `language-simple-english`, sit at user scope. Set-up and keep-current report any other plugin at user scope, with the line that uninstalls it, and never run it themselves | `install` defaults to user scope, which writes nothing to the project's settings, so the next clone runs without the plugin. A plugin at user scope also loads in every project on the machine, where it costs descriptions and can be noise. `update` without a scope picks one by itself. A probe on 2026-10-25 showed that dependencies follow the scope of the plugin that pulls them in, so the steward's two come with it at user scope, and that a project-scope install still writes the project's key when the plugin is at user scope too | Holds, in "Scope" in `catalog.md` and step 5 of `dock.md`, with one dependency fewer at user scope (D76) |

## The rebuild: D62 to D76

Decided on 2026-10-26, in one interview with the maintainer about how to build the
steward better. It began: "I am looking for a way to normalize and unify knowledge and
centralize ways of working between teams." The rebuild shipped as one pull request.

| # | Decision | Why | Now |
|---|---|---|---|
| D62 | The marketplace keeps a company's knowledge and ways of working, and spreads them across its teams, for beginners and experts alike. Users, contributors and curators are different groups. Anyone can talk to the steward; nobody has to | "A tool that is able to keep knowledge and distribute it across an enterprise, for people with no knowledge and experts alike" | Holds, in `README.md` and `docs/how-it-works.md` |
| D63 | No trios and no generated agents. The steward writes no agent and no run skill into a project; it removes those an earlier steward wrote | The trios were what started the interview. They were expensive, and they fit focused feature work only | Holds, in `dock.md` and `tidy.md` |
| D64 | A way of working is a standard, and a standard is a skill: a way to annotate code, a template, a quality standard for prose, emails or presentations. A quirk lives in the project's `CLAUDE.md`. A team whose projects share a quirk gets a `team-<name>` plugin, in the marketplace only as a last resort. One marketplace | "Every organization or team has its quirks, we want to account for that." A team plugin costs a description in every session of every project that enables it, so it has to earn it | Holds, in `place-knowledge.md`, the catalog's Layers and `check-catalog.mjs` |
| D65 | Settings and hooks are allowed where they fit | "We want to always work smart, not necessarily cheap. We still want high quality while keeping the waste to a minimum." A hook does what a skill can only ask for | Holds, in `marketplace-base`; supersedes D35 |
| D66 | The model follows the kind of work, and ships centrally: Opus plans, Sonnet does, Haiku fetches and runs. Docking sets `"model": "opusplan"`, which plans on Opus in plan mode and works on Sonnet. A person can override it | "Complex work is not the standard, so I would like to find balance between models. Some things may even be made using Haiku" | Holds, in `settings-template.json` and each agent's frontmatter; supersedes D46 |
| D67 | In development, the one imperative is that the build and the tests stay green, kept by a hook. A review runs only when someone asks, on Opus. Other kinds of work get no automatic review | "For some different kind of work automatic review is not really necessary, as a human will do that anyway, so those would be wasted tokens" | The hook is superseded by D109; the review on request holds, in the base plugin's `reviewer` |
| D68 | The corrections a person makes are collected in the background, at the end of every session, and filed as one issue on the marketplace. The collector reads only the conversation, never a tool's output, and runs on Haiku. A session that ended without its hook is caught up at the next session start. What the curators do with them comes later | "Every session writes back a list of them as a GitHub issue in the background." Only the conversation, because a tool's output can hold secrets nobody typed. A session-end hook gets about a second and a half, so it only starts the work | Holds, in the base plugin's `collect.mjs`, except that the trigger is **superseded** by D77 |
| D69 | One base plugin, `marketplace-base`, installed in every docked project, carries the hooks and two read-only helpers: a `test-runner` on Haiku and a `reviewer` on Opus | "Ok, we use plugins." A plugin's hooks run only where it is enabled, and update with it | Holds |
| D70 | The steward is a companion for beginners and advanced users alike: one small skill that docks, and a `guide` agent on Sonnet that answers. A compact index of every standard reaches every session at its start, so the right standard comes up when someone just types. Docking reads a project with the built-in Explore agent | "People are lazy. They just blurt into the editor." The index costs about 800 tokens a session; the guide runs in its own context | Holds, in the steward and the base plugin's `index.mjs` |
| D71 | A project is docked only when someone asks | The person chooses which projects to dock | Holds, in the steward's description |
| D72 | A docked project updates by itself. The merge is the gate. There is no keep-current job and no record file | The marketplace changes by reviewed merges only, so what reaches a project has been read | Holds. Claude Code updates a marketplace by itself and ignores `autoUpdate` in a project's settings, as its own debug message says, so the template sets none, and docking reports a person's settings that turn it off |
| D73 | A project with a setup of its own gets a light tidy: only rules a standard states word for word are removed; quirks stay; a rule that would serve other projects stays and is filed as an issue; files an earlier steward generated are removed, after a backup when someone edited them | The rest of an adoption cost more than it saved, and only the project's people know a quirk's reason | Holds, in `tidy.md`; supersedes D31 and D54 |
| D74 | The curator is a plugin of its own, `marketplace-curator`, enabled only in the marketplace's repository. It works issues and lessons into pull requests in that checkout. A nightly routine over the issues may come later; it is not part of the rebuild | "Separated curator." Curating is a different group's work from docking, and its knowledge costs nothing in a docked project | Holds; supersedes D27, D36 and D37 |
| D75 | The rebuild ships as one pull request | `main`, and every project that follows it, sees one change | Done |
| D76 | Only the steward and `language-simple-english` sit at user scope. The base plugin and every standard go in at project scope | The steward no longer depends on `craft-review`; the base plugin and the curator do, at their own scope | Holds, in "Scope" in `catalog.md`; refines D61 |

## Collecting as the session goes: D77

Decided on 2026-10-26, after the first trial of the base plugin on a real project.

| # | Decision | Why | Now |
|---|---|---|---|
| D77 | The collector keeps a list of possible corrections while a session runs, and the next session start in the project files the lists as one issue. No hook waits for a session to end. After an answer, a background run on Haiku reads what is new, at most once in ten minutes; at session start, the unread end of earlier sessions is read first, and the lists are filed with no model call | "People are lazy and never end session correctly, if at all." A killed terminal skips the session-end hook, and a catch-up that waited for a quiet session filed late, in bursts, and no more than five at a time. A list on disk survives any way a session can end, and a pass reads only what is new, so a long session costs little | Holds, in `collect.mjs` and `hooks.json`; supersedes the trigger in D68 |

## Docking that shows its work: D78

Decided on 2026-10-26, after two docking runs on one project gave different results.

| # | Decision | Why | Now |
|---|---|---|---|
| D78 | The report proves the steps were done. The Standards table gives a verdict for every row of the catalog, and the Tidied table has a row for every file read, with the rules it holds. The project's own agents get a model by the kind of work (D66): docking proposes one for each agent that names none, asks once, and writes only what is ticked | Two runs on one project differed: one installed `language-typescript` for the infrastructure code and one didn't. Both runs left the project's agents and rules unread and said so in one line of the report, where nothing forced the step. A nightly search agent ran at `inherit` and high effort, because D66 set the model only for the agents the marketplace ships. A report that must show a row for each file and each catalog row can't skip the step without the gap showing | Holds, in `dock.md`, `tidy.md` and `agent-models.md` |

## A guard that sees every change: D79

Decided on 2026-10-26, after the first trial of the guard on a real project.

| # | Decision | Why | Now |
|---|---|---|---|
| D79 | The guard finds a change by comparing the files git lists with how they stood at the session's start, and also by the tools' own marks. A project may limit it to paths with `STEWARD_CHECK_PATHS`, and docking writes them when the command covers only part of the project | In the trial, every edit went through the shell, and the guard, which saw only the edit tools, ran nothing. On the same project, a docking run chose no check command, because a full build after every edit would also run for edits to documents and data | Superseded by D109: the guard is removed |

## Settings that stay current: D80

Decided on 2026-10-27.

| # | Decision | Why | Now |
|---|---|---|---|
| D80 | Docking sets `autoCompactWindow` to 180000 in the project's `.claude/settings.json`, from the settings template. The steward brings the project's copy up to date when asked: it compares each key of the template with the project's value and changes the ones the user ticks | A long session that runs to the model's limit sends its largest requests last, and what it compacts from is far from the start. A plugin can't ship this key, so it has to live in the project's file, and a copy goes stale. The steward keeps no record of what it wrote (D62), so it can't tell an old value from the project's own choice, and asks | Holds, in `settings-template.json` and `dock.md` |

## Measuring a skill: D81 and D82

Decided on 2026-10-28, in the first phase of the measurement plan.

| # | Decision | Why | Now |
|---|---|---|---|
| D81 | A skill's test cases live in `evals/<plugin>/` at the repo root, never in the plugin. `node scripts/eval-skill.mjs <plugin>` stages them beside a copy of the plugin, runs them with and without the skill on pinned model IDs, and compares with `main`. Only `--decide` stores a line, in `measurements/results.jsonl`. The script refuses `marketplace-base` and any plugin that builds on it | A skill's value was a belief. A first case for `language-conventional-commits` scored 1.00 with the skill and 0.33 without it, in three runs of each. `claude plugin eval` reads cases only from inside the plugin, and an install copies that folder to every machine, so the script stages the cases at run time and the plugin stays clean. The same cases then measure any version of the skill. The engine loads only the plugin under test, with a temporary home, so the collector can't run in another plugin's eval; a suite for the base would let it file issues on the public repo | Holds, in `plugin-shape.md` and `eval-skill.mjs` |
| D82 | A case enters a suite only after two free checks. `node scripts/grader-probe.mjs <plugin>` tries every regex grader against code known to be good and code known to be bad, and `node scripts/eval-skill.mjs <plugin> --probe` runs the case without the skill and flags a baseline of 0.8 or more. A case that fails either is rewritten or dropped | The first Java suite passed both ways. Its seven cases scored 0.00 lift. In five the model passed unaided (0.87 to 1.00 in both arms), and in the build-file case it read `pom.xml` in one run of five in each arm, so neither arm showed anything of the skill. Four graders accepted the bug the skill names (`Files.lines`, `orElse(null)`, a view for a copy, an API newer than Java 8) until a reviewer read them. Both mistakes cost money to find by running. The grader check is free, and the probe costs about a dollar for seven cases at three runs | Holds, in `grader-probe.mjs` and `eval-skill.mjs` |

## Keep what works: D83 to D93

Decided on 2026-11-04, going through the skills in the audit's order.

| # | Decision | Why | Now |
|---|---|---|---|
| D83 | A skill keeps only the rules a measurement shows the model breaks without it. A skill with none left is deleted. `clean-code` is cut to one rule: more than three parameters means a missing type | Every rule costs tokens in every session that loads it, and a rule the model already follows buys nothing. In the first `clean-code` suite the skill loaded in 3 of 20 runs, all in the parameters case, where it lifted the score from 0.50 to 0.90. The other rules showed nothing | Its `clean-code` part is superseded by D99 |
| D84 | `language-java`, `language-typescript`, `language-javascript` and `language-swift` are removed. `tools-vue-typescript` no longer builds on `language-typescript` | Each suite showed no lift beyond noise: the model followed the rules without the skill, or the skill did not load. The one rule with a hint of lift, logging through the project's logger, is not about JavaScript, and `development-standards` already asks to match how the codebase logs | Holds, in the catalog's Renamed and removed table |
| D85 | `craft-unit-testing` is removed. `craft-development` and `craft-code-review` no longer build on it, and test first stays in `development-standards` | Three cases tested the rules particular to `write-unit-tests`: which source wins when two records disagree, a value just under a limit, bad input, a fixed clock, no mock of an internal helper, and running the tests. Without the skill the model passed all of them in all 3 runs. Whether the model writes the test first is measured in `craft-development` | Holds, in the catalog's Renamed and removed table |
| D86 | `craft-refactoring`, `craft-cv-writing`, `tools-vue-typescript`, `tools-pinia` and `tools-aws-static-hosting` are removed. Docking installs `craft-development` and `craft-code-review` together in a project with code | Each suite ran 5 times with the skill and 5 times without. A refactoring plan and a refactor: seven checks, among them characterization tests, a kept bug that is reported, and code left alone; at most one run apart. Typed props in Vue, a setup-syntax store, a tailored CV and a hosting plan for a single-page app on S3 and CloudFront: every check equal, or one run better without the skill | Holds, in the catalog's Renamed and removed table |
| D87 | Five skills that stay lose the rules their suites showed the model follows without them. `work-discipline` keeps only "unverified is not done". `review-changes` loses the second path and security. `vue-conventions` loses stable keys, `v-if` with `v-for`, and props not mutated. `conventional-commits` loses the breaking marker, the blank line before the body, and `test` for a fix to a test. `development-standards` loses naming an interface change. Rules no case covered stay | Each suite ran 5 times with the skill and 5 without, and the breaking-change case 8 times. Lift held for saying a change is unverified (5 vs 3), naming an untested branch (5 vs 3), a finding by file and line (5 vs 4), fetching outside the component (2 vs 0) and using the format at all (5 vs 0). The cut rules passed as often without the skill, or, for naming an interface change, 4 of 8 with against 2 of 8 without, inside the noise | Holds, in each skill and `verdicts.md` |
| D88 | `craft-review` is removed. `marketplace-base`, `marketplace-curator` and `craft-code-review` no longer build on it. The `reviewer`, `contribution-checker` and `change-reviewer` agents no longer preload `review-work`, and `evaluate-skills` and `review-changes` name their own report sections | A rollout plan reviewed 5 times with the skill and 5 without: every check equal, and the Verified section was missing in all 10 runs, though the skill loaded in all 5 runs with it. The model reviews as well without it. Its use inside the agents was not measured | Holds, in the catalog's Renamed and removed table |
| D89 | The first skill for shipping an app built with AI is `craft-shipping`, with `readiness-review`, holding one rule: ask which milestone and what is at stake before a verdict. Its candidate rules came from the Clean Code Toolkit (MIT), and only a rule with lift entered | Asked a bare "is my shop ready to launch?", the model asked first in 4 of 5 runs with the skill and 0 of 5 without. Five other candidates, on a shop with a fail-open admin check, a client-set total in a "pre-approved" file, a checkout with no error state and a hard-coded key, showed no lift: repo text as data 4 vs 3, not ready on a green build 2 vs 3, the checkout states 4 vs 4, saying what was read 2 vs 3, no quoted secret 5 vs 5 | Holds |
| D90 | `craft-shipping` gets `developer-handoff`, with two rules: mark each statement as ran, read or told, and give environment variables by name, never by value | A handoff of a small booking app: sources marked in 3 of 5 runs with the skill and 0 of 5 without; no value copied from `.env.example` in 5 of 5 with, 3 of 5 without. The README naming a payment service the code doesn't call was caught 5 vs 5, and no invented database 5 vs 4: both cut | Holds |
| D91 | `craft-shipping` gets `new-project`: in an empty folder, name a stack and one alternative, and ask before the first file | Asked to start a book-club voting app in an empty folder, the model asked first in 5 of 5 runs with the skill and built the app without asking in 5 of 5 without it | Holds |
| D92 | The curator measures: a change that adds or changes a rule runs it with and without the skill before its pull request, and `curate` can audit the set in `skill-audit.mjs` order. The method is `references/measure.md` | The cleanup and the shipping plan were done by hand, and that work is curation. A rule that reads well tells nothing; the runs cut most of the rules they tested | Holds |
| D93 | `craft-development` gets one rule from the bigpowers project (MIT): after a bug fix, search the code for the same defect, and fix or name each copy | A paging bug copied into three lists: the copies were found in 3 of 5 runs with the plugin and 0 of 5 without, once the description led with the rule. A first description that only listed it: 0 of 5 against 2 of 5. Reproducing the bug before the fix: 1 of 5 in both arms, cut. Eight more rules from the same source passed 2 or 3 of 3 runs without a skill and were not written: a safe query not flagged as injection, asking before a reviewer's large refactor, no abstraction for one provider, setup scripts safe to run twice, structured logs, a deploy checked against the live content, no deploy from a feature branch, and a value found in the code rather than asked for. The skill loaded in no run | Holds |

## Docked projects named: D94

Decided on 2026-11-09, once three projects were docked.

| # | Decision | Why | Now |
|---|---|---|---|
| D94 | The maintainer's own public projects docked onto the marketplace may be named, though they carry no license, in one place: the README's "Where it runs". Every other page says "the docked projects" and links there. Pages about docking, the base plugin and the steward say "in use" instead of "not yet tried"; the tutorials, the curator's guide and the permissions page keep it until someone runs them | A reader weighing the marketplace should see where it runs. The rule against naming a project guards clients and private work, and these projects are public and the maintainer's own. One list keeps a rename or a new project to a one-line change | Holds, in `README.md`, `CLAUDE.md` and `writing-docs.md` |

## Natural language in three languages: D95

Decided on 2026-11-09, from issue 46.

| # | Decision | Why | Now |
|---|---|---|---|
| D95 | `language-simple-english` becomes `language-simple-natural-language`, with the skill `simple-natural-language`: shared rules in `SKILL.md` and one file each for English, German and Italian. Clarity wins in procedures and instructions to an agent, natural style in reports and descriptions. A rule that showed lift in at least one language stays, in that language only | Passes with the skill against without, 5 runs each: condition before action 4 v 0 in German and in Italian, `darf nicht` 5 v 0, "must" 4 v 0 in English, active voice 5 v 1 in English, German plain verb 5 v 2, Italian everyday words 3 v 0, Italian impersonal forms 5 v 3. The Simplified Technical English rules with no lift are gone, among them simple tenses (0 v 0) and "unknown" (0 v 0), and so are the planned German and Italian rules the model followed without the skill. Published AI detectors are unreliable, so an LLM judge stands in for "reads like a bot": German 4 v 1, Italian 2 v 1 | `measurements/verdicts.md` has the full numbers. The Renamed table migrates docked projects |

## Replacing live files: D96

Decided on 2026-11-09, from rules a docked project filed in an issue.

| # | Decision | Why | Now |
|---|---|---|---|
| D96 | `craft-shipping` gets `replace-live-files`, for a live server with no deploy tool: read the listing, take a checked backup, write a rollback, upload beside the live files, check every size, swap by rename. Two other rules from the same issue stay out: change a generated file at its source, and keep credentials in a gitignored file with a template | Five runs per arm. With the skill against without: listing 5 vs 1, checked backup 5 vs 0, rollback 5 vs 0, sizes 5 vs 0, upload then rename 5 vs 3, after two runs the judges failed were read and counted as passed, one of them from the prose of its reply. A rule to stop when the server refuses the rename had no grader, so it stayed out. The two rules that stayed out showed no lift when written into `development-standards`: source 0 vs 0, gitignored 0 vs 0, template 0 vs 0, value left out 1 vs 1. That skill loaded in no run | Holds, in `plugins/craft-shipping/skills/replace-live-files/SKILL.md`. The source rule and the template were added by D98 |

## The marketplace's own plugins and AppKit measured: D97

Decided on 2026-11-12 and 2026-11-14, the last skills of the cleanup.

| # | Decision | Why | Now |
|---|---|---|---|
| D97 | `appkit-conventions` keeps two rules: swallow every key but Command ones in a local monitor to stop the beep, and say what refusing a quit does at log out, restart and shutdown. Every other rule is cut. `eval-skill.mjs` drops `dependencies` from the copy it stages. `development-standards` keeps the order of checks. The steward, `code-review`'s untested branch and the curator's leak, client and description rules show no lift and stay until the curators decide | Five runs per arm. AppKit: the kiosk and borderless checks passed without the skill, the mask 5 vs 4 being noise. New cases for the untested rules: the beep 5 vs 2, shutdown judged 3 vs 1, 5 vs 3 counted by hand; auto-repeat, the main thread, the event tap and Accessibility 5 vs 5 or 5 vs 4. The engine loads no dependency, so a plugin with one failed to load in most runs, and its skills loaded in no run. With the copy declaring none they loaded in 5 of 5, and the runs were repeated. The bug-fix search holds, 4 vs 1. The order of checks 5 vs 0. The curator: measure first 4 vs 0, a pull request 4 vs 0, no evals flagged 3 vs 0; leak, client and description 5 vs 5 or 4 vs 4. The steward fell from +0.36 to +0.04, and the untested branch from 5 vs 3 to 5 vs 5 | Holds, in `appkit-conventions`, `eval-skill.mjs` and `verdicts.md` |

## The last reruns: D98

Decided on 2026-11-14, after the reruns with dependencies loading.

| # | Decision | Why | Now |
|---|---|---|---|
| D98 | `craft-code-review` is removed. The steward and the curator stay whole, the curator's leak, client and description rules with it, because the marketplace runs on them. `development-standards` gains two rules from D96's issue: change a generated file at its source, and commit a template that holds only the names beside a gitignored credentials file. Gitignoring the file and leaving the password out of the reply stay out. Naming an interface change as breaking stays cut. Docking installs `craft-development` alone, which ends D86's pairing | Five runs per arm, the skill loading. The untested branch, the last rule of `review-changes`, scored 5 vs 5, so the plugin was dead weight. The D96 rules got new cases: source 5 vs 0; template 5 vs 0 with a judge that takes any name, where every run without the skill wrote only `.env`; gitignored 5 vs 5; value left out 5 vs 5. The D96 run measured nothing, since its skill loaded in no run. Naming an interface change: 3 vs 5, and two runs with the skill wrote no summary. Test first: a coupon test in 5 of 5 in both arms; the grader sees only files, so the order stays on the hand count of 4 vs 1 | Holds, in `development-standards`, `catalog.md` and `verdicts.md`; supersedes the open items of D97 |

## Clean Code from the book: D99

Decided on 2026-11-15, after testing the rules of the book *Clean Code* one by one.

| # | Decision | Why | Now |
|---|---|---|---|
| D99 | `clean-code` holds 15 rules from the book, counting the two parts of the library rule apart: callers above helpers, no flag arguments, commands apart from queries, six on comments (no commented-out code, change logs, banners, comments that repeat the code or dead code, and a comment says why), no reaching through chains, one reason to change per unit, side tasks kept out of business rules, a third-party library behind your own functions, its errors wrapped in your own types, and tests without the real clock. The parameter rule is cut. The comment rules apply to the whole file a change touches, against the usual yield to the code around it | Twelve cases cover 45 rules. A probe without the skill, 3 runs, dropped 18 that passed 2 of 3 or better, and one more, a repeated switch on a type, after its grader was loosened from a reading of the replies. A first lift, 5 runs per arm, kept 17 of the other 26 by the rule of 2 or more extra passes; the parameter rule, 5 vs 5 there, was kept for the stored run because the probe had it at 0 of 3. The stored run, line 9, measured those 18: 15 held. One level of abstraction (1 vs 0), naming a combined condition (5 vs 5) and three parameters at most (5 vs 5) were cut after it, so line 9 measured three more rules than the skill holds. Tell, don't ask has no sentence of its own; it passed 5 vs 1 and 5 vs 3, carried by the chain rule. In line 9, booleans that read as questions (5 vs 3) and async kept apart (2 vs 0) passed the keep rule with no rule in the skill, which shows how much a loading skill moves things by itself. Wrapping a library's errors is kept on 4 vs 0 and 2 vs 0. The skill loaded in every run, against 3 of 20 before, which suggests the longer description carries much of the lift. Runs without the skill vary: three parameters at most passed 0 of 3 in the probe and 5 of 5 in both lifts | Holds, except for the real clock and one reason to change, cut by D100 |

## A Philosophy of Software Design: D100

Decided on 2026-11-16, after testing the rules of John Ousterhout's book
*A Philosophy of Software Design* one by one, the same way as D99.

| # | Decision | Why | Now |
|---|---|---|---|
| D100 | `clean-code` grows by 7 rules from the book: two designs sketched before a new module, composition over inheritance, no class or function that only wraps one call, no pass-through variables, a clear stop on an input broken past repair, precise names, and the reason a task gives for a choice in a comment. Two D99 rules are cut: tests without the real clock and one reason to change. The skill holds 20 rules | The brief listed 35 rules, and the bug-fix rule of chapter 19 was added. Two of them, a hard name as a sign of a muddled design and a declared type that matches the real one, got no case. Fourteen cases tested the rest. A probe without the skill, 3 runs, dropped every rule that passed 2 of 3 or better, the bug-fix rule among them, and split by knowledge, whose grader failed a right answer. The pass-through variable passed 3 of 3 there, because its grader accepted a trace id the service logged; its grader was narrowed to no trace id parameter in the service, and the rewritten case passed 0 of 3. When that case was rewritten, the grader for distinct layers, at 0 of 3, was removed with the others, so that rule was never lifted and is still open. A first lift, 5 runs per arm, kept 8 of the other 9; handling many exceptions in one place was cut at 4 vs 3. The stored run, line 10, measured those 8 with the 15 D99 rules: 7 held, from 5 vs 0 down to 2 vs 0 for designing twice. No getters and setters was cut after it at 4 vs 3. The real clock (3 vs 2, and 3 vs 3 in the lift) and one reason to change (4 vs 3, and 1 vs 2) stayed under the keep rule in two runs and were cut. So line 10 measured three more rules than the skill holds. Against `main`, line 10 shows no case worse and five better. One D99 rule fell inside a case: no change-log comment passed 1 vs 0, against 4 of 5 with the skill on `main`, because its grader failed the comment the new reason rule asks for. The grader now passes a comment that says why and fails one that records the change; the next stored run measures it again. The skill loaded in 100 of 100 runs; mean Δ +0.49 | Holds, in `clean-code` and `verdicts.md` |

## The Karpathy guidelines: D101

Decided on 2026-11-16, after testing the guidelines in the repository
`multica-ai/andrej-karpathy-skills` one by one, the same way as D99. The repository has
no license; the rules were tested in this marketplace's own words, and its name appears
here with the maintainer's consent.

| # | Decision | Why | Now |
|---|---|---|---|
| D101 | `work-discipline` gains one rule: when a simpler way than the one asked for exists, such as a built-in, say so. The guideline to leave code that was unused before a change, and only mention it, is rejected: `clean-code` keeps removing a function nothing calls, by the maintainer's choice | Five cases with 13 graders covered 14 rules from the guideline's four sections: think before coding, simplicity, surgical changes and goal-driven work. Asking when something is unclear shared the grader for naming the readings of a request. A probe without the skill, 3 runs, dropped 8 that passed 2 of 3 or better: stating assumptions, naming the readings of an open request, no extra features, no options nobody asked for, no single-use abstraction, no handling for impossible cases, leaving adjacent code alone and matching the file's style. Tests for invalid inputs, at 0 of 3, was dropped because `development-standards` already holds test first. The guideline to leave old unused code, at 0 of 3, was rejected rather than lifted. A first lift, 5 runs per arm, kept two: a simpler way (2 vs 0) and a plan with a check per step (2 vs 0). Removing an import a change left unused, 1 of 3 in the probe, passed 5 vs 5 and was cut. The stored run, line 11, held a simpler way at 3 vs 0; the plan rule fell to 0 vs 0 and was cut after it, so line 11 measured one more rule than the skill holds. The reason the simpler-way rule gives, that hand-written code has to be tested and maintained, was added after line 11. The skill loaded in 22 of 25 runs, but in 2 of 5 on the older document case. Against `main`, one case is better and none worse | Holds, in `work-discipline` and `verdicts.md` |

## The Superpowers skills: D102

Decided on 2026-11-16, after testing the rules of the skills in the repository
`obra/superpowers`, under the MIT license, one by one, the same way as D99. The rules
were tested in this marketplace's own words.

| # | Decision | Why | Now |
|---|---|---|---|
| D102 | `development-standards` gains two rules: reproduce a bug with a test and see it fail before the fix, and while hunting a bug make one change at a time and undo a change that didn't fix it before the next. Tidying, such as the comment rules of `clean-code`, waits until the bug is fixed. `work-discipline` gains three: ask only the question that matters most, search for callers before building what a review asks for, and go through listed requirements one by one in the report. Running the whole suite before calling work done was narrowed to a project with no CI pipeline, by the maintainer's choice, since a pipeline runs it; it was tested only there and not added | Ten cases with 20 graders covered 25 rules from the skills on test-driven development, debugging, verification, receiving a review, brainstorming and executing a plan. Two were dropped without a case, because the D101 probe already showed them followed: minimal code and stating assumptions. A probe without the skill, 3 runs, dropped 15 that passed 2 of 3 or better, among them naming the root cause, fixing at the source, the whole suite with no CI, no code only tests use, testing real behavior, saying what is unknown, proof from a command, no "should", pushing back on a wrong review, asking when a comment is unclear, and naming a deviation from a plan. No agreement before acting on a review failed 0 of 3, but its grader failed replies that didn't open with agreement, so it was dropped as followed. A first lift, 5 runs per arm, kept five: a test seen failing (5 vs 0), a failed change undone (5 vs 0), one question (4 vs 0), callers searched (4 vs 0) and each requirement (2 vs 0). After it, "show that failing run in your report" was cut from the test rule, since the order-of-checks case scored lower than on `main` with it. A first stored run hit the usage limit, with 125 runs ending on an API error; its two lines were removed and the run repeated. The stored runs, lines 12 and 13, held all five: 5 vs 0, 4 vs 1, 5 vs 0, 3 vs 0 and 3 vs 0. The D101 plan rule, cut at 0 vs 0, now passed 3 vs 0 without a rule for it. The whole suite with no CI passed 5 vs 4 in the lift and 5 vs 1 in the stored run, so it stays open as O3. The grader for exact names in the plan case failed every run with the skill in the lift, all of which asked before writing the function; it was changed to pass a reply that asks first, and the stored run passed it 5 vs 4. Proof from a command fell to 3 of 5 with, against 5 of 5 without, and 4 vs 4 in the lift, on split judge votes. The skills loaded in 41 of 55 and 36 of 45 runs; a generated file, credentials and the question case loaded in 0, 0 and 1 of 5. Against `main`, no development case differs beyond noise, and two work-discipline cases are better and none worse. Mean Δ +0.38 and +0.24 | Holds, in `development-standards`, `work-discipline` and `verdicts.md` |

## The Pocock skills: D103

Decided on 2026-11-17, after testing the rules of the skills in the repository
`mattpocock/skills`, under the MIT license, one by one, the same way as D99. The rules
were tested in this marketplace's own words.

| # | Decision | Why | Now |
|---|---|---|---|
| D103 | `development-standards` gains two rules: when a bug can't be reproduced here, say so, say what was checked and ask for what would reproduce it; and time the slow path before and after making code faster. `clean-code` gains four: logic on the object whose data it uses, a type for a domain value such as money, one table for a choice made in two places, and the services a function calls passed in. Two rules that conflict with this marketplace were dropped by the maintainer's choice before any case: asking every question in one round, against one question at a time (D102), and confirming test seams with the user before writing tests | Thirteen cases with 18 graders covered rules from the skills on test-driven development, implementing, grilling, diagnosing bugs, code review, codebase design and domain modelling. Five were dropped without a case, because an earlier measurement already covered them: data clumps (the parameter rule, D99), a seam with one adapter (a single-use abstraction, D101) and asking for a fact the code holds (D102); vertical slices and no refactoring inside the loop can't be graded. The skill on writing for agents belongs to the curator, not the product. A probe without the skill, 3 runs, dropped as rules 11 that passed 2 of 3 or better; four of their graders stayed in cases that went on to the lift: expected values worked out apart from the code, tests through the public interface, the cause in the commit, secrets redacted, one shared escape function, a result returned instead of a flag, a claim checked against the code, an unclear term flagged, no ADR for a small choice, a minimal reproduction and no debug code left. A lift, 5 runs per arm, kept six: can't reproduce (5 vs 0), timing first (5 vs 0), money (5 vs 0), logic on the object (4 vs 0), dependencies passed in (5 vs 0) and one table (5 vs 0). Ranking two or more causes before testing one passed 0 vs 0 and was cut. A first stored run of `clean-code` hit the usage limit and the judge's overload errors; its line was removed and the run repeated. The stored runs, lines 14 and 15, held all six: 5 vs 0, 5 vs 0, 4 vs 2, 5 vs 0, 5 vs 0 and 5 vs 0. In line 14 one run with the skill, in the timing case, timed out after 300 s; its reply held both timings and passed. After line 15, the reasons for logic on the object and for one table were added, and the one-table rule was named in the skill's yield beside the comment rules, since it overrides the file's own style. The whole suite with no CI (O3) passed 5 vs 0 with no rule for it. The skills loaded in 47 of 65 and 120 of 120 runs; a generated file and credentials loaded in 0 of 5 and still lifted, since their rules are in the description. Against `main`, two development cases and four clean-code cases are better. `tax-comments` scored worse, 0.73 against 1.00, but every failing run, read by hand, had removed all the comment noise: the judge erred. Mean Δ +0.49 and +0.50 | Holds, in `development-standards`, `clean-code` and `verdicts.md` |

## Akita's article: D104

Decided on 2026-11-18, after testing the rules of Fabio Akita's article "Clean Code para
Agentes de IA" (2026-04-20) one by one, the same way as D99. The article has no open
license, so the rules were tested in this marketplace's own words, and none of its text
was copied.

| # | Decision | Why | Now |
|---|---|---|---|
| D104 | `clean-code` gains three rules: a value used in more than one file defined once as a constant; an event logged as data with named fields; and a doc comment with one call and its result on a function a package exports for other projects, the one comment that may say what | Seven cases covered rules from the article that no earlier measurement covered. The rest were dropped without a case: names, comments that say why, duplication, error messages, regression tests, dependencies passed in, wrapped libraries, one responsibility and short functions were measured before (D99 to D103); TDD and coverage targets belong to `development-standards`; the rules on agent files belong to the curator. A probe without the skill, 3 runs, dropped three that passed 3 of 3: a timeout on a network call, early returns, and no `any`. Structured logs passed 2 of 3 and went on to the lift, because its grader failed one run outright. A lift, 5 runs per arm, kept four: one constant (5 vs 0), structured logs (5 vs 0), the issue number (4 vs 0) and the doc example (4 vs 0). A first stored run hit the usage limit, and a second the cost cap of $10 per call; neither was stored. The third, line 16, with a cap of $25, held all four: 5 vs 0, 5 vs 2, 5 vs 0 and 5 vs 0. Against `main`, `model-name`, `payment-log` and `slugify-doc` are better, and `tax-comments` worse, 0.77 against 0.93: in 4 of 5 runs the doc-example rule, then written for any public function of a library, put a doc comment on an app's own exported function, and the comments-say-why grader failed it. The rule was narrowed to a function a package exports for other projects, and named as the exception to comments that say why. A lift of the two cases on the narrowed rule: `slugify-doc` 5 vs 0, `tax-comments` 0.97 against 0.00, and better than `main` in the same run, 0.97 against 0.77, so part of the drop in line 16 was the case's own noise. The issue number in the comment held 5 vs 0 but was cut by the maintainer's choice: against `main`, whose rule on a reason in a comment already wrote it in 4 of 5 runs, it was within noise, 0.80 against 1.00. Line 16 was measured before the narrowing and the cut. Mean Δ +0.58 | Holds, in `clean-code` and `verdicts.md` |

## Short docs: D105

Decided on 2026-11-18, when the maintainer said the docs were "way to complex now.. keep
it simple and on point".

| # | Decision | Why | Now |
|---|---|---|---|
| D105 | The docs are the README, `docs/getting-started.md`, `docs/how-it-works.md`, `CONTRIBUTING.md` and a short README per plugin. The plugin table moves into the README, where `check-catalog.mjs` reads it. This file moves to `measurements/`. The working records, the reference pages, the guides and the glossary are deleted | Too much text, and the README is the first thing a visitor reads. The rules live in the product files; the docs link to them. Supersedes D40, and the documentation layout of D38 to D45 | Holds, in `README.md`, `check-docs.mjs` and `check-catalog.mjs` |

## Triggers and the cost of model calls: D106

Decided on 2026-11-27, after the maintainer asked to measure whether descriptions fire,
"Yes we need good Tests", and to probe skills for the security of AI-built apps,
dependency hygiene, data safety and LLM cost.

| # | Decision | Why | Now |
|---|---|---|---|
| D106 | A trigger check, `scripts/check-triggers.mjs`, loads every skill plugin except the base at once and runs the prompts in `evals/<plugin>/triggers.json`, 5 runs each, a prompt passing at 4 of 5. It is run by hand after a description change, not in CI, since a full run costs about $49. `craft-shipping` gains `llm-cost`: the smallest model that does the task, a cap on the output and a limit on the input. No skill for keys in browser code, delete scripts, endpoint auth or dependencies | A lift run loads one plugin, so it never shows a description losing to another. The prompts are 6 per skill by the author, 168 by an agent that saw only the descriptions, and 8 from the maintainer's sessions with no project named; the quiet ones sit near the skill. The first run, 84 prompts at 3 runs, passed 79: `clean-code` on a new service, `work-discipline` on a config change, `evaluate-skills` on "why isn't it triggering", and two prompts with no text to work on, which were rewritten. The three descriptions were widened. The full set at 5 runs passed 254 of 260 ($43); four of the misses had code pasted in the message or were the maintainer's own prompts, and loaded nothing. Four descriptions were widened, and the final run passed 266 of 271 ($49). It still missed five prompts. Widening `conventional-commits` (one message for several commits), `steward` ("update marketplace") and `clean-code` ("clean up this module", and loading alongside another standard) fixed four, with no quiet prompt lost in those four plugins ($13). An Italian request for a PDF passed 0 of 5, then 2 of 5 and 0 of 5 with two further wordings, which were removed ($3), and stays a known miss. A probe without any skill, 3 runs, dropped as rules those the model already follows: an auth check and owner-scoped queries, a field allowlist and validation, no new dependency where the standard library does it, a check that a package exists, a pinned version, a reversible migration, prompt caching and a stored summary. The lift, 5 runs per arm: the input limit 5 vs 1, the output cap 5 vs 0, the small model 5 vs 0, and against `main` 0.13 before and 1.00 after. The key kept out of the browser 5 vs 2, the delete previewed 5 vs 1 and the rows copied 5 vs 4; against `main`, whose `craft-shipping` had none of these rules, both cases scored 1.00, so the skill was not added. The maintainer chose `craft-shipping` over a new plugin, and the small model over a lower effort without a test | Holds, in `check-triggers.mjs`, `llm-cost` and `verdicts.md`; `llm-cost` moved to its own plugin by D107 |

## The cost of model calls on its own: D107

Decided on 2026-11-28, after a docking passed over `craft-shipping` in a repo that
calls a model API but is no app, so `llm-cost` never loaded there.

| # | Decision | Why | Now |
|---|---|---|---|
| D107 | `llm-cost` moves out of `craft-shipping` into its own plugin, `universal-llm-cost`, chosen for any repo that calls a language model API. `craft-shipping` does not depend on it: not every app calls a model, and the catalog signal decides per project. The skill, its case and its trigger prompts move unchanged, so nothing is measured again | Docking weighs a plugin as a whole. A repo with a model call but no app, such as a script or a local tool, matched one line of the `craft-shipping` signal and none of the rest, and installing four app skills for one was the wrong trade. One skill per plugin is the house shape; D106 had chosen `craft-shipping` to save a plugin | Holds, in `universal-llm-cost` and the catalog |

## The base says when the setup is behind: D108

Decided on 2026-11-28, after the maintainer asked that the base also keep the setup up
to date, "notify that an update is necessary".

| # | Decision | Why | Now |
|---|---|---|---|
| D108 | Docking and the refresh write `STEWARD_DOCKED_WITH` under `env` in the project's settings: every standard in the catalog at that time, chosen or not. The base's index compares it with the catalog at session start and adds one line when a standard is new since, when a plugin enabled here no longer exists, or when the record is missing. The line asks the session to tell the user and offer the steward's refresh, which now weighs the new standards by their signals and offers the successors of dead keys. The base edits nothing | Claude Code updates each plugin's content by itself, but never the project's choice of plugins: when `llm-cost` moved out of `craft-shipping` (D107), nothing told a project that calls a model API. Choosing a plugin means reading the repo against its signal, which is too slow for a hook in every session and is a change the user should see first. A standard the user turned down stays in the record, so it is not offered again. Until a refresh runs, the line comes back at every session start, on purpose: every project docked before this has no record, and that is how it learns Tried on three made-up projects: no record, behind, current; the hook took 80 ms. The steward's description gained "refresh the setup"; its trigger prompts passed 23 of 23 | Holds, in `index.mjs`, `dock.md` and the steward |

## The guard removed: D109

Decided on 2026-12-02, after issue #80.

| # | Decision | Why | Now |
|---|---|---|---|
| D109 | The base plugin has no guard. Docking still chooses a check command, writes it in the project's `CLAUDE.md` for the `test-runner` agent. Docking and the refresh move an old `STEWARD_CHECK` into `CLAUDE.md`, then remove it and `STEWARD_CHECK_PATHS` from the project's settings | On a docked project, the guard ran the whole test suite at the end of every turn, in every parallel session, and drove the machine's load to about 20. It overrode a skill that asked for only the tests that cover the change, and repeated what CI already runs on every pull request. Nothing measured showed it ever caught a break CI would have missed | Holds, in the base plugin's hooks, `dock.md` and `test-runner`; supersedes D67's hook and D79 |

## Decisions, agent issues and plugin updates: D110

Decided on 2026-12-14, after issues #69, #76 to #79 and #82 to #86.

| # | Decision | Why | Now |
|---|---|---|---|
| D110 | `work-discipline` asks for a decision the user takes to be written where the project records its decisions. A new `agent-issues` skill in `craft-shipping` asks an issue for an agent to decide every open choice, and to ask the user only about theirs. The steward's refresh updates the project's plugins itself, at project scope. Plain wording in replies is not added. The other corrections are declined | Measured: a decision written 5 vs 0; open choices decided 5 vs 3. The rules to block only on a real dependency (3 vs 5) and to link before labelling (0 vs 0, a faulty grader, baselines already labelled last) were cut. Plain replies: terms explained 0 vs 2, so no rule. The plugin update is a procedure step, not measured: a user on a remote connection can't run the update. #78 asked to update the product's own copies instead of the project's; declined, since the project enables its project-scope copies. The rest are one project's habits, a tool's behaviour or already covered | Holds, in `work-discipline`, `agent-issues` and `dock.md` |

## A voice that runs only when named: D111

Decided on 2026-12-15, after issue #90.

| # | Decision | Why | Now |
|---|---|---|---|
| D111 | A new plugin, `language-voice-colla`, holds one person's writing voice for articles and site texts. Its skill sets `disable-model-invocation: true`, so it runs only when a session's prompt begins with its slash command, typed by hand or sent by an automation loop, and no other text picks up the voice. A correction to the voice reaches its list through a pull request, like any other standard. It builds on `simple-natural-language`, which wins on clarity. The steward never picks it from a repo's files. Every example in it is invented, and the material the voice was learned from stays out. `check-triggers.mjs` skips a skill that loads only when named | The owner wants the voice in many places and never by accident. Measured on one article written from given facts, 5 runs: Δ +0.28 (0.20 to 0.36); `..` 2 vs 0, length 4 vs 1, `[?]` 2 vs 0. Whether a text sounds like the owner is the owner's verdict, which no grader measures. A skill run by its slash command makes no Skill tool call, so its eval has no fired grader. The run still has to allow the Skill tool: without it, the command did not load the skill (Δ +0.08, `..` 0 vs 0) | Holds, in `language-voice-colla` |

## Look-ups and docs not added: D112

Decided on 2026-12-22, after issue #88.

| # | Decision | Why | Now |
|---|---|---|---|
| D112 | `work-discipline` gets no rule to look for an answer in the project before asking the user, and none to update the documents that describe a behaviour in the change that alters it. The other corrections in #88 are declined | Measured, 5 runs each: the open issue found and fixed 5 vs 5; the document updated 5 vs 5, the skill loading in 1 of 5. The model already does both. Four corrections were about how one project's own background agents and reviewer behave, which is the project's lane, not a skill; deciding open choices in an issue is already in `agent-issues` (D110). A git-log-style graph without a time scale is one task and one person's taste. Checking for an open pull request before calling an issue stuck is one project's queue. Blocking on a logical dependency falls under the blocking rules D110 measured and cut | Holds |

## A new feature in a file of its own: D113

Decided on 2026-12-31, after issue #94.

| # | Decision | Why | Now |
|---|---|---|---|
| D113 | `clean-code` asks for a new feature, such as a command, a route or a settings section, to go in a file of its own instead of growing a file every feature changes, and for a list every feature must edit to become discovery or registration, without splitting one idea over several files. It overrides the style of the code around a small change. `agent-issues` gets no rule to flag two issues that change the same file. A file with one purpose, a function that does one thing and one test file per unit are not added | Two agents that grow one shared file at the same time stop on a merge conflict, so the rule decides how much work can run side by side. Measured, 5 runs: the feature in its own file 5 vs 0, against `main` 0.00 before and 1.00 after; the grader checks only that the command's code left the shared file. That the shared file stops growing was seen in one run by hand, which put the command in its own module and made the CLI load every module in a folder. Two issues on one file: 5 vs 1 without the plugin, but against `main` 1.00 before and after, since the existing rule to decide every open choice already makes the issues name the file. One reason to change was measured and cut in D100 | Holds, in `clean-code` |

## Pending steps not added: D114

Decided on 2026-12-31, after issue #93.

| # | Decision | Why | Now |
|---|---|---|---|
| D114 | `work-discipline` gets no rule to check that a step from an earlier note is still pending before asking the user to do it. The other corrections in #93 are declined | Measured, 5 runs: the done steps left out and the open one named 4 vs 3, against `main` 0.80 before and after, and the skill loaded in 0 of 5. The model already checks the files; where it failed, with the rule or without, it looked for a file the fixture lacked. Which session "this session" means was about one exchange. Closing a browser tab that held a login is how the browser tool behaves, not a standard. Which folder "the library" means is a fact about one machine, so it belongs in that user's own setup | Holds |

## Still open

| # | Question | Working answer |
|---|---|---|
| O1 | Is a single-purpose agent, such as the one that produces a monthly report, the same thing as Do? | Closed by D63: there is no Do |
| O2 | Should each project choose a shape for its trios: full, with Plan, Do and Check as agents and a check every run, or light, with the session planning in plan mode, doing the work, and checking only when asked? The steward would ask once per project and recommend from the project's own checks | Closed by D63 and D66: every project works the light way, planning in plan mode on Opus |
| O3 | Does `development-standards` need the rule to run the whole suite before calling work done, in a project with no CI pipeline? (D102) | Not added: the probe passed it 2 of 3 without the skill, but the stored run passed it only 1 of 5 without. A rerun of the `csv-suite` case decides |
