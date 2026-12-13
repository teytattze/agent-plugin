# Plan: <the request in one line>

plan: `<slug>` · status: draft | approved · updated: <YYYY-MM-DD>
needs: [scope](technical-scope.md) · [design](technical-design.md) · [breakdown](technical-breakdown.md)

## Test command

- Each task: `<command>`
- Before each PR: `<command>` <leave out if it's the same>

## M1: <its title in the breakdown>

PR and acceptance criteria: [breakdown M1](technical-breakdown.md)

| Task | Type | Behavior | Proves | Design |
|---|---|---|---|---|
| T1 | refactor | <what gets simpler or moves, and what stays the same, in plain words> | AC1 | [Fit](technical-design.md) |
| T2 | feature | <what is true when it's done> | AC2, AC3 | [R1–R2](design/domain-logic.md), [failures 1.2](design/data-flow.md) |
| T3, with T2 | feature | <what is true when it's done> | AC4 | [orders](design/database-schema.md) |
| T4 | cleanup | <what's gone, or what the docs now say> | AC5 | |

<tasks run top to bottom, numbered through the whole plan; "with T2" means it can run at the same time as T2; in a bigger set, each names the first>

**Watch out**

- T2: <something the coder can't learn from the behavior, the design, or a quick look at the code> — `path`

**By hand**

<only for what no task's test can show; leave out if none>

Setup: <what to start or create first; leave out if nothing special>

- AC6: <what to do> → <what you should see>

## Follow-ups

- <a bug or cleanup found on the way that the scope didn't ask for> — `path`

## Decisions

<only decisions first made in this doc>

- <decision> — product | technical: "<the entry's heading in `.context/decisions/`>"

## Open questions

- <anything still open, and who decides it>
