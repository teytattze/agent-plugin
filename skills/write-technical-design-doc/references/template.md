# Design: <the request in one line>

plan: `<slug>` · status: draft | approved · updated: <YYYY-MM-DD>
needs: [scope](technical-scope.md)

## Summary

<the approach in 2–4 lines>

## Current flow

<how it works today, step by step, each step with its `path`; leave out for something brand new>

## Fit

<what in the current structure blocks or bends the change, with its `path`, and the structure it needs instead; `Fits as is` if nothing>

## Data model

| Entity | Field | Type | Rule | New / changed |
|---|---|---|---|---|

<migrations or backfills, and what happens to existing data; leave out if none>

## Data flow

1. <trigger> — `path`
2. <step: what reads or writes what> — `path`
3. <result the user sees>

## Interfaces

- `<signature, endpoint, event, or command>` — new | changed: <contract, inputs, outputs, errors>. Callers: `path`, `path`

## Options considered

| Option | Pros | Cons | Verdict |
|---|---|---|---|

## Errors and edge cases

- <case> → <what happens>

## Testing

<what gets tested at which level, and the existing tests or helpers to reuse>

## Risks

- <what could break, and for whom>

## Decisions

- <decision> — product | technical: "<the entry's heading in `.context/decisions/`>"

## Open questions

- <anything still open, and who decides it>
