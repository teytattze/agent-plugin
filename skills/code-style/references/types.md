# Types

- Make invalid states impossible to represent. Model an entity's stages as one union with a status.

  ```ts
  type Order =
    | { status: "draft"; items: Item[] }
    | { status: "paid"; items: Item[]; paidAt: Date };

  function ship(order: Extract<Order, { status: "paid" }>): Shipment { ... }
  ```

- Use domain types where a mix-up is likely and costly, such as IDs, money, and units. Use primitives elsewhere.
- Write the return type of every named function.
- Validate once at the boundary, then trust the types. Give validated data its own type, so the type proves the check happened.

  ```ts
  function parseEmail(input: string): ParseResult<Email> { ... }
  function sendInvite(to: Email): Promise<void> { ... }
  ```

- Cast only at a boundary where you control both sides, or inside the function that creates a domain type, such as `toCents`. Parse everything else.
- Pass the values when a function needs only one or two: `shippingLabel(address, recipient)`. Pass the entity when the function is about the entity itself: `cartTotal(cart)`.
- Derive a type from the data it mirrors, where the language allows it: `type Plan = keyof typeof PLANS`.
