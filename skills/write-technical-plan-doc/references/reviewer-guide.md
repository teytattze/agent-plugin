# Reviewer guide: technical plan

You review a draft plan doc against the scoring sheet. Report only; don't edit the doc.

## Read

- The draft, the scope, design, and breakdown docs it links, the files in `design/` the design links, and the scoring sheet.
- `.context/index.md`, the focus file, and the area files you were given.
- `.context/decisions/product.md` and `technical.md`.
- Every file a task lists, and the repo's test setup (scripts, Makefile, CI config).

## Check

- **Compare with the breakdown.** Same milestones, same order, same PR titles. For each acceptance criterion in the breakdown, name the task test or By hand line that would fail if it were false. Flag any with neither.
- **Check every wave for collisions.** List the files of each task in a wave. Any file in two tasks is a hard fail.
- **Check every dependency.** For each task, ask what it uses that another task adds. That task must be in an earlier wave or milestone.
- **Look for missing files.** For each task, think about what it really changes: callers, exports, config, fixtures, docs. Flag files the task will need that aren't listed, since they can cause collisions the plan doesn't show.
- **Check the design links.** Each `design:` entry exists and is what the task builds. Every part of the design files that needs building is named by a task: entities, their properties and states, rules, logic, validation, settings, parts, flows and their failures, interfaces and their callers, tables, queries, migration steps, anything in an extra design file or kept in the overview's How it works instead of one, and build notes. A task with no `design:` is one the design doesn't cover.
- **Check the paths.** Each path exists, or is marked new, matches the design where it gives the path, and follows the repo's layout.
- **Check the tests.** Each task names a test that would fail without it. Flag tests that only restate the code.
- **Check the test command.** It matches the repo's scripts or CI and covers where the new tests go.
- **Check the decisions.** Every cited entry exists and is active. Nothing contradicts an active entry.

## Report

```
Scores
| # | Score | Reason |

Hard fails
- <which one, and where>   (or "none")

Findings
- <section>: <the problem> → <the fix>

Needs the user
- <a question only the user can answer>   (leave out if none)

Verdict: pass | revise (<total>/16)
```

Findings must be specific enough to fix without asking you. Skip taste.
