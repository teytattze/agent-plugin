# Breakdown: <the request in one line>

plan: `<slug>` · status: draft | approved · updated: <YYYY-MM-DD>
needs: [scope](technical-scope.md) · [design](technical-design.md)

## Milestones

| # | Delivers | Depends on | PR |
|---|---|---|---|
| M1 | <behavior someone can check> | — | `<type>: <conventional commit title>` |

### M1: <behavior someone can check>

- **Covers**: <the scope checks this milestone delivers, by number with a few words, e.g. 1.1–1.2 saving events>
- **Changes**: <the design parts, e.g. R1–R3 or a table, and the code areas it touches> — `path`
- **Depends on**: none | M<n>
- **Verify**: <how a reviewer checks it works, by hand or by test, using the method each covered check is tagged with>
- **Leaves behind**: <flags, stubs, or limits users will notice; leave out if none>

## Order

<why this order, and which milestones could go in parallel>

## Not covered

<scope checks no milestone delivers, by number, and why; leave out if none>

## Risks

- <what could go wrong between milestones, e.g. a half-shipped migration>

## Decisions

- <decision> — product | technical: "<the entry's heading in `.context/decisions/`>"

## Open questions

- <anything still open, and who decides it>
