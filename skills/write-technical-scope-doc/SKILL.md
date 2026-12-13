---
name: write-technical-scope-doc
description: Write the technical scope doc for a change: the problem, the goal, what's in and out, and how we'll know it's done. Interviews the user, researches the code, and loops a fresh reviewer over the draft before publishing to `.context/plans/`. Use when asked to scope a change or feature, decide what's in or out, or write a scope doc.
---

# Write technical scope doc

Write `.context/plans/<slug>/technical-scope.md`: what the change is for, what's in and out, and how we'll know it's done. It says what, not how. A person approves it, so they must be able to follow it in one read. The argument is the request.

## Before starting

- Run the `agent-plugin:gather-context` skill with the request as its focus, unless your caller says context is already gathered and names the focus file. `<slug>` is the focus file's slug.
- Read `.context/index.md`, the focus file, and the area files the request touches. Read the root `AGENTS.md` and any nested ones on the path.
- Read `.context/decisions/product.md` and `.context/decisions/technical.md` if they exist.
- If a doc or decision under `.context/` holds only a `remote:` link, it's published: read it from its page, and make any update there instead of in `.context/`, as Published docs in the `agent-plugin:gather-context` skill says.
- If `technical-scope.md` already exists, update it instead of starting over.
- Find out whether a design follows: your caller says, or the active entry ``Which docs does `<slug>` need?`` in `.context/decisions/technical.md` does. If neither does, assume one follows. If none follows, see No design.

## Steps

1. **Frame** (optional): if the request's goal or who it's for is unclear, ask 1–3 high-level questions. Skip when the request already says.
2. **Research**: read the code the request touches. Find what exists today, who uses it, and what limits the change. Use it to set the boundary; don't list it in the doc, because the design skill reads the code again.
3. **Deep dive**: interview the user (see Interview) on who has the problem, what's in and out, the edge cases users hit, what done looks like, and constraints such as compatibility, performance, or deadlines.
4. **Draft**: pick the word limit from the request (see Length), before you group anything into items. Then fill `references/template.md`. Write In scope and Out of scope first. Then pick the points for What you're agreeing to: go through every item, exclusion, and decision, and keep the ones an approver would object to or be surprised by. Write the Summary last. Then cut every fact stated twice, count the words, and cut until it fits.
5. **Review**: run the loop in Review.
6. **Publish**: write the doc with `status: draft`. Show its path, its Summary, What you're agreeing to, the questions under For you, and the lines no reviewer has read (see Review). Ask the user to answer those questions. Log each answer in `.context/decisions/`, update the doc to match, remove the question, and show the lines you changed, because no reviewer has read them. Then ask them to approve or change the doc. Set `status: approved` only when they approve and For you is empty. If you changed a doc that was already approved, set every later doc in `.context/plans/<slug>/` back to `status: draft`.

## No design

When no design follows, a coder builds straight from this doc, so it has to settle what a design would have:

- Leave out For the design doc. Settle each small technical question yourself: follow the pattern the code already has and log it with `by: default`.
- Product questions, such as whether it can be edited later or where it shows, still go to the interview, even when the pattern suggests an answer. A technical default users would notice, such as a length limit, is a check.
- If a technical question has no obvious answer in the code, and a wrong answer would be costly or hard to undo, the change needs a design after all. Stop and tell your caller, or the user if there is none, which question it is. If your caller says the user skipped the design knowing the risk, ask them the question instead, log the answer, and go on.
- Add the Blast radius section: everything that reads, writes, stores, sends, or shows what changes, and what happens to it. Search for each one; don't guess. Cover data that already exists and anything outside this codebase, such as another service or an export someone relies on.
  - Plain words, with each `path:line` in Sources. Group places that behave the same into one row, and put everything that stays the same in one row at the end. A new property affects whatever handles the thing it's added to.
  - A place that could break has a check in In scope, and the row gives its number. If what breaks it is release order, the row says what must go first instead.
  - A place whose only change is an In scope item needs no row.
  - It says what is affected, not how to build it. A cost the approver might object to goes under What you're agreeing to as well.

## Interview

- Draft 7–12 questions. Drop each one that an active entry in `.context/decisions/`, an upstream doc, or the code already answers, and use that answer; cite the entry in Sources only if it's behind a point under What you're agreeing to. If none are left, skip the interview.
- Ask a technical question only if the answer changes what ships or what's left out. Otherwise put it under Open questions, For the design doc.
- Tag each question product (what users see, scope, priorities) or technical (data, interfaces, libraries, patterns).
- Ask with the AskUserQuestion tool, up to 4 per call. Put your recommended answer first, marked (Recommended).
- Write each answer to `.context/decisions/product.md` or `technical.md` as soon as you get it, in the format the `agent-plugin:gather-context` skill gives. Log defaults you pick without asking too, with `by: default`.
- Check each answer against the code. If it relies on something people can't do in the product today, such as a button that doesn't exist, and this change doesn't add it, say so under What you're agreeing to. The user answered believing it works, so this can change their mind.
- If the code contradicts an active decision, ask again and mark the old entry superseded.

## Review

- Spawn a fresh sub-agent. Give it the draft's path, its word limit, the absolute paths of this skill's `references/template.md`, `references/scoring-sheet.md`, and `references/reviewer-guide.md`, the `.context/` files you read, and whether a design follows. Don't pass your reasoning.
- It returns scores, hard fails, and findings. Reviewers look for gaps, so each round pushes the doc to grow. Hold the limit: fix a finding by rewording, merging, or cutting, and pay for anything you add with a cut.
- Fix every finding marked *(gap)*, even when the verdict is pass: a missing check or warning belongs in the doc the user approves, not in a chat message they'll lose. Then spawn a new reviewer, because you changed what the doc says. Never reuse one.
- Stop when a reviewer passes the doc with no gaps, or after 3 rounds. If round 3 left hard fails or gaps, fix them: a known fault is worse than an unreviewed fix. Make no other change to what the doc says, because no reviewer will see it again. At Publish, quote each line you added or changed since the last review and say no reviewer has read it. Leave out cuts and rewording that keep the meaning.
- Items under Left out stay out of the doc. Log the default you chose and tell the user at Publish.
- A finding only the user can settle becomes a question, not a guess.

## Writing

- Plain English. Domain terms are fine; define one the first time a newcomer wouldn't know it.
- Short sentences, one idea each. Bullets and tables over paragraphs.
- The template's headings, in order. Leave out empty sections; never pad.
- **Length**: the approver reads all of it, so size it to the change, not to what you found. Pick one limit from the request before drafting, and keep it however the items end up grouped:
  - Small, limit 500: one change to one thing users already have, or one new thing in one place. A list inside it, such as several columns or rules, is still one change.
  - Large, limit 1,000: changes in several places users see, several ways to deliver it, or a request that leaves open what to build.
  - No design follows: add 100 to either limit, for Blast radius.
  - The limit is a ceiling, not a target. When you update a doc, size the whole change it describes, not the edit.
  - Count with `sed '/^## Sources/,$d' <doc> | wc -w`. The Summary is about 100 at most.
  - To fit, cut in this order: repetition, code detail, points that wouldn't change the approver's mind, checks that another check already covers. Never cut a deliverable, a boundary, the check for what happens when it fails, a Blast radius row for a place that could break, or a warning that someone could lose data or end up with wrong records. If it still doesn't fit, ask the user whether it's two changes.
- **Say each fact once.** The exceptions, without repeating detail: the Summary may preview In scope, a point may name an item's or exclusion's consequence, and an open question may name its check. A Blast radius row may name its check and the point it's behind.
- **What you're agreeing to**: up to 6 points, the one most likely to change the approver's mind first. Consequences, not features.
- **In scope**: 1–8 items, in the order things happen. The headings alone tell the whole scope. Each check adds to its heading. Once the doc is approved or a later doc uses it, numbers never change: new ones go at the end, and a removed one isn't reused.
- **Open questions** include every check tagged *(open)* and every promise in the Goal that no check covers. They go under For you unless a design follows and can settle them.
- Every claim about today's code has a `path` or `path:line` in Sources. No paths or citations above it. Name a class or file only when a check is about it.
- No filler, hedging, or restating the request.
- Write for someone who wasn't in the interview: say what was decided instead of "as discussed".

## Rules

- Don't edit code. Write only under `.context/` and to the pages of published docs, unless the user names another place.
