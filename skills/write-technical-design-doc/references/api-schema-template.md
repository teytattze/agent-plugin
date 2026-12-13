# API schema: <the change in a few words>

part of: [design](../technical-design.md)

`+` added (green) · `~` changed (yellow) · `-` removed (red) · `...` unchanged

| Interface | Stands for | Used by | New / changed / removed |
|---|---|---|---|
| `<endpoint, event, command, or type>` | <the entity or part> | <who calls or implements it> | new |

## <Who uses it, e.g. "Public HTTP API", "Plugin authors", "Inside the orders module">

### `<METHOD /path>`

<what it does, one sentence; for a change, what's different>

Request:

| | Field | Type | Required | Meaning |
|---|---|---|---|---|
| `+` | `<field>` | <type> | <yes or no> | <what it's for, or the property it carries> |
| | `...` | | | |

Response `<status>`:

```json
<a realistic example>
```

| Error | When |
|---|---|
| `<status or code>` | <condition, or the rule it enforces, e.g. R3, admins only> |

### `<CodeInterface>`

<start a group of code interfaces with one short example that wires them together or calls them>

<one sentence on what it promises>

```<language>
<signatures, with every field's type, and errors as comments beside them; default values stay in Settings>
```

<for an existing interface, a diff instead>

```diff
  interface <Name> {
    ...
-   <old signature>
+   <new signature>
  }
```

- **Default**: `<implementation>`, and how it's wired in
- **Promises**: <what callers can rely on that the signature doesn't show>

## Config keys

| Key | Type | Setting |
|---|---|---|
| `<key or variable>` | <type> | <its plain name in domain logic> |

## Compatibility

<what breaks for existing callers, and how they move; every caller, tests too, with callers that need the same edit in one row; leave out if every interface is new>

| Changed interface | Caller | What it must do |
|---|---|---|
| `<name>` | `path:line`, `path:line` | <the edit> |

## Build notes

- **N1. <A trap in these interfaces.>** <What to do, and what breaks otherwise.>

## Sources

- <interface>: product | technical, "<the entry's heading in `.context/decisions/`>"
- <a claim about today's code>: `path:line`
