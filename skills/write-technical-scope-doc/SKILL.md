---
name: write-technical-scope-doc
description: Write the technical scope doc for a change: the problem, the goal, what's in and out, and how we'll know it's done. Interviews the user, researches the code, and loops a fresh reviewer over the draft before publishing to `.context/plans/`. Use when asked to scope a change or feature, decide what's in or out, or write a scope doc.
---

# Write technical scope doc

Write `.context/plans/<slug>/technical-scope.md`: what the change is for, what's in and out, and how we'll know it's done. It says what, not how. The approver must be able to follow it in one read. The argument is the request.

## Before starting

- Run the `agent-plugin:gather-context` skill with the request as its focus, unless your caller says context is already gathered and names the focus file. `<slug>` is the focus file's slug.
- Read `.context/index.md`, the focus file, the area files the request touches, and the root `AGENTS.md` with any nested ones on the path.
- Read `.context/decisions/product.md` and `technical.md` if they exist.
- A doc or decision under `.context/` that holds only a `remote:` link is published: read and update it on its page, not in `.context/`, as Published docs in the `agent-plugin:gather-context` skill says.
- If `technical-scope.md` already exists, update it instead of starting over.
- Find out from your caller, or the active entry ``Which docs does `<slug>` need?`` in `.context/decisions/technical.md`, whether a design follows. If neither says, assume one does. If none follows, see No design.

## Steps

1. **Frame** (optional): if the goal or who it's for is unclear, ask 1–3 high-level questions.
2. **Research**: read the code the request touches to find what exists today, who uses it, and what limits the change. Use this to set the boundary, but don't list it in the doc: the design skill reads the code again.
3. **Size it**: list everything that would ship, one line each, before grouping any of it. If it won't fit the large limit (see Length), propose a split as `../technical-planning/references/splitting.md` says, unless the user or an active decision already settled it. Doing it now keeps the interview to this part.
4. **Deep dive**: interview the user (see Interview) on who has the problem, what's in and out, the edge cases users hit, what done looks like, and constraints such as compatibility, performance, or deadlines.
5. **Draft**: pick the word limit from the request (see Length) before grouping anything into items. Fill `references/template.md`, In scope and Out of scope first. Then go through every item, exclusion, and decision, and put those an approver would object to or be surprised by under What you're agreeing to. Write the Summary last, then cut until the word count fits.
6. **Review**: run the loop in Review.
7. **Publish**:
   - Write the doc with `status: draft`. Show its path, its Summary, What you're agreeing to, the questions under For you, and any unreviewed lines (see Review).
   - Ask the user to answer the questions. Log each answer in `.context/decisions/`, update the doc, remove the question, and show the changed lines, which no reviewer has read.
   - Then ask them to approve or change the doc. Set `status: approved` only when they approve and For you is empty.
   - If you changed an approved doc, set every later doc in `.context/plans/<slug>/` back to `status: draft`.

## No design

With no design, a coder builds straight from this doc, so it must settle what a design would have:

- Leave out For the design doc. Settle each small technical question by following the code's existing pattern, and log it with `by: default`. A default users would notice, such as a length limit, is a check.
- Product questions, such as whether it can be edited later or where it shows, still go to the interview, even when the pattern suggests an answer.
- If the code has no obvious answer to a technical question, and a wrong one would be costly or hard to undo, the change needs a design after all. Stop and tell your caller, or the user if there is none, which question it is. If your caller says the user skipped the design knowing the risk, ask the user that question instead, log the answer, and go on.
- Add the Blast radius section: everything that reads, writes, stores, sends, or shows what changes, and what happens to it. Search for each one; don't guess. Cover existing data and anything outside this codebase, such as another service or an export someone relies on.
  - Say in plain words what is affected, not how to build it.
  - Group places that behave the same into one row, and everything that stays the same into one last row. A new property affects whatever handles the thing it's added to.
  - A place that could break has a check in In scope, and its row gives the number. If release order is what breaks it, the row says what must go first instead.
  - A place whose only change is an In scope item needs no row.
  - A cost the approver might object to also goes under What you're agreeing to.

## Interview

- Draft 7–12 questions. Drop any that an active entry in `.context/decisions/`, an upstream doc, or the code already answers, and use that answer. Cite the entry in Sources only if it's behind a point under What you're agreeing to. If none are left, skip the interview.
- Ask a technical question only if the answer changes what ships or what's left out. Otherwise put it under Open questions, For the design doc.
- Tag each product (what users see, scope, priorities) or technical (data, interfaces, libraries, patterns).
- Ask with the AskUserQuestion tool, up to 4 per call, your recommended answer first, marked (Recommended).
- Log each answer in `.context/decisions/product.md` or `technical.md` as soon as you get it, in the format the `agent-plugin:gather-context` skill gives. Log defaults you pick without asking too, with `by: default`.
- Check each answer against the code. If it relies on something people can't do in the product today, such as a missing button, and this change doesn't add it, say so under What you're agreeing to: it can change the user's mind.
- If the code contradicts an active decision, ask again and mark the old entry superseded.

## Review

- Spawn a fresh sub-agent. Give it the draft's path, its word limit, the absolute paths of this skill's `references/template.md`, `references/scoring-sheet.md`, and `references/reviewer-guide.md`, the `.context/` files you read, and whether a design follows. Don't pass your reasoning.
- Hold the limit: reword, merge, or cut to fix findings, and pay for additions with cuts.
- Fix every *(gap)* finding, even on a pass: a missing check or warning belongs in the doc the user approves, not in chat. Then spawn a new reviewer, never the same one.
- Stop when a reviewer passes the doc with no gaps, or after 3 rounds. If round 3 left hard fails or gaps, fix them, since a known fault is worse than an unreviewed fix, but change nothing else the doc says. At Publish, quote as unreviewed each line added or changed since the last review, except cuts and rewording that keep the meaning.
- Items under Left out stay out of the doc. Log the default you chose and tell the user at Publish.
- A finding only the user can settle becomes a question, not a guess.

## Writing

- Plain English, short sentences, one idea each. Bullets and tables over paragraphs. Domain terms are fine; define one the first time a newcomer wouldn't know it.
- The template's headings, in order. Leave out empty sections; never pad.
- No filler, hedging, or restating the request.
- Write for someone who wasn't in the interview: say what was decided instead of "as discussed".
- **Length**: the approver reads all of it, so size it to the change, not to what you found. Keep the limit however the items end up grouped. It's a ceiling, not a target.
  - Small, limit 500: one change to one thing users already have, or one new thing in one place. A list inside it, such as several columns or rules, is still one change.
  - Large, limit 1,000: changes in several places users see, several ways to deliver it, or a request that leaves open what to build.
  - No design follows: add 100 to either limit, for Blast radius.
  - For an update, size the whole change the doc describes, not the edit.
  - If an active `How is … split?` entry keeps the change as one, its length is the limit.
  - Count with `sed '/^## Sources/,$d' <doc> | wc -w`. The Summary is about 100 at most.
  - To fit, cut in this order: repetition, code detail, points that wouldn't change the approver's mind, checks that another check covers. Never cut a deliverable, a boundary, the check for what happens when it fails, a Blast radius row for a place that could break, or a warning about lost data or wrong records. If it still doesn't fit, propose a split as in step 3.
- **Say each fact once.** The exceptions, without repeating detail: the Summary may preview In scope, a point may name an item's or exclusion's consequence, an open question may name its check, and a Blast radius row may name its check and the point it's behind.
- **What you're agreeing to**: up to 6 points, the one most likely to change the approver's mind first. Consequences, not features.
- **In scope**: 1–8 items, in the order things happen. The headings alone tell the whole scope, and each check adds to its heading. Once the doc is approved or a later doc uses it, numbers never change: add new ones at the end and don't reuse removed ones.
- **Open questions** include every check tagged *(open)* and every promise in the Goal that no check covers. They go under For you unless a design follows and can settle them.
- Every claim about today's code has a `path` or `path:line` in Sources, and no path or citation appears above it. Name a class or file only when a check is about it.

## Rules

- Don't edit code. Write only under `.context/` and to the pages of published docs, unless the user names another place.
