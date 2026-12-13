# Scoring sheet: technical plan

Score each criterion 0 (missing or wrong), 1 (partly), or 2 (fully).

**Pass**: no hard fail, no criterion at 0, and a total of at least 13 of 16.

## Hard fails

- Two tasks in the same wave that touch the same file.
- A task that needs a task in the same wave or a later one.
- A wave that mixes types, or a task with no type or more than one.
- A milestone from the breakdown that's missing, or out of order.
- No test command, or one that doesn't run.

## Criteria

| # | Criterion | 2 means |
|---|---|---|
| 1 | Docs | Links all three docs. Each summary agrees with its doc. |
| 2 | Matches the breakdown | One section per milestone, same order, same PR title. Every acceptance criterion has a test or a By hand line. |
| 3 | Tasks | Each has one type. A `fix` or `feature` task is one observable behavior, sized for one `implement` run; a `refactor` or `cleanup` task is one structural change, sized for one `refactor` move. Every task the design covers names the parts it builds. Together they deliver the milestone. |
| 4 | Waves | Tasks in a wave share one type, are independent, and touch different files. Waves run `refactor`, `fix`, `feature`, `cleanup` within a milestone. As few waves as the dependencies allow. |
| 5 | Files | Every path exists, or is marked new, matches the design where it gives the path, and follows the repo's layout. No file a task will clearly need is missing. |
| 6 | Tests | Every task names the test that proves it and where it goes. Existing helpers are reused. |
| 7 | Test command | Present, matches the repo's scripts or CI, and runs the suite the tasks add to. |
| 8 | Conventions | Plain English, short sentences, the template's headings in order, no filler, no empty sections, readable by someone who wasn't in the interview. |
