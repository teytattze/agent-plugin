# Domain model: <the change in a few words>

part of: [design](../technical-design.md)

`+` added (green) · `~` changed (yellow) · `-` removed (red) · `...` unchanged

<one sentence: what these entities are for>

## Entities

<every new or changed entity, value object, and enum, with its added, changed, and removed properties in domain types, and any untouched one it relates to. A class, type, or interface that only carries data across a boundary belongs to the API schema>

```mermaid
classDiagram
  class Order {
    <<changed entity>>
    ...
    ~OrderStatus status
    +Instant paidAt
    -boolean isPaid
  }
  class Payment {
    <<new entity>>
    +PaymentId id
    +Money amount
  }
  class Customer {
    <<entity>>
    ...
  }
  Customer "1" --> "0..*" Order : places
  Order "1" --> "0..*" Payment : +is paid by
  style Order fill:#d2992233,stroke:#d29922
  style Payment fill:#2ea04333,stroke:#2ea043
```

| Entity | What it is | In code | New / changed / removed |
|---|---|---|---|
| **<Name>** | <one or two plain sentences> | `<class, type, or interface>`, or <none: where its data lives instead> | new, changed, or removed |

## <Entity>

<one section per new or changed entity, value object, or enum>

| | Property | Meaning |
|---|---|---|
| `+` | `<name>` | <what it says in business words, its allowed values, and when it's empty> |
| `~` | `<name>` | <what it means now; what it was> |
| `-` | `<name>` | <what replaces it, and what happens to its data> |
| | `...` | |

- **Identity**: <what makes two of them the same one; leave out for a value object>
- **Changes**: <who can change it and when, or "never, once created">

### States

<only for an entity with three or more states; put two on one line under Changes>

```mermaid
stateDiagram-v2
  [*] --> Draft
  Draft --> Sent: the owner sends it
  Sent --> [*]
  classDef added fill:#2ea04333,stroke:#2ea043
  class Sent added
```

| State | Means | Stored as |
|---|---|---|
| <state> | <what is true in it> | <the property values that show it> |

## Sources

- <entity, property, or state>: product | technical, "<the entry's heading in `.context/decisions/`>"
- <a claim about today's code>: `path:line`
