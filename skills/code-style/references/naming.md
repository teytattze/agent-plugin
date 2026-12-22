# Names and comments

- Use short names and let context fill the gaps, but never at the cost of accuracy.
- Pick the shortest accurate verb. Only `find` and `get` have fixed meanings (see [failures.md](failures.md)).
- Name a function that calculates a value with a noun: `cartTotal(cart)`. Name a transformation or an action with a verb: `parseOrder(input)`, `saveCart(cart)`.
- Put the unit in the name: `timeoutMs`, not `timeout`.
- Prefix booleans: `isActive`, `hasAccess`, `canRefund`.
- Use full words for lambda parameters: `user => user.active`, not `u => u.active`.
- Give a value a new name when its state changes. Don't reassign the old one.

  ```ts
  const order = parseOrder(input);
  const pricedOrder = applyDiscounts(order);
  ```

- Never write comments, not even for links or public API docs. Rename or restructure instead.
- Put a fact the code can't show in a name, a test, or the commit message.
