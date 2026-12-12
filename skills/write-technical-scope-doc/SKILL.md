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
- If `technical-scope.md` already exists, update it instead of starting over.

## Steps

1. **Frame** (optional): if the request's goal or who it's for is unclear, ask 1–3 high-level questions. Skip when the request already says.
2. **Research**: read the code the request touches. Find what exists today, who uses it, and what limits the change. Use it to set the boundary; don't list it in the doc, because the design skill reads the code again.
3. **Deep dive**: interview the user (see Interview) on who has the problem, what's in and out, the edge cases users hit, what done looks like, and constraints such as compatibility, performance, or deadlines.
4. **Draft**: fill `references/template.md`. Write In scope and Out of scope first. Then pick the points for What you're agreeing to: go through every item, exclusion, and decision, and keep the ones an approver would object to or be surprised by. Write the Summary last. Then cut every fact stated twice and count the words.
5. **Review**: run the loop in Review.
6. **Publish**: write the doc with `status: draft`. Show its path, its Summary, What you're agreeing to, and the questions under For you. Ask the user to answer those questions. Log each answer in `.context/decisions/`, update the doc to match, and remove the question. Then ask them to approve or change the doc. Set `status: approved` only when they approve and For you is empty. If you changed a doc that was already approved, set every later doc in `.context/plans/<slug>/` back to `status: draft`.

## Interview

- Draft 7–12 questions. Drop each one that an active entry in `.context/decisions/`, an upstream doc, or the code already answers, and use that answer; cite the entry in Sources only if it's behind a point under What you're agreeing to. If none are left, skip the interview.
- Ask a technical question only if the answer changes what ships or what's left out. Otherwise put it under Open questions, For the design doc.
- Tag each question product (what users see, scope, priorities) or technical (data, interfaces, libraries, patterns).
- Ask with the AskUserQuestion tool, up to 4 per call. Put your recommended answer first, marked (Recommended).
- Write each answer to `.context/decisions/product.md` or `technical.md` as soon as you get it, in the format the `agent-plugin:gather-context` skill gives. Log defaults you pick without asking too, with `by: default`.
- If the code contradicts an active decision, ask again and mark the old entry superseded.

## Review

- Spawn a fresh sub-agent. Give it the draft's path, the absolute paths of this skill's `references/template.md`, `references/scoring-sheet.md`, and `references/reviewer-guide.md`, and the `.context/` files you read. Don't pass your reasoning.
- It returns scores, hard fails, and findings. Fix the findings by rewording, merging, or cutting before adding, and recount the words. Then spawn a new reviewer. Never reuse one.
- Stop when it passes, or after 3 rounds. Then show the user what still fails.
- A finding only the user can settle becomes a question, not a guess.

## Writing

- Plain English. Domain terms are fine; define one the first time a newcomer wouldn't know it.
- Short sentences, one idea each. Bullets and tables over paragraphs.
- The template's headings, in order. Leave out empty sections; never pad.
- **Length**, not counting Sources: about 300 words for a small change, 1,000 for a large one. The Summary is about 100 at most. Cut repetition and code detail, never a deliverable, a boundary, or a check. If it still doesn't fit, ask the user whether it's two changes.
- **Say each fact once.** The exceptions, without repeating detail: the Summary may preview In scope, a point may name an item's or exclusion's consequence, and an open question may name its check.
- **What you're agreeing to**: up to 6 points, the one most likely to change the approver's mind first. Consequences, not features.
- **In scope**: 1–8 items, in the order things happen. The headings alone tell the whole scope. Each check adds to its heading. Once the doc is approved or a later doc uses it, numbers never change: new ones go at the end, and a removed one isn't reused.
- **Open questions** include every check tagged *(open)* and every promise in the Goal that no check covers. They go under For you unless the design can settle them.
- Every claim about today's code has a `path` or `path:line` in Sources. No paths or citations above it. Name a class or file only when a check is about it.
- No filler, hedging, or restating the request.
- Write for someone who wasn't in the interview: say what was decided instead of "as discussed".

## Rules

- Don't edit code. Write only under `.context/`, unless the user names another place.
