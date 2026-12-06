# Scoring sheet: technical scope

Score each criterion 0 (missing or wrong), 1 (partly), or 2 (fully).

**Pass**: no hard fail, no criterion at 0, and a total of at least 13 of 16.

## Hard fails

- No Done when section, or none of its items can be checked.
- A claim about the code that the code contradicts.
- An in-scope item that contradicts an active entry in `.context/decisions/`.
- The Goal describes how it's built instead of what changes for the user.

## Criteria

| # | Criterion | 2 means |
|---|---|---|
| 1 | Problem | Says who has it and what happens today. |
| 2 | Goal | Says what changes for the user, in 1–3 lines, with no implementation. |
| 3 | Boundaries | In and Out of scope are specific. Every Out item says why. Nothing an obvious reader would ask about is in neither list. |
| 4 | Done when | Every item is an outcome someone else can check. Together they cover every In scope item. |
| 5 | Grounded | Current state matches the code. Every claim about the code has a path. |
| 6 | Decisions | Every answer the doc relies on is in `.context/decisions/` and cited. No open question hides in prose. |
| 7 | Stays at scope | No data model, file list, or implementation steps. Those belong to the design and breakdown. |
| 8 | Conventions | Plain English, short sentences, the template's headings in order, no filler, no empty sections, readable by someone who wasn't in the interview. |
