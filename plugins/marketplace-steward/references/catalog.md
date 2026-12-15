# Toolkit plugin catalog

The signals that justify recommending each toolkit plugin. **This file is not the list
of what exists** — `claude plugin list --available --json` is, and `plugin-sources.md`,
beside this file, covers how to read it. This file answers the other question: given
that a plugin exists, what in a repo earns it.

The split matters because the two go stale differently. A plugin shipped last week is
absent here and present in the live list, and the live list is right — recommend it on
its own `description` and report the missing row. A row here that no longer matches any
live plugin is a row to ignore and report. Never resolve the disagreement by dropping
the plugin.

Recommend on evidence from the repo, not on general desirability. Every enabled plugin
adds its descriptions to every session, so a plugin that never fires is
pure cost. When in doubt, leave it out and mention it as optional.

| Layer | Plugin | Provides | Recommend when the repo shows |
|---|---|---|---|
| Universal | `universal-clean-code` | `clean-code` skill | Any repo with code in it. Strongest signal: comment noise, deep property chains or a library called from many places. |
| Universal | `universal-work-discipline` | `work-discipline` skill | Any repo, with or without code. `craft-development` pulls it in; recommend it on its own where the work isn't code. |
| Universal | `universal-llm-cost` | `llm-cost` skill | A repo that calls a language model API, whatever it is: an app, a script, a CLI tool. Strongest signal: an `anthropic`, `openai`, `@anthropic-ai/sdk`, `google-genai` or similar SDK in the dependencies, or a request to a model API's URL in the code. |
| Craft | `craft-development` | `development-standards` skill | Any repo with code in it (see Code, below). |
| Craft | `craft-shipping` | `readiness-review`, `developer-handoff`, `new-project`, `replace-live-files`, `agent-issues` skills | A repo with an app that people will use: a web app, an API, a mobile or desktop app. Also a folder with no code yet, where the user plans an app. Also a repo with an SFTP or FTP upload script, or SFTP or FTP login names in its env template. Not a library or a folder of documents. Also any repo whose issues coding agents work on. |
| Language | `language-simple-natural-language` | `simple-natural-language` skill | Every project, with or without code: every project has text a person reads. |
| Language | `language-conventional-commits` | `conventional-commits` skill | Any repo with code in it, after the one question in "Commit messages", below. |
| Language | `language-voice-colla` | `voice-colla` skill | Never from repo signals. Only where colla asks for it, in a project whose texts should sound like them. It runs only when named, so it costs nothing until then. |
| Framework & Tools | `tools-vue` | `vue-conventions` skill | `vue` in dependencies. Check the major version and note it: the plugin targets Vue 3 Composition API, so flag a mismatch if the project is on Options API or Vue 2. |
| Framework & Tools | `tools-appkit` | `appkit-conventions` skill | `import AppKit` or `import Cocoa` in the project's `.swift` sources. |
| — | `marketplace-base` | The always-on index of standards, the correction collector, and the `test-runner` and `reviewer` agents | Every docked project. Install it first. |
| — | `marketplace-steward` | `steward` skill and `guide` agent | Already installed at user scope if you're reading this. Never write it into a project's settings: it belongs to the machine, not the project. |
| — | `marketplace-curator` | `curate` and `evaluate-skills` skills, `contribution-checker` agent | Never in a docked project. It is enabled only in the marketplace's own repository, where curators work. |

## The install block

Docking installs the plugins on this machine itself, in step 5. The report still ends
with a paste-ready block of the same installs, for every other machine. Enabling a
plugin in `.claude/settings.json` does **not** fetch it, so a clone configured for
plugins that aren't on that machine is configured for a setup nobody has, and nothing
announces the gap. The settings file looks right and the plugins simply never load.

```bash
claude plugin marketplace add colla69/personal-claude-plugin-marketplace
claude plugin install craft-development@personal-claude-plugin-marketplace --scope project
```

- **One line per recommended plugin**, matching the `enabledPlugins` keys exactly. If
  the two disagree, the settings file is wrong.
- **One block, all marketplaces.** Gap-fills go in the same block as the toolkit's own
  plugins, each with its `@marketplace` suffix. A separate "optional extras" block is
  the one the user skips.
- Include a `marketplace add` line only for a marketplace that isn't configured already
  — `claude plugin marketplace list` shows what is present. `claude-plugins-official`
  ships configured, so it needs no add line.
- Don't omit a plugin because it's already installed. The block describes what this repo
  needs, completely; re-running an install is harmless.
- **`marketplace-base` comes first**, then every standard, including dependencies such
  as `universal-work-discipline` and `universal-clean-code` that another plugin pulls in.
  Installing a dependency on its own line is harmless, and it guarantees its
  `enabledPlugins` entry.

## Layers

Knowledge composes in layers, general to specific. Each layer covers only what the layer
above it does not, and yields to the layer below when both apply. A plugin's layer is
its name prefix and its `category`, which is the Layer column in the table above.

| Layer | Prefix | Covers |
|---|---|---|
| Universal | `universal-` | What holds for everything the project does, whatever the kind of work |
| Craft | `craft-` | How one kind of work is done |
| Language | `language-` | What the work is written in: a programming language, a natural language, a template or notation |
| Framework & Tools | `tools-` | The concrete product or tool the work is done with |
| Team | `team-` | One team's quirks, shared by that team's projects and true nowhere else |

A team plugin is the last resort: a quirk lives in the project's `CLAUDE.md` until the
team's projects keep copies of it that drift apart. Install one only in a project the
person says belongs to that team, and ask when the project doesn't say.

`marketplace-` plugins, such as the steward, work on the marketplace itself and sit in
no layer.

Four rules follow from this, and they are what keep the marketplace from turning into
overlapping copies of the same advice:

1. **One standard, one home.** Vue idioms live in `vue-conventions` and
   nowhere else. A framework skill that needs them points at that skill; it never
   restates them. Two copies get edited separately and then disagree.
2. **Skill plugins ship skills, not agents or hooks.** The few agents and hooks a
   docked project needs ship once, in `marketplace-base`. One shipped in a skill plugin
   would compete with them for the same prompts, and which one fires becomes luck.
3. **Hard `dependencies` only for unconditional needs.** Every code Craft plugin writes or
   reviews code, which the `clean-code` standard governs, so each declares
   `universal-clean-code`. A framework does *not* unconditionally need a language
   plugin — Express runs on plain JavaScript too — so that pairing is not a dependency.
4. **Conditional pairings are catalog logic, not manifest logic.** "Express *and*
   TypeScript" is a fact about the repo in front of you, so it is decided here at
   recommendation time, by looking for both signals.

Recommend the whole stack a repo actually shows: the code Craft plugins wherever there
is code, plus each language whose sources are present, plus each framework in the
manifest. They compose; that is
the design.

## Code

In any repo with code, install `craft-development`. It depends on
`universal-clean-code`, whose `clean-code` skill holds the house rules on what good
code looks like, and installing it pulls that in.

## Commit messages

In a repo with code, ask once whether the project writes its commit messages in
Conventional Commits, and install `language-conventional-commits` on a yes. The format
changes every commit message from then on, and a release tool may read it, so only the
people on the project can choose it.

- **Do not ask when the project already shows the format** in its files: a
  commitlint configuration, or a release tool that reads commit types, such as
  semantic-release or release-please, in its manifests or CI. That is a yes, and the
  report names the evidence.
- **Ask in step 3 of `dock.md`, before anything is installed, and wait for the
  answer.** It is one question for the whole project. Recommend yes. A yes installs the
  plugin in step 5.
- **A no** leaves it out, and the report says so.

## Scope

Every plugin the steward installs goes in at project scope, in every job, and nowhere
else: never user scope, and never local scope. Each `claude plugin install` it runs, and
each `claude plugin update` of a project's plugin it runs, carries
`--scope project`. The report suggests no other scope.

- **`install` defaults to user scope.** A line without `--scope project` installs the
  plugin for every project on the machine and writes nothing to `.claude/settings.json`.
  The project looks set up here, and the clone on the next machine runs without it.
- **A plugin at user scope costs every project.** Its descriptions load in every
  session on the machine, and `tools-vue` is noise in a Go service. Even a standard
  that holds everywhere, such as `universal-clean-code`, is the project's choice, so it
  is recorded in the project's settings.
- **`update` picks a scope by itself** when none is named. Name the project's, so the
  copy that changes is the one the project enables.
- **Local scope** writes `.claude/settings.local.json`, which nobody commits, so it has
  the same gap as user scope.

Only two plugins sit at user scope: the steward, and
`language-simple-natural-language`, which comes with it because
the steward depends on it. The user installs the steward by hand,
and it never goes into a project's settings, as its row in the table above says. Its
dependency still gets a project-scope line wherever the project needs it: that install
writes the project's `enabledPlugins` entry even when the plugin is at user scope too,
and the next machine may not have the steward.

**Any other plugin at user scope is reported.** `claude plugin list --json` gives each
installed plugin a `scope`. For each one at `user` beyond those two, the report names
it under "On another machine", with the line that removes it:
`claude plugin uninstall <name>@<marketplace> --scope user`. The steward doesn't run
that line, because it never changes the user's plugins or settings, and the report
says that every other project that relied on the user-scope copy loses it. Where this
project needs the plugin, it is installed at project scope like any other. Docking
applies this in step 5.

## Wiring format

The shape lives in `assets/settings-template.json` and nowhere else — read it from
there. A copy in this file is a second version that gets edited on its own and then
disagrees with the one the skill actually writes from.

The template holds the marketplace entry and the session's model. Step 5 of `dock.md`
merges it in.

**Updates need nothing here.** Claude Code updates a marketplace by itself unless the
person's user settings, `--settings` or managed settings turn it off for that
marketplace. It ignores `autoUpdate` in a project's settings, so the template sets
none.

`claude plugin install --scope project` writes the `enabledPlugins` entries in step 5,
keyed `name@marketplace`. Don't write them by hand: a hand-written entry enables a
plugin nobody installed.

## Renamed and removed

**A dead key is a toolkit key under `enabledPlugins` in `.claude/settings.json` that
names no plugin in the live inventory.** It matches nothing, and no session reports
it; only `claude plugin list` shows it, as failed to load. Remove it, and name it in
the report. When the table below names its successor, weigh the successor by its signal
like any other plugin; an old name is not evidence on its own. A dead key of another marketplace, or one in `.claude/settings.local.json`, is not
the steward's to remove: report it.

Docking applies this in step 5. A skill renamed or moved to another plugin gets a row
too, as `plugin:old-skill` and `plugin:new-skill`, because a project's own agents may
name it in their `skills:`. A row stays as long as some project might still carry the
old name.

| Old name | Now | Note |
|---|---|---|
| `clean-code` | `universal-clean-code` | |
| `developer` | `craft-development` | Part of it became `universal-work-discipline` |
| `language-simple-english` | `language-simple-natural-language` | Now English, German and Italian |
| `language-simple-english:simple-english` | `language-simple-natural-language:simple-natural-language` | Now English, German and Italian |
| `code-review` | — | Its successor `craft-code-review` was removed |
| `unit-testing` | — | Its successor `craft-unit-testing` was removed; test first stays in `craft-development` |
| `refactoring` | — | Its successor `craft-refactoring` was removed |
| `java-dev` | — | Its successor `language-java` was removed |
| `typescript-dev` | — | Its successor `language-typescript` was removed |
| `vue-dev` | `tools-vue` | Its Pinia and TypeScript parts, `tools-pinia` and `tools-vue-typescript`, were removed |
| `project-init`, `marketplace-init` | `marketplace-steward` | User scope only; never a project key |
| `marketplace-steward:evaluate-skills` | `marketplace-curator:evaluate-skills` | Moved with the curator's work |
| `language-java`, `language-typescript`, `language-javascript`, `language-swift` | — | Removed: measured, the model followed their rules without them |
| `craft-unit-testing` | — | Removed: measured, the model followed its rules without it. Test first stays in `craft-development` |
| `craft-shipping:llm-cost` | `universal-llm-cost:llm-cost` | Moved out of `craft-shipping`, so a repo that calls a model API gets it without being an app. Weigh `universal-llm-cost` by its signal |
| `craft-refactoring`, `craft-cv-writing`, `tools-vue-typescript`, `tools-pinia`, `tools-aws-static-hosting`, `craft-review`, `craft-code-review` | — | Removed: measured, the model followed their rules without them |
