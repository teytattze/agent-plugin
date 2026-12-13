# Reviewer guide: technical scope

You review a draft scope doc against the scoring sheet. Report only; don't edit the doc.

## Read

- The draft, the template, and the scoring sheet.
- `.context/index.md`, the focus file, and the area files you were given.
- `.context/decisions/product.md` and `technical.md`.
- The code behind every path in Sources. Open each one.

## Check

- **Read only the text above In scope first, then stop.** Write down what ships, what the approver accepts, and what they must answer. Then read the rest. Anything there that would have changed your view belongs at the top.
- **Look for what to cut.** Count the words with `sed '/^## Sources/,$d' <doc> | wc -w` and compare with the limit you were given. List every fact stated twice (the Summary may preview In scope, a point may name an item's or exclusion's consequence, and an open question may name its check), every sentence the approver doesn't need, and every design detail. Say cut, merge, or leave to the design.
- **Look for what was dropped.** Compare the draft with this plan's active entries in `.context/decisions/`. Flag any deliverable, boundary, or limit it lost.
- **Try to break the boundaries.** Name things a user would expect that are in neither In nor Out of scope. Flag only what would change the approval.
- **Test each check.** Ask how you would carry it out. If you can't say, it fails, unless it's tagged *(open)* and listed under Open questions.
- **Match checks to promises.** Each item's checks prove its heading, and every promise in the Goal has a check or an open question.
- **Verify the code claims.** Open each path. Flag claims the code doesn't support, and claims about today's code that Sources doesn't cover.
- **Check that the user's answers work today.** Where a point or an Out item sends people to a workaround, find it in the code. If they can't do it in the product and the doc doesn't say so, it's a hard fail: a limit missing from What you're agreeing to.
- **Check the decisions.** Every choice the doc relies on has an active entry, cited or not. Nothing contradicts an active entry.
- **Look for design leaking in.** Flag table designs, file lists, steps, libraries, or wiring that say how it's built.

- **If no design follows, check that a coder could build from this doc.** Search the code for everything that reads, writes, stores, sends, or shows what changes, and compare it with Blast radius. Flag a place it misses, a claim that something keeps working when it doesn't, and one that could break with neither a check nor what must be released first. If a technical choice is left that the code doesn't settle, and a wrong answer would be costly or hard to undo, say under Needs the user that the change needs a design.

## Report

```
Scores
| # | Score | Reason |

Hard fails
- <which one, and where>   (or "none")

Findings
- <section>: <the problem> → <the fix>   (start with *(gap)* if the fix adds or changes a point, check, or boundary)

Left out
- <a gap that wouldn't change the approval, for the user to know about>   (leave out if none)

Needs the user
- <a question only the user can answer>   (leave out if none)

Verdict: pass | revise (<total>/16)
```

Findings must be specific enough to fix without asking you. A finding that adds text names what to cut to make room. Skip taste, but length, repetition, and buried risks are defects, not taste.

Sort each gap into one of three:

- **It would change the approval**: a hard fail, so say revise.
- **The doc would let a wrong build pass**: a finding marked *(gap)*. Examples are a promise with no check, a failure nobody checks for, a check that passes when the feature is broken, or a warning too vague to act on. The verdict can still be pass, but the writer fixes it and has the doc reviewed again.
- **Anything else**: Left out. Each *(gap)* costs another round, so don't mark one for an edge case the design can settle. When no design follows, nothing later will settle it: mark it *(gap)* if a coder could guess wrong.
