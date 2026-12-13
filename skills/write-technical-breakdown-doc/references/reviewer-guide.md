# Reviewer guide: technical breakdown

You review a draft breakdown doc against the scoring sheet. Report only; don't edit the doc.

## Read

- The draft, the scope and design docs it needs, the files in `design/` the design links, and the scoring sheet.
- `.context/index.md`, the focus file, and the area files you were given.
- `.context/decisions/product.md` and `technical.md`.
- The code areas each milestone's Changes names.

## Check

- **Imagine each PR merged alone.** After M1 only, then M1 and M2, and so on: does the main branch still build and work? Does a user see anything half-done?
- **Ask what a reviewer would click.** For each milestone, could you check its Verify without reading the code? If it's only "tests pass", is there a test that shows the behavior?
- **Spot layers.** Flag a milestone whose Delivers names a part of the system instead of a behavior.
- **Trace coverage both ways.** Every numbered scope check lands in a milestone, and every milestone serves at least one.
- **Check what the design handed over.** The order follows its Rollout, and each question under For the breakdown is settled or under Open questions.
- **Check the dependencies.** Each "Depends on" is real (it uses something the earlier milestone adds) and none is missing.
- **Gauge the size.** Flag a milestone that touches many areas or would be a PR too big to review in one sitting, and say where to split it.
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
