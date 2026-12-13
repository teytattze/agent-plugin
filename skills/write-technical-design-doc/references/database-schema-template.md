# Database schema: <the change in a few words>

part of: [design](../technical-design.md)

`+` added (green) · `~` changed (yellow) · `-` removed (red) · `...` unchanged

| Table | One row is | New / changed / removed |
|---|---|---|
| `<table>` | <an entity from the domain model> | new |

<columns every table gets from a repo rule, listed once here with their types and whether they can be null>

<how the tables relate, keys only; leave out for a single table>

```mermaid
erDiagram
  orders ||--o{ payments : "+order_id"
```

## `<table>`

<leave out Null or Default when it's the same in every row, and say it once>

| | Column | Type | Null | Default | Holds |
|---|---|---|---|---|---|
| `+` | `<column>` | <type> | no | — | <the property it stores, by name; for a purely technical column, what's in it; for a changed column, what it was> |
| | `...` | | | | |

- **Keys**: <primary, unique, foreign, with what a delete does; include what keeps an entity's "only one" true>
- **Writes**: <insert-only, or which columns each change of state sets and clears>

| Index | Serves |
|---|---|
| `<columns, and the condition if partial>` | <the query or rule it exists for> |

## Queries

<only a query that is hard to get right; state what it must return, its order, and its locking>

## Migration

1. <step, whether it's safe while the app runs, and how to undo it>

<what happens to existing data, and how tables grow or get cleaned up>

## Build notes

- **N1. <A trap in storage.>** <What to do, and what breaks otherwise.>

## Sources

- <table or column>: product | technical, "<the entry's heading in `.context/decisions/`>"
- <a claim about today's code>: `path:line`
