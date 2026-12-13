# Scoring sheet: technical design

Score the overview and its design files together. Score each criterion 0 (missing or wrong), 1 (partly), or 2 (fully). A design that says `No design changes` is scored on 1, 2, 9, and 10 only, and passes at 7 of 8 with a 2 on criterion 10.

**Pass**: no hard fail, no criterion at 0, a 2 on criteria 3 and 10, and a total of at least 17 of 20. A criterion about a file that rightly doesn't exist scores 2.

## Hard fails

- An In scope item or check from the scope doc that needs a design change the design doesn't cover.
- An entity, rule, flow, interface, or table that changes, with no design file for it.
- Something else the change alters that none of the five files owns, dropped or squeezed in, with no logged decision on where it goes.
- A cost, risk, limit, or new way to fail that would change an approver's mind, found in a design file but not in the overview, under What you're agreeing to or Choices. Missing detail about a cost the overview does name isn't a hard fail.
- Two files, or two places in one, that contradict each other.
- An extra design file, or design kept in the overview instead of one, that leaves out something it should cover or that a coder would have to guess.
- A claim about the code that the code contradicts.
- A changed interface that doesn't list its callers.
- An unresolved choice in the body instead of under Open questions.

## Criteria

| # | Criterion | 2 means |
|---|---|---|
| 1 | Approvable from the overview | From `technical-design.md` alone, a newcomer can say what's being built, how it works, what they're accepting, and what they must answer, after one read. Each point holds one idea. |
| 2 | Matches the scope | Covers every In scope item and check that needs design, settles or carries over each question under For the design doc, and adds nothing that's Out of scope. Testing says how every check is proven. |
| 3 | One concept per file | Every fact is in the file that owns it, as the table in the skill says. Each is stated once; other places point to it by number, name, or link. |
| 4 | Domain model | Every new or changed entity is defined in business words, with its properties, their types and meaning, its relations, and its states if it has any. No property exists only in the API or database schema, unless it's purely technical. |
| 5 | Domain logic | Rules are numbered full sentences someone could test. Each one that says never, always, or only holds on every path in the data flow, or states its exception. Branching logic covers every branch. Defaults say what they mean in practice. |
| 6 | Data flow | Each trigger goes step by step to its result, one sentence or one diagram message per step. Each step that can fail says what happens and what's left behind. |
| 7 | API schema | Every new or changed interface that other code uses has its full shape, its errors, and what it promises, including a changed signature only its own module uses. Callers of changed ones are listed, tests too. A coder wouldn't have to guess a type or how a part is wired in. |
| 8 | Database schema | Every new or changed table has its columns, types, keys, and indexes, including the columns a repo rule adds. Existing data is covered. |
| 9 | Grounded | Claims about today's code have paths and match the code. Reuses existing code and patterns. Each choice shown has an honest alternative with why it lost, and no choice that's harder to undo is left out. |
| 10 | Short and clear | Each file is within its length limit, or a logged decision lets it run over. Terms are defined before they're used, and one thing has one name. The diagrams the skill calls for are there, are valid, and replace prose. Added, changed, and removed parts are marked, and untouched ones are collapsed into `...`. Plain English, short sentences, the template's headings in order, no empty sections, no filler. |
