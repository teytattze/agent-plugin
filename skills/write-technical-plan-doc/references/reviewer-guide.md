# Reviewer guide: technical plan

You review a draft plan doc against the scoring sheet. Report only; don't edit the doc.

## Read

- The draft, the scope, design, and breakdown docs it links, and the scoring sheet.
- `.context/index.md`, the focus file, and the area files you were given.
- `.context/decisions/product.md` and `technical.md`.
- Every file a task lists, and the repo's test setup (scripts, Makefile, CI config).

## Check

- **Compare with the breakdown.** Same milestones, same order, same PR titles and Verify lines.
- **Check every wave for collisions.** List the files of each task in a wave. Any file in two tasks is a hard fail.
- **Check every dependency.** For each task, ask what it uses that another task adds. That task must be in an earlier wave or milestone.
- **Look for missing files.** For each task, think about what it really changes: callers, exports, config, fixtures, docs. Flag files the task will need that aren't listed, since they can cause collisions the plan doesn't show.
- **Check the paths.** Each path exists, or is marked new and matches the design.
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
