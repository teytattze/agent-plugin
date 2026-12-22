# Languages

- When a rule here fights the language's idiom, follow the idiom: `cart.total()` in Rust, loops in Go, a loop around `try` in Python. Comments are the exception: never write them, in any language.
- Report failures the language's way: `Result` in Rust, error values in Go, exceptions in Python, including for business outcomes. In Java, return business outcomes as sealed results and throw the rest.
- In class-based languages such as Java, use immutable records with pure methods: `cart.total()`. Move a method into a static function when it deserves a split (see [functions.md](functions.md)).
- Without union types, model states as a sealed interface with one type per state.

  ```go
  type Load interface{ isLoad() }
  type Done struct{ Data Data }
  type Failed struct{ Err error }
  ```

- In Python, split a comprehension with more than one condition into named steps.
