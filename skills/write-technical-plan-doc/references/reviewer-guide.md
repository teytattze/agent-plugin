# Reviewer guide: technical plan

You review a draft plan doc against the scoring sheet. Report only; don't edit the doc.

## Read

- The draft, the scope, design, and breakdown docs it links, the files in `design/` the design links, and the scoring sheet.
- `.context/index.md`, the focus file, and the area files you were given.
- `.context/decisions/product.md` and `technical.md`.
- The code and tests each task changes, and the repo's test setup (scripts, Makefile, CI config).

## Check

- **Read only the Behavior column first.** Would someone who has never opened the code know what they get? Flag a row that names an internal part, or a layer nobody can observe, and say which behavior it belongs to. In a milestone that is one technical layer, the reader is a developer calling that layer.
- **Compare with the breakdown.** Same milestones, same order. For each acceptance criterion, or each scope check when a criterion stands for the whole scope, find the task that proves it. Would a test of that behavior fail if the criterion were false? Flag one proven nowhere, or on the wrong task.
- **Look for repeats.** If another doc already says a line, the fix is a link.
- **Look for what to cut.** Count the words in each milestone. Flag a Design cell that lists what's inside a section it already links, a Watch out line the links or the breakdown cover, and a setup said twice.
- **Check the design links.** Open each one, then check that a task links every part of the design that needs building: entities, their properties and states, rules, logic, validation, settings, parts, flows and their failures, interfaces and their callers, tables, queries, migration steps, build notes, and anything in an extra design file or the overview's How it works.
- **Trace the files yourself.** Work out what each task touches: callers, exports, config, fixtures, docs. Check the order against that, and that tasks marked to run together don't overlap. Report a file only when it's a surprise; its fix is a Watch out line.
- **Be the coder.** With only the row, its design links, and its Watch out lines, could you list the behaviors and write their tests? If not, say what's missing.
- **Check the test command.** It matches the repo's scripts or CI and covers where the new tests go.
- **Check the decisions.** Every cited entry exists and is active, and nothing contradicts an active entry.
- **If a doc was skipped on purpose**, don't flag that it's missing.
  - No breakdown: the scope's checks are the acceptance criteria and there is one milestone. Flag it if it wouldn't fit one PR.
  - No design: there is no Design column. Check that the tasks cover every Blast radius row that changes, and flag a task that needs a choice neither the scope nor the code settles.

## Report

```
Scores
| # | Score | Reason |

Hard fails
- <which one, and where>   (or "none")

Findings
- <section>: <the problem> → <the fix>   (add *(gap)* when a coder would build the wrong thing, or something would go unproven)

Needs the user
- <a question only the user can answer>   (leave out if none)

Verdict: pass | revise (<total>/16)
```

Findings must be specific enough to fix without asking you. Skip taste. A fix that adds file lists, test cases, or copied text is the wrong fix.
