# Reviewer guide: technical breakdown

You review a draft breakdown doc against the scoring sheet. Report only; don't edit the doc.

## Read

- The draft, the scope and design docs it needs, the files in `design/` the design links, and the scoring sheet.
- `.context/index.md`, the focus file, and the area files you were given.
- `.context/decisions/product.md` and `technical.md`.
- The code areas each milestone's Changes names.

## Check

- **Imagine each PR merged alone.** After M1 only, then M1 and M2, and so on: does the main branch still build and work? Does a user see anything half-done?
- **Judge each acceptance criterion.** Could someone who has never opened the code say yes or no? Flag one that names a test or an internal part, is a topic with no outcome, holds two outcomes that could differ, repeats another line, or is a detail that person wouldn't notice. Open the scope check or design part it names, and flag one that promises more or less, or that the design's failure cases or Leaves behind contradict. Then ask what could be broken while every criterion still passes.
- **Spot layers.** Flag a milestone whose Delivers names a part of the system instead of a behavior.
- **Trace coverage both ways.** Every numbered scope check is met by a criterion, the parts of a split check add up to the whole, and every milestone except a `refactor` one meets at least one.
- **Check what the design handed over.** The order follows its Rollout, and each question under For the breakdown is settled or under Open questions.
- **Check the dependencies.** Each "Depends on" is real (it uses something the earlier milestone adds) and none is missing. Flag one that's only a preferred order.
- **Check when each can start.** For a milestone that starts before another merges, open the code both change: it must be different code, and anything it uses from the other must already be fixed by the design. For one that waits, ask what it would be missing if it started now. If nothing, it shouldn't wait.
- **Gauge the size.** Flag a milestone that touches many areas or would be a PR too big to review in one sitting, and say where to split it.
- **Check the decisions.** Every cited entry exists and is active. Nothing contradicts an active entry.

- **If the design was skipped on purpose**, don't flag that it's missing. Use the scope, its Blast radius, and the pattern Changes names in its place. Flag a milestone that needs a choice neither the scope nor the code settles: the change needs a design.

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
