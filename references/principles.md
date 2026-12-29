# Workflow principles: full text

The detail of each principle: the observed cost it comes from and how to apply it. The index is in SKILL.md; here you open only the principle you need (`Grep "P4 ·"` → `Read` with an offset).

**Where the numbers come from.** They are the author's observations on a single project (94 measured sessions): they serve as examples of the cost, not as averages or forecasts for another project. Token weights are **estimates** (characters ÷ 4). Limits and mechanisms that depend on the tool → `harness.md`.

## Timing — where the rounds are burned

**P1 · Preflight before every test.** Three automatic checks, in one script: (a) the instance about to run is the one of the copy you changed; (b) the compilation/build has finished; (c) the open artifact (scene, configuration, profile) is the expected one. Without them, a wrong environment gets mistaken for a defect in the code — the most expensive class of error there is, because every attempt seems to fail for a different reason. It is the typical case of the premise: an automatic check in place of a rule to remember.

*Examples.* Web service: the listening server was started from this folder, `dist/` is newer than `src/`, `.env` points to the test environment. CLI: the binary in `PATH` is the one just compiled and not a previously installed version. Game engine: the project open in the editor is this copy, compilation has finished, the scene is the expected one. Ready-made skeleton: `../assets/preflight-skeleton.sh`. Start by warning and move to blocking after a period without false positives.

**P2 · Observe before changing.** For a defect visible only at run time, the **first** step is a snapshot of the state, with **zero changes**. No parameter is changed in the first round. Facts that can only be verified at run time must be marked in the knowledge base, and the marker must be **blocking**, not informative.

*Examples.* A button that sometimes doesn't respond, only in production: first the logs of that request and the state of the session, then the timeout. A CLI that exits with code 1 only on the build machine: first a run with the detailed log and the environment variables printed, then the code.

**P3 · Authoritative source for logs.** Read the log file written by the process, filtered by the project's prefix and by time window. The handy tool is still allowed **only as confirmation**: when it is blind it returns empty, and empty doesn't mean "no errors". In short: a single source of truth, the others confirm.

**P4 · Canonical form for fragile tools.** A single invocation template that embeds all the known workarounds (forbidden constructs, necessary aliases, version not to exceed, retry after a reload). It is invoked only that way. The problem is never the fragility in itself — it's that the workaround gets **rediscovered** instead of applied by default.

**P5 · Internal documentation first, then people.** Before drafting any request: a text search in the specs. In one of the author's observations, **11 findings out of 13** had their answer in the documentation, and the emails had already been written. Explicit expiry on drafts: not sent within N days → reassess it or throw it away. A draft standing still isn't work in progress, it's lost work — and sometimes it expires before it can be delivered.

## Tokens and context

**P6 · Budget for the hot path.** Set a cap in characters on what is read **every** session, and respect it by construction: the volatile state file must be split into **NOW** (current task, blockers, traps — small, hot) and **REFERENCE** (closed blocks — cold, on demand). It is layered context: a little and always, the rest on request. The tool's official caps for the files read every session → `harness.md`.

**P7 · Append-only history: searched, not read.** The chronological log never enters the reading path: targeted search by identifier. The rule must be written **where it is always read**, not in the file it governs — otherwise nobody sees it.

**P8 · Fixed startup cost.** What is loaded every session must be measured as **size × number of sessions** and reduced to the useful minimum. A body of instructions that only the **first** session needs (setup, discovery, bootstrap) must not be loaded in the following ones: it should be invoked explicitly when needed. On the measured project this item alone was worth ~400,000 tokens of **estimated weight**. A large skill keeps weighing after it has finished: what happens after a compaction → `harness.md`.

**P9 · Targeted reads, once only.** On files already covered by the map, read targeted ranges instead of the whole file; read before changing, once only. Every defensive re-read is context paid for twice.

**P10 · Preventive cleanup, not after the fact.** Size thresholds checked automatically **at the start** of the session, not at the end: at the end of the session the warning arrives when the bloated files have already been read all session long — cost paid, context full, which is when pruning costs the most. A low threshold with frequent pruning beats one big pruning once the damage is done. But the check **warns and asks**: if the moment is wrong (refactoring open, urgency), the pruning is postponed — a guard that prunes on its own initiative hijacks the session.

## Quality

**P11 · Fix it in the same pass you discover it.** When you understand a **class** of defect, either do the pass over all occurrences right away, or open a tracked task. A count of remaining occurrences inside a document isn't a plan: the gotcha stays latent and comes back.

**P12 · Persistent memory hygiene.** One memory file = **one fact**, with its why and how to apply it. It is not the place for project state: state duplicates the knowledge base, diverges and silently ages. The memory index is in context every session and has a cap beyond which it isn't loaded → `harness.md`. Stable, bulky technical references belong in the project map.

## On deferred verification

Piling up work that is written and never run has a real cost: in one case observed by the author, five batches in a row with green tests but never really tried concentrated all the verification in a single session, on the worst day.

**But the rule "at most one unverified block in the queue" is not recommended as a block.** In many workflows it is legitimate to write several pieces before being able to try them, and a rule you already know you'll have to bypass trains the habit of bypassing — weakening P1 and P2 too, which must hold. If needed, the right form is an **informative counter at the end of the session**, never a ban.
