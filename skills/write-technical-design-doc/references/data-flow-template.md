# Data flow: <the change in a few words>

part of: [design](../technical-design.md)

`+` added (green) · `~` changed (yellow) · `-` removed (red) · `...` unchanged

## Parts

| Part | Job | New / changed / removed |
|---|---|---|
| **<Name>** | <what it does, one sentence> | new — `path` |

## <What starts it, e.g. "A customer places an order">

<one section per trigger; numbered steps when one or two parts act, a sequence diagram instead when three or more take turns. If part of it is the repo's normal path, such as how any request is handled, or a stretch this change doesn't touch, collapse it into one `...` step and list only what differs. When the domain logic lists the outcomes, end with "apply the outcome" and point there>

1. `+` **<Part>** <does one thing with one piece of data>.
2. **<Part>** <reads or writes what, where> (`<the method or endpoint it uses, name only>`).

```mermaid
sequenceDiagram
  autonumber
  participant A as <Part>
  participant B as <Part>
  A->>B: <an unchanged step> (<method>)
  rect rgba(46,160,67,0.15)
    A->>B: <an added step> (<method>)
    B-->>A: <what comes back>
  end
```

<below a diagram, only what it can't show>

**Ends with**: <what the user or the system sees>

**Today**: <how this flow works now, 1–3 steps, with `-` on each one that goes away; leave out if it's new>

## When something goes wrong

| At | What fails | What happens | What's left behind |
|---|---|---|---|
| <flow and step number> | <the failure> | <what the system does, and what the user sees> | <the state of the data, and how it recovers> |

## Build notes

- **N1. <A trap in this flow, e.g. ordering, locking, shutdown.>** <What to do, and what breaks otherwise.>

## Sources

- <step or failure>: product | technical, "<the entry's heading in `.context/decisions/`>"
- <a claim about today's code>: `path:line`
