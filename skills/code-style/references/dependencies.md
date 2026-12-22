# Dependencies and state

- Pass in dependencies such as the database, clock, and API clients. Don't import them directly, except logging and metrics.
- Bind dependencies once at startup. Pass one on each call only when it isn't known until then.

  ```ts
  const refundOrder = createRefundOrder({ db, payments, clock });
  await refundOrder(orderId);
  ```

- Hide state that outlives a call, such as a cache, in a closure or a class, whichever suits the language.
- Take the whole client, not one parameter per operation.
- Give a pure function the time, not the clock: `isExpired(token, clock.now())`. Do the same for random values and generated IDs.
- Pass only the config values a function needs, not the whole config object.
- When a decision determines what to fetch next, default to small pure decisions with the I/O between them.

  ```ts
  if (!needsFraudCheck(order)) return approveRefund(order);
  const history = await fetchFraudHistory(order.customerId);

  return decideRefund(order, history);
  ```
