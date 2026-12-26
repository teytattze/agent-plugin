# Scoring sheet: technical plan

Score each criterion 0 (missing or wrong), 1 (partly), or 2 (fully).

**Pass**: no hard fail, no criterion at 0, and a total of at least 13 of 16.

A criterion or hard fail about a doc that was skipped on purpose doesn't apply; score that criterion 2. With no breakdown, the acceptance criteria are the scope's checks, and the plan owns the PR title.

## Hard fails

- A breakdown milestone that's missing or out of order.
- An acceptance criterion with neither a task that proves it nor a By hand line.
- A design link that doesn't exist or isn't what the task builds, or a task the design covers with no link.
- Text copied from the scope, design, or breakdown: a PR title, a criterion, a rule, a default value, a doc summary. Milestone titles are fine, as is a behavior that names its criterion's outcome in its own words.
- A task that needs a later one, or code from a milestone the breakdown lets its own milestone start before.
- Tasks marked to run together that need each other or touch the same file.
- A task with no type or more than one, or types out of order within a milestone.
- No test command, or one that doesn't run.
- A skipped doc the change turns out to need: a breakdown for more than one PR, or a design for a choice neither the scope nor the code settles.

## Criteria

| # | Criterion | 2 means |
|---|---|---|
| 1 | Behavior | Each `fix` or `feature` row says what is true when it's done, for a user or a caller. A `refactor` or `cleanup` row says what changes and what stays the same. None names a class, method, file, or column, unless the reader types or reads it. |
| 2 | Tasks | Each `fix` or `feature` task can be observed on its own and fits one `implement` run; none is a layer that only a later task makes useful, unless the milestone itself is that layer. Each `refactor` or `cleanup` task fits one `implement` run too. Together they deliver the milestone. |
| 3 | Proof | Each criterion sits on the task whose test would fail if it were false, at the level the design's Testing gives. By hand holds only what no test can show, with steps someone can follow. |
| 4 | Design links | Every part of the design that needs building is linked by a task, failure cases too. |
| 5 | Order | Each task needs only earlier ones. Tasks that can safely run together are marked. |
| 6 | Watch out | Holds every trap a coder couldn't see coming, with paths that exist, and nothing they could work out. |
| 7 | Short | Within about 200 words a milestone, or 250 for one with more than about 6 criteria. Nothing repeats an upstream doc or another line of the plan. No file lists, test case lists, or step-by-step instructions. Each behavior is one or two short sentences, and each Design cell is a few short links. |
| 8 | Conventions | Plain English, the template's headings in order, no filler, no empty sections, readable by someone who wasn't in the interview. |
