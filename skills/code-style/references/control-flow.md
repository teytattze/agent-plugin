# Control flow

- Handle edge cases with guard clauses first, and put the happy path last.
- Use at most one ternary in an expression. Beyond that, use guard clauses in a function.
- Avoid loops. Use chains and compact expressions instead. A loop is fine inside a small shared helper, such as `mapConcurrent`, or where the language's idiom needs one.
- Run independent async work in parallel, with a limit when the list size is unknown. When order matters, use a shared helper instead of a loop.

  ```ts
  const profiles = await Promise.all(ids.map(loadProfile));
  const reports = await mapConcurrent(allIds, { limit: 5 }, loadReport);
  await forEachInOrder(customers, saveCustomer);
  ```

- Build one result from many items with a built-in helper if there is one, otherwise with `reduce`. Mutate the accumulator instead of copying it on every step.

  ```ts
  const stock = moves.reduce<Record<string, number>>((levels, move) => {
    levels[move.sku] = (levels[move.sku] ?? 0) + move.quantity;
    return levels;
  }, {});
  ```

- Find the first useful result with a chain, even if it runs every step. Stop early only when performance is an issue.
- Split one list into two outputs with two chains, one per output.
- Keep a single simple condition inline in a chain. Name anything longer with a local next to the chain.

  ```ts
  const isReadyToShip = (order: Order): boolean => order.paid && !order.shipped;
  const ids = orders.filter(isReadyToShip).map(order => order.id);
  ```

- Split a chain that is hard to follow into named intermediate values.

  ```ts
  const active = users.filter(isActive);
  const byTeam = Object.groupBy(active, user => user.team);
  ```
