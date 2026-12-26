# Reviewer guide: technical breakdown

You review a draft breakdown doc against the scoring sheet. Report only; don't edit the doc.

## Read

- The draft, the scope and design docs it needs, the files in `design/` the design links, and the scoring sheet.
- `.context/index.md`, the focus file, and the area files you were given.
- `.context/decisions/product.md` and `technical.md`.
- The code areas each milestone's Changes names.

## Check

- **Imagine each PR merged alone.** After M1, then M1 and M2, and so on: does the main branch still build and work? Does a user see anything half-done?
- **Judge each acceptance criterion.** Could someone who has never opened the code say yes or no?
  - Flag one that names a test or an internal part, has no outcome, holds two outcomes that could differ, repeats another line, or is a detail that person wouldn't notice.
  - Open the scope check or design part it names. Flag one that promises more or less, or that the design's failure cases or Leaves behind contradict.
  - Ask what could be broken while every criterion still passes.
- **Check the split.** By technical layer usually suits a new feature, by domain an existing one. Flag a split that doesn't fit the change or isn't explained under Order, and a Delivers that only names a part ("add the models") instead of what its callers or users can now do. In a layer split, flag an open question about any layer that isn't marked to settle before M1.
- **Trace coverage both ways.** Criteria meet every numbered scope check, the parts of a split check add up to the whole, and every milestone except a `refactor` one meets at least one check.
- **Check what the design handed over.** The order follows its Rollout, and each question under For the breakdown is settled or under Open questions.
- **Check the dependencies.** None is missing, and each is real: the milestone uses something the earlier one adds. Flag one that's only a preferred order.
- **Check when each can start.** If one starts before another merges, open the code both change: it must be different code, and the design must already fix anything it uses from the other. Flag one that waits but would be missing nothing if it started now.
- **Gauge the size.** Flag a milestone that touches many areas or is too big to review in one sitting, and say where to split it.
- **Check the decisions.** Every cited entry exists and is active, and nothing contradicts an active entry.
- **If the design was skipped on purpose**, don't flag that it's missing. Use the scope, its Blast radius, and the pattern Changes names instead. Flag a milestone that needs a choice neither the scope nor the code settles: the change needs a design.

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
