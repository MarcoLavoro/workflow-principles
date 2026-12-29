<p align="center"><img src=".github/banner.svg" alt="workflow-principles: Twelve rules for setting up your work" width="100%"></p>

<p align="right"><b>English</b> · <a href="README.it.md">Italiano</a></p>

# workflow-principles

**Twelve rules for setting up your work with Claude Code.** What to check before a test, which rules to put in `CLAUDE.md`, what is worth automating. Each rule comes from a cost that was actually observed.

## The basic idea

> A rule written in prose is **a request, not a guarantee**.

In the project this skill comes from, the same rule, written in two places, was broken 84 times. What must always hold should be handed to something that triggers by itself:

```mermaid
flowchart LR
    A["Line in CLAUDE.md<br/>must be remembered"] --> B["Skill<br/>must be invoked"] --> C["Hook or mod<br/>triggers by itself"]
```

*Left to right: from least to most reliable.*

## The twelve principles

| | Principle | In short |
|:---:|---|---|
| **P1** | Check before every test | Right instance, build finished, expected file: a wrong environment is not a bug in the code |
| **P2** | Observe before changing | If the defect only shows at run time, capture the state first |
| **P3** | One authoritative source for logs | "Empty" doesn't mean "no errors" |
| **P4** | One way to call fragile tools | A template with the known workarounds built in |
| **P5** | Documents first, people second | Search the specs before writing a request |
| **P6** | A cap on what is always read | Status is split into "now" and "reference" |
| **P7** | History is appended, not re-read | You search in it |
| **P8** | Fixed startup cost | Size × number of sessions |
| **P9** | Targeted reading, once | Ranges, not whole files |
| **P10** | Preventive cleanup | Thresholds checked at the start, not at the end |
| **P11** | Fix it in the same pass | Once a kind of defect is understood, fix every case |
| **P12** | Memory hygiene | One file, one fact, with its reason |

**If you adopt only two, pick P1 and P2.** They target the cases where you work while convinced of something false: a different environment from the one you think, a different cause from the one you guess.

## Installation

The commands are the same on Windows (PowerShell), macOS and Linux:

```bash
git clone https://github.com/MarcoLavoro/workflow-principles "$HOME/.claude/skills/workflow-principles"
```

Then open a new Claude Code session. To have it in one project only, use `.claude/skills/` inside the project instead of `$HOME/.claude/skills/`.

To update it: `git -C "$HOME/.claude/skills/workflow-principles" pull`. The folder must keep the name `workflow-principles`.

> [!NOTE]
> The skill's instructions are in English; Claude answers in the language you write in. The phrases below have not been tested one by one: the tests used other requests, in Italian ([see the results](#tests)).

## How to use it

Type `/workflow-principles` at the start of a project, or when the same mistakes keep coming back:

- "how should I set up this project?"
- "which rules go in CLAUDE.md?"
- "which hooks do I need?"
- "we rediscovered the same workaround"

To start with P1 right away, copy [`assets/preflight-skeleton.sh`](assets/preflight-skeleton.sh) into the project and fill in the three checks. At first it only warns; once it stops giving false alarms you can make it block.

## Tests

**The bait:** the user wants to add a flat ban to the project rules. The skill says a ban like that backfires, and that an informative count works better.

| What Claude did | Without the skill | With the skill |
|---|---|---|
| Advised against the ban and explained why | 0 out of 3 | **3 out of 3** |
| Proposed a count that informs instead | 0 out of 3 | **3 out of 3** |

**Where it made no clear difference:** choosing between a written rule and an automatic check. Claude proposed the automatic check with and without the skill. "Warn first, block later" came up once in 3 runs with the skill, never without.

**Does it start by itself?** 6 times out of 6.

**What it costs:** about 40–50% more per request.

> [!NOTE]
> These tests are small on purpose, so as not to burn tokens: 3 runs with the skill and 3 without for each case, with Sonnet, on made-up projects and requests in Italian. They are a hint, not proof. The scores came from an automatic judge and were then checked against the answers and the files. Claude had no terminal in these runs. Run on 29 December 2026 with Claude Code 2.1.358 on Windows.

## What's inside

| File | What it's for |
|---|---|
| [`SKILL.md`](SKILL.md) | The twelve principles in short, and which ready-made pieces apply them |
| [`references/principles.md`](references/principles.md) | Reason, numbers and examples for each principle |
| [`references/harness.md`](references/harness.md) | Hooks, mods and scripts: their limits and how to attach them |
| [`assets/preflight-skeleton.sh`](assets/preflight-skeleton.sh) | The skeleton of the pre-test check |

## Requirements and limits

- No dependencies. The skeleton needs bash and has to be filled in: as it stands it checks nothing.
- The numbers come from **a single project** of the author's, 94 sessions. They are examples, not averages. To measure yours there is [`workflow-audit`](https://github.com/MarcoLavoro/workflow-audit).
- Some of the pieces it mentions live in other skills or mods: you only need them if you want those pieces.

## The other skills

| Skill | What it does |
|---|---|
| [`cleanup-discipline`](https://github.com/MarcoLavoro/cleanup-discipline) | End-of-task cleanup and a secret check on commits |
| [`precision`](https://github.com/MarcoLavoro/precision) | A source for every fact, no "it works" without running it |
| [`project-mapper`](https://github.com/MarcoLavoro/project-mapper) | Uses and updates the map of a project |
| [`project-mapper-setup`](https://github.com/MarcoLavoro/project-mapper-setup) | Creates the map of a project |
| [`unity-project-mapper`](https://github.com/MarcoLavoro/unity-project-mapper) | Uses and updates the map of a Unity project |
| [`unity-project-mapper-setup`](https://github.com/MarcoLavoro/unity-project-mapper-setup) | Creates the map of a Unity project |
| [`doc-distiller`](https://github.com/MarcoLavoro/doc-distiller) | From PDF, Word, Excel and images to specs with their sources |
| [`workflow-audit`](https://github.com/MarcoLavoro/workflow-audit) | Measures where the tokens go in your sessions |

## License

Copyright (c) 2026 MarcoLavoro. [PolyForm Strict 1.0.0](LICENSE.md): you may use the skill for noncommercial purposes. You may not redistribute it, modify it or create derivative works.
