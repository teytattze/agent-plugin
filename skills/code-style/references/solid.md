# SOLID

Apply these to functions and modules first, and to classes where the language or repo uses them. They don't call for more classes, layers, or interfaces: add an abstraction when a second case exists, not in case one appears.

- **Single responsibility**: give a module one reason to change. Pricing rules and receipt layout change for different reasons, so keep them apart. Split by reason, never by length.
- **Open/closed**: add a case by adding a row or a function, not by editing every function that handles the cases. [data.md](data.md) shows the table, and says when branches are better.
- **Liskov substitution**: every implementation keeps the whole contract: it accepts the same inputs, returns the same outcomes, and fails the same way. If one can't, give it a different type.

  Yes, only stores that can write have `save`:

  ```ts
  type OrderReader = { find: (id: OrderId) => Promise<Order | undefined> };
  type OrderStore = OrderReader & { save: (order: Order) => Promise<void> };
  ```

  No, a caller holding an `OrderStore` can't trust it:

  ```ts
  const archiveStore: OrderStore = {
    find: findArchived,
    save: () => { throw new Error("Archive is read-only"); },
  };
  ```

- **Interface segregation**: keep the interfaces you define small, so no caller depends on operations it has no use for. A function that only reads takes `OrderReader`, not `OrderStore`. Still pass a client as one object, not one parameter per operation.
- **Dependency inversion**: business logic doesn't import a database or vendor SDK. It takes the dependency as a parameter, bound at startup as in [dependencies.md](dependencies.md). When a vendor's types would spread into business logic, define the type the logic needs and adapt the vendor to it at the edge.
