# Data

- Move complexity into data, so the logic that reads it stays simple. Use a table, a richer data shape, or a list of steps that a small runner executes.
- Replace a branch that maps a value to a value with a table once it has three or more cases.

  Yes, a new plan is a new row:

  ```ts
  const PLANS = {
    free: { seats: 1, support: "community" },
    team: { seats: 20, support: "email" },
    enterprise: { seats: Infinity, support: "phone" },
  };
  const canAddSeat = (account: Account): boolean => account.seatsUsed < PLANS[account.plan].seats;
  ```

  No, a new plan is a new branch in every function:

  ```ts
  function canAddSeat(account: Account): boolean {
    if (account.plan === "free") return account.seatsUsed < 1;
    if (account.plan === "team") return account.seatsUsed < 20;
    return true;
  }
  ```

- Put functions in a table when the cases calculate differently.

  ```ts
  const FEES = {
    card: (cents: Cents): Cents => toCents(Math.round(cents * 0.03) + 30),
    bank: (): Cents => toCents(80),
    cash: (): Cents => toCents(0),
  };
  ```

- Go back to branches when one case needs special treatment. Don't add a field that only one row uses.
- Use guard clauses for ranges, not ordered rows.
- Express rules as data with a small interpreter, unless that creates more edge cases or adds about 30 lines or more.

  ```ts
  const RULES = [{ field: "cents", op: ">", value: 50_000, then: "review" }];
  ```

- Derive a value each time you need it. Compute it once and carry it in the data only when the data is large (over 1,000 items) or the computation is heavy (such as O(n²)).
- Use plain data and functions, not objects that own behavior: `cartTotal(cart)`, not `cart.total()`. State that outlives a call is the exception.
- Mutate freely inside a function, but never its inputs.
