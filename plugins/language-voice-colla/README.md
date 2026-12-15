# language-voice-colla

One person's writing voice, for the articles and site texts that should sound like
them: short sentences, honest about what broke, proud of what works, never a salesman.
It never loads by itself. A text gets this voice only when someone names the skill.

| | |
|---|---|
| Skill | `voice-colla` |
| Layer | Language |
| Builds on | `language-simple-natural-language` |

## Fires when

- A session's prompt begins with `/language-voice-colla:voice-colla`, typed by hand or
  sent by an automation loop working on an issue that asks for a text in colla's voice.
  The command has to start the prompt: an issue that only asks for the voice, a command
  in the middle of a prompt, or a subagent given the task gets the generic voice, and
  nothing reports it.
- Never otherwise: the skill sets `disable-model-invocation`, so no other text picks up
  the voice.

## Leaves to others

- **Clarity**, to `simple-natural-language`, which wins where the two disagree.
- **Every fact and the final verdict**, to colla. Whether a text sounds like them is
  their call; a missing fact is left as `[?]`.

## Install

Docking never picks it from a repo's files. Install it only where colla asks for it:

```bash
claude plugin install language-voice-colla@personal-claude-plugin-marketplace --scope project
```

## More

- [`skills/voice-colla/SKILL.md`](skills/voice-colla/SKILL.md)
