# Plan: <the request in one line>

plan: `<slug>` · status: draft | approved · updated: <YYYY-MM-DD>

## Docs

- [Scope](technical-scope.md): <the goal and the boundary, 1–2 lines>
- [Design](technical-design.md): <the approach, 1–2 lines>
- [Breakdown](technical-breakdown.md): <n> milestones, one PR each

## Test command

`<command>`

## M1: <behavior someone can check>

PR: `<type>: <title, as in the breakdown>`

### Wave 1: refactor

- **T1** <one structural change> — design: `technical-design.md` Fit — files: `path`, `path` (new) — test: <the tests that pin the behavior, and their file>

### Wave 2: feature

- **T2** <one behavior> — needs: T1 — design: `domain-logic.md` R1–R2, `data-flow.md` N1 — files: `path` — test: <the test that proves it, and its file>
- **T3** <one behavior> — design: <…> — files: `path` — test: <…>

### By hand

<only for acceptance criteria no task's test proves; leave out if none>

Setup: <what to start or create first; leave out if nothing special>

- <scope check or design part>: <what to set up and do> → <what you should see>

## Risks

- <what could go wrong while running this, e.g. a task that may touch more files than listed>

## Follow-ups

- <a bug or cleanup found on the way that the scope didn't ask for> — `path`

## Decisions

- <decision> — product | technical: "<the entry's heading in `.context/decisions/`>"

## Open questions

- <anything still open, and who decides it>
