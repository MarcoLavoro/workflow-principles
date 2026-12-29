---
name: workflow-principles
description: >-
  Portable working-method principles, drawn from measuring a real project: environment preflight before tests, observe before changing, a budget for what is read every session, memory hygiene. Use at the START of a project or when reconfiguring how to work on it ("how should I set up this project", "which rules go in CLAUDE.md", "which hooks do I need", "we keep burning test runs", «come imposto questo progetto», «quali regole metto nel CLAUDE.md», «che hook mi servono», «stiamo bruciando giri di test») and to decide what to make deterministic with a hook or a mod instead of writing it in prose. NOT for writing code or measuring what the method costs (→ workflow-audit).
---

# Workflow principles

Twelve rules of method. Each one comes from an observed cost, not from a preference. The numbers quoted are the author's observations on **a single project** (94 measured sessions): examples, not averages. To redo them on yours: the `workflow-audit` skill, if installed.

**Language:** answer in the user's language; write rules and files in the language the project already uses.

> **The premise that holds it all up**: a rule written in prose is **a request, not a guarantee**. On the measured project the same rule, written in two different places, was broken 84 times; a rule in `CLAUDE.md` was broken five turns in a row. What really has to hold must be made **deterministic** (hook, script, template); prose is there to explain why, not to enforce.

## The twelve principles

One line each: often that's enough. Reason, numbers, examples and how to apply it → `references/principles.md`, only the principle you need.

| | Principle | In one line |
|---|---|---|
| P1 | Preflight before every test | A script checks right instance, finished build, expected artifact: a wrong environment must not be mistaken for a defect in the code |
| P2 | Observe before changing | Defect visible only at run time → first a snapshot of the state, with zero changes |
| P3 | Authoritative source for logs | The file written by the process, filtered; the handy tool only as confirmation: empty doesn't mean "no errors" |
| P4 | Canonical form for fragile tools | A single invocation template with the workarounds inside, so they aren't rediscovered |
| P5 | Internal documentation first, then people | Search the specs before writing a request; drafts have an expiry date |
| P6 | Budget for the hot path | A cap in characters on what is read every session; state split into NOW and REFERENCE |
| P7 | Append-only history | It is searched, not read; the rule lives where it is always read |
| P8 | Fixed startup cost | Size × number of sessions; what only the first session needs isn't loaded in the others |
| P9 | Targeted reads, once only | Ranges instead of whole files; no defensive re-reading |
| P10 | Preventive cleanup | Thresholds checked at startup, not at the end of the session; the check warns and asks |
| P11 | Fix in the same pass | A class of defect understood: a pass over all occurrences, or a tracked task |
| P12 | Memory hygiene | One file = one fact, with its why; project state doesn't live in memory |

On **deferred verification** (work written and never run): it has a cost, but a ban such as "at most one unverified block" is not recommended; at most an informative counter. Reason → `references/principles.md` §On deferred verification.

## If you adopt only one thing

**P1 + P2**: environment preflight and observation before the change. They hit the two situations in which you work with conviction on false premises: an environment other than the one you think, a cause other than the one you assume. They hold everywhere, not just in a game engine: tests running against the old server are P1, a timeout raised before looking at the logs is P2.

## How to apply them: what already exists

A principle without the piece that triggers it stays prose. Before writing a new hook or rule, check whether it already exists. Skills and mods in the "Where" column are optional: the piece is there **if they are installed** next to this one.

| Principle | Ready-made piece | Where |
|---|---|---|
| P1 preflight | warn-only `PreToolUse` hook: project open, assembly not stale, expected scene | `../unity-project-mapper/assets/preflight-play.ps1`; outside Unity `assets/preflight-skeleton.sh` (three checks, exit 0, promoted to exit 2 after a period without false positives) |
| P2 observe first | runtime gate + `🎮[RUNTIME]` marker in the map | `precision` (principle 7) · `unity-project-mapper` |
| P4 canonical form | invocation template with the bans already paid for | `../unity-project-mapper/assets/runcommand-template.md` |
| P6 · P7 · P10 budget, history, cleanup | thresholds in characters checked at startup and at every write | `../project-mapper/assets/housekeeping-check.ps1` + `pmap-guard-hook.json` (the same in `unity-project-mapper`) |
| P8 startup cost | wizard separate from the everyday skill; `SKILL.md` as an index with the detail in `references/`; `disable-model-invocation: true` on what is only launched by hand | `*-setup` skills · `caveman` |
| P11 fix in the same pass | end-of-task pass on the touched files only | `cleanup-discipline` |
| Premise: prose → deterministic | **mods** instead of rules to remember: the answer style in the system prompt, the stop at a context threshold with a handoff on the map | `terse-enforcer` mod · `context-guard` mod |
| Before/after measurement | counts from the transcripts of the whole project; for the current session `/context` and `/skill-doctor` are enough | `workflow-audit` |

**If the piece is missing**, the shape stays the same: P1 → copy `assets/preflight-skeleton.sh` into the project and fill in the three checks; P4 → a file with the only invocation that works and the bans next to it; P6·P7·P10 → a size check on the files read every session, run at startup; P11 → the pass by hand on the touched files.

Scale of choice, from most to least reliable: **mod or hook** (triggers by itself) → **skill** (must be invoked) → **line in `CLAUDE.md`** (must be remembered). A rule that always has to hold doesn't belong on the last step.

## The skill's files

- `references/principles.md`: the full text of the twelve principles. Open it at the principle you need, not in full.
- `references/harness.md`: official sources and limits of the harness, what a mod is, how to hook up a check. Open it when you quote an official limit or choose between hook, mod and script.
- `assets/preflight-skeleton.sh`: skeleton of P1 to copy into the project. Open it when a preflight is needed and there isn't one yet.
