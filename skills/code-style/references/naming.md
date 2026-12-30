# Names and comments

- Use short names and let context fill the gaps, but never at the cost of accuracy.
- Pick the shortest accurate verb. Only `find` and `get` have fixed meanings (see [failures.md](failures.md)).
- Name a function that calculates a value with a noun: `cartTotal(cart)`. Name a transformation or an action with a verb: `parseOrder(input)`, `saveCart(cart)`.
- Don't join two jobs with "or" or "and" in a function name. Split the function (see [functions.md](functions.md)), don't hide both jobs behind a vaguer name.
  - When it decides and then acts, return the decision as a value and pass that to the action. An enum or boolean parameter that picks the branch still leaves both jobs in one function.
  - When a function returns a status, let the caller switch on it. Don't wrap both in a `saveOrEnd`.
  - When the second part is just what the first one means, name the whole outcome: `settle`, not `saveSandboxAndStop`.
  - Name a failure handler after its event: `onResumeFailure`, not `resumeLaterOrTimeOut`.
  - The only exception is a name the library defines: `getOrDefault`, `orElseThrow`. Lookups and test helpers get no pass: `findPlan(strategy, revision)`, not `findOneByStrategyAndRevision`.

  Yes, the decision is a value and the action does one job:

  ```ts
  function endReason(run: Run, error: RunError, now: Date): RunError {
    return now >= run.deadline ? timedOutError : error;
  }

  await fail(run, endReason(run, error, now));
  ```

  No, one function decides and acts:

  ```ts
  async function failOrTimeOut(run: Run, error: RunError, now: Date): Promise<void> {
    if (now >= run.deadline) return timeOut(run);
    return fail(run, error);
  }
  ```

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
