---
name: code-style
description: The user's personal code style, with rules and examples for functions, data, types, dependencies, SOLID principles, control flow, failures, naming, comments, tests, and language idioms. Use whenever writing, changing, or refactoring code in any language, when reviewing code for style, or when asked how the user likes code written.
---

# Code style

This file is the index. The rules live in `references/`, one file per topic.

## How to use it

1. Read the references that match the code you're about to write or review. For a whole feature, that's usually most of them. Don't work from the summaries below: they leave out the exceptions.
2. For any language other than TypeScript, also read [languages.md](references/languages.md) first. It says when the language's idiom wins.
3. Before finishing, check your code against each reference you read.

The repo's own written rules win over these. Apply the style to code you write or change, and leave the rest alone.

## Index

| Reference | Read it when you | In short |
|---|---|---|
| [functions.md](references/functions.md) | write, split, or share a function | Split by job, not length. Compose the steps in the main function. Business functions call shared ones, never the reverse. |
| [data.md](references/data.md) | branch on a kind of thing, or shape data | Move complexity into data. Keep data plain and logic in functions. |
| [types.md](references/types.md) | declare a type or a signature | Make invalid states impossible. Validate once, and let the type prove it. |
| [dependencies.md](references/dependencies.md) | use a database, clock, API client, config, or cache | Bind dependencies at startup. Keep decisions pure. |
| [solid.md](references/solid.md) | design a module, class, or interface, or add a case to one | One reason to change, small interfaces, swappable implementations. No abstraction before a second case. |
| [control-flow.md](references/control-flow.md) | write conditions, or work through a list | Guard clauses first. Chains, not loops. |
| [failures.md](references/failures.md) | handle something that can go wrong | Return business outcomes, throw everything else. |
| [naming.md](references/naming.md) | name anything, or want to write a comment | Short but accurate names. No comments. |
| [tests.md](references/tests.md) | write or change a test | Black box, through the public entrypoint. |
| [languages.md](references/languages.md) | write anything but TypeScript | The idiom wins, except on comments. |
