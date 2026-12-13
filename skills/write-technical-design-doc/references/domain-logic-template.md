# Domain logic: <the change in a few words>

part of: [design](../technical-design.md)

`+` added (green) · `~` changed (yellow) · `-` removed (red) · `...` unchanged

<one sentence: what these rules protect>

## Rules

<grouped under a short `###` heading when there are more than about 6>

- `+` **R1. <What is always true, or never allowed, as a full sentence.>** <Why, and the exception if there is one; for a changed rule, what it was.>
- `-` **R2. <A rule that no longer holds.>** <What replaces it.>

## Logic

### <A decision or calculation, e.g. "What happens when a delivery fails">

<only for logic with branches or steps that one rule can't state>

1. If <condition>, <outcome>.
2. Otherwise, <outcome>.

<with three or more branches, draw it instead of listing it, and add below only what the drawing can't say>

```mermaid
flowchart TD
  A{"<first question>"} -->|yes| B["<outcome>"]
  A -->|no| C{"<next question>"}
  C -->|yes| D["<outcome>"]
  C -->|no| E["<outcome>"]
  classDef added fill:#2ea04333,stroke:#2ea043
  classDef changed fill:#d2992233,stroke:#d29922
  classDef removed fill:#f8514933,stroke:#f85149
  class C,D,E added
```

Example: <real values in → result out>

## Validation and permissions

| Who or what | Must | Otherwise |
|---|---|---|
| <input, field, or role> | <condition> | <what they get back> |

## Settings

<the only place defaults are given>

| | Setting | Default | Set per | What it means in practice |
|---|---|---|---|---|
| `~` | <plain name> | <value> | <user, tenant, instance…> | <the effect someone notices> |

## Sources

- R<n>: product | technical, "<the entry's heading in `.context/decisions/`>"
- <a claim about today's code>: `path:line`
