# Failures

- Return business outcomes, such as a declined card. Throw everything else: bugs, timeouts, and outages.
- Return a failure as a code plus a message ready to show.

  ```ts
  return { ok: false, error: "card_declined", message: "Your card was declined." };
  ```

- Stop at the first failure, including when validating input.
- Pass a failure along with a guard after each step, not a chain of results.

  ```ts
  const order = parseOrder(input);
  if (!order.ok) return order;
  const priced = applyDiscounts(order.value);
  if (!priced.ok) return priced;

  return createReceipt(priced.value);
  ```

- Name a lookup by what it does when nothing is found: `findUser` returns `undefined`, `getUser` throws.
- Catch a library's exceptions in a thin wrapper around it, so nothing else sees them.
- In a batch, let an error that would throw for one item stop the whole batch. Catch it per item only when the request says the batch must not throw.
- Make a batch function's name or return type say what happens when one item fails.
