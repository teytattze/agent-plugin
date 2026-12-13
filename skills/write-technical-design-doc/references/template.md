# Design: <what will be different, in plain words>

plan: `<slug>` · status: draft | approved · updated: <YYYY-MM-DD>
needs: [scope](technical-scope.md)

## Summary

**Today.** <what happens now and what goes wrong, 1–2 short sentences>

**Approach.** <the idea, as you'd say it to someone outside the team, 1–2 sentences>

**Result.** <what is true afterwards; name every point below that limits it; for a refactor, what stays the same>

## How it works

<one picture of the whole change: trigger → steps → outcomes; for a refactor, before and after; for a small screen change with no file of its own, a line or two on what the user sees. For a screen with its own file, also say in 2–4 short lines what's on it. Leave out for a one-place change>

```mermaid
flowchart TD
  A["<what starts it>"] --> B["<what the system does>"]
  B -->|"<it works>"| C["<result>"]
  B -->|"<it fails>"| D["<result>"]
  classDef added fill:#2ea04333,stroke:#2ea043
  classDef changed fill:#d2992233,stroke:#d29922
  classDef removed fill:#f8514933,stroke:#f85149
  class B changed
  class D added
```

Green is new, yellow is changed, red is removed, and no color is unchanged.

## What you're agreeing to

- **P1. <A cost, risk, gap, or limit the approver might object to, as a full sentence.>** <What it means in practice, one short sentence, with a pointer to the detail, such as (R5).>

## Open questions

For you:

- <a question the approver must settle, with the answer you recommend>

For the breakdown:

- <a question about order, rollout, or size; leave out when no breakdown follows>

## Choices

| Question | Chosen | Instead of | Why, and what it costs |
|---|---|---|---|
| <the question, in plain words> | <the choice> | <the real alternative> | <why the alternative lost; what we give up> |

## Design files

| File | What it settles |
|---|---|
| [Domain model](design/domain-model.md) | <what this file settles for this change, in a few words> |
| [Domain logic](design/domain-logic.md) | <…> |
| [Data flow](design/data-flow.md) | <…> |
| [API schema](design/api-schema.md) | <…> |
| [Database schema](design/database-schema.md) | <…> |
| [<Extra file, if agreed>](design/<name>.md) | <…> |

Not changed: <the ones with no file, e.g. database schema>

## Fit

<leave out if it fits as is; otherwise one line each: the structure that blocks the change today, or that a refactor replaces → the structure it needs, with no behavior change — `path`>

## Rollout

- <what must go first, how it's switched on, how it's undone, and what old code does with values the new code stored; leave out if nothing special>

## Testing

| Scope check | Proven by |
|---|---|
| <the checks proven the same way, by number or in a few words> | <the level, such as unit test or by hand; what it has to show; the existing test or helper to build on> |

**Unproven**: <what none of these can show, and why that's acceptable>

<every Done when check is in one row; about 6 rows at most; no test cases or test names>

## Sources

- Scope: <check number> → <the rule, flow, or file that covers it>
- P<n>, or a choice: product | technical, "<the entry's heading in `.context/decisions/`>"
- <a claim above about today's code>: `path:line`
