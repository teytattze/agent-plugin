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
Verify: <as in the breakdown>

### Wave 1

- **T1** <one behavior> — files: `path`, `path` (new) — test: <the test that proves it, and its file>
- **T2** <one behavior> — files: `path` — test: <…>

### Wave 2

- **T3** <one behavior> — needs: T1 — files: `path` — test: <…>

## Risks

- <what could go wrong while running this, e.g. a task that may touch more files than listed>

## Decisions

- <decision> — product | technical: "<the entry's heading in `.context/decisions/`>"

## Open questions

- <anything still open, and who decides it>
