# Notes on the harness: Claude Code

Everything in this skill that depends on the tool, in one place. The principles hold with any
agent; the numbers and mechanisms below are those of **Claude Code**, read in the official
documentation (https://code.claude.com/docs) in December 2026. They change between versions:
before quoting them as current, check the page again.

## Why prose isn't enough: what the documentation says

- The features overview puts it like this: writing "never edit .env" in `CLAUDE.md` or in a
  skill is **a request, not a guarantee**; a `PreToolUse` hook that blocks the edit is the
  enforcement of the rule. It is the premise of this skill.
- Memory page: each `CLAUDE.md` should be kept **under 200 lines**; a longer file takes up more
  context and is followed less.
- Best practices: to **enforce** a rule you need a hook that runs a command. Hooks of type
  `prompt` and `agent` go through a model: they are not deterministic.

The two observations quoted in `SKILL.md` (84 violations, five turns in a row) are the author's,
on a single project: they confirm the documentation, they don't replace it.

## Official limits useful for P6, P8 and P12

| What | Limit | Principle |
|---|---|---|
| `CLAUDE.md` | fewer than 200 lines per file recommended | P6 |
| `.claude/rules/*.md` with `paths:` | loaded only when working on the matching files | P6 |
| `MEMORY.md` (the memory index) | the first 200 lines or 25 KB are loaded | P12 |
| List of skills | normally 1% of the window, and at most 1,536 characters per entry: beyond that, descriptions get shortened | P8 |
| Skills after a compaction | the last invocation of each is re-attached: up to 5,000 tokens each, 25,000 in all | P8 |
| `AGENTS.md` | read by itself only if the project has no `CLAUDE.md` | P6 |

To see the real numbers of a session: `/context` (what fills the window now) and
`/skill-doctor` (weight and use of each skill). For a whole project: the `workflow-audit` skill,
if installed.

## How to make a check trigger by itself

From the simplest to the most invasive:

1. **In front of the command.** If the test is a command (`npm test`, `make test`, `pytest`),
   the preflight goes there: `pretest` in `package.json`, a target `test` depends on. It works
   with any agent and for people too. The output ends up in the command's result, which the
   model reads.
2. **`PreToolUse` hook** in `.claude/settings.json`, when the test isn't a command (for example
   a button pressed in an editor through an MCP server). With exit 2 the action is blocked and
   the model reads what the script writes to stderr. With exit 0 the text written to stdout
   doesn't reach the model: a warning that doesn't block needs the JSON with
   `additionalContext`. A complete example is
   `../../unity-project-mapper/assets/preflight-play.ps1`, if that skill is installed.
3. **Mod.** A mod is a Claude Code plugin with an entry file, the hooks module: code that runs
   inside the harness and can change the system prompt, stop the session, add commands. It's
   for rules that concern **every** answer (a style, a context threshold) rather than a single
   action. Documentation: https://code.claude.com/docs/en/plugins/mods/overview

Whichever road you choose, start by warning and move to blocking after a period without false
positives: `../assets/preflight-skeleton.sh` already has both modes.
