# Breakdown: <the request in one line>

plan: `<slug>` · status: draft | approved · updated: <YYYY-MM-DD>
needs: [scope](technical-scope.md) · [design](technical-design.md)

## Milestones

| # | Delivers | Depends on | Can start | PR |
|---|---|---|---|---|
| M1 | <behavior someone can check> | — | now | `<type>: <conventional commit title>` |
| M2 | <…> | M1 | now, merges after M1 \| after M1 merges | `<…>` |

**Every milestone**: <scope checks that apply to every PR, such as a green build, with their numbers; leave out if none>

### M1: <behavior someone can check>

- **Acceptance criteria**:
  - AC1: <one outcome that is true once this merges, with any limit on it> (<the scope check it meets, e.g. 1.2, or "part of 1.2" if a later milestone finishes it; or the design part, e.g. R5, if the scope has none>)
- **Changes**: <the design parts, e.g. R1–R3 or a table, and the code areas it touches; with no design, the pattern to follow> — `path`
- **Depends on**: none | M<n>
- **Leaves behind**: <flags, stubs, or limits users will notice; leave out if none>

## Order

<why this order, why each milestone that waits has to, and the reason for any preferred order that isn't a dependency>

## Not covered

<scope checks no milestone delivers, by number, and why; leave out if none>

## Risks

- <what could go wrong between milestones, e.g. a half-shipped migration>

## Decisions

- <decision> — product | technical: "<the entry's heading in `.context/decisions/`>"

## Open questions

- <anything still open, and who decides it>
