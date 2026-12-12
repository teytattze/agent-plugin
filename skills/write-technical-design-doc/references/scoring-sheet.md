# Scoring sheet: technical design

Score each criterion 0 (missing or wrong), 1 (partly), or 2 (fully). A doc that says `No design changes` is scored on 1, 2, 8, and 9 only, and passes at 7 of 8.

**Pass**: no hard fail, no criterion at 0, and a total of at least 15 of 18.

## Hard fails

- An In scope item or check from the scope doc that needs a data, flow, or interface change the design doesn't cover.
- A claim about the code that the code contradicts.
- A changed interface that doesn't list its callers.
- An unresolved choice inside the design body instead of under Open questions.

## Criteria

| # | Criterion | 2 means |
|---|---|---|
| 1 | Summary | States the approach in 2–4 lines a newcomer can follow. |
| 2 | Matches the scope | Covers every In scope item and check that needs design, settles or carries over each question under For the design doc, and adds nothing that's Out of scope. |
| 3 | Data model | Every new or changed entity has its fields, types, and rules. Migration of existing data is covered. |
| 4 | Data flow | Goes from trigger to result. Every step names its component and path. |
| 5 | Interfaces | Every new or changed boundary has its contract and its errors. |
| 6 | Options | Where a real choice existed, at least one alternative with why it lost. |
| 7 | Errors and edge cases | Failure points from the data flow each say what happens. |
| 8 | Grounded | Claims have paths and match the code. Reuses existing code and patterns, and cites them. |
| 9 | Conventions | Plain English, short sentences, the template's headings in order, no filler, no empty sections, readable by someone who wasn't in the interview. |
