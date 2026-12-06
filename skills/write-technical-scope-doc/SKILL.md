---
name: write-technical-scope-doc
description: Write the technical scope doc for a change: the problem, the goal, what's in and out, and how we'll know it's done. Interviews the user, researches the code, and loops a fresh reviewer over the draft before publishing to `.context/plans/`. Use when asked to scope a change or feature, decide what's in or out, or write a scope doc.
---

# Write technical scope doc

Write `.context/plans/<slug>/technical-scope.md`: what the change is for, what's in and out, and how we'll know it's done. It says what, not how. The argument is the request.

## Before starting

- Run the `agent-plugin:gather-context` skill with the request as its focus, unless your caller says context is already gathered and names the focus file. `<slug>` is the focus file's slug.
- Read `.context/index.md`, the focus file, and the area files the request touches. Read the root `AGENTS.md` and any nested ones on the path.
- Read `.context/decisions/product.md` and `.context/decisions/technical.md` if they exist.
- If `technical-scope.md` already exists, update it instead of starting over.

## Steps

1. **Frame** (optional): if the request's goal or who it's for is unclear, ask 1–3 high-level questions. Skip when the request already says.
2. **Research**: read the code the request touches. Find what exists today, who uses it, and what limits the change.
3. **Deep dive**: interview the user (see Interview) on who has the problem, what's in and out, the edge cases users hit, what done looks like, and constraints such as compatibility, performance, or deadlines.
4. **Draft**: fill `references/template.md`.
5. **Review**: run the loop in Review.
6. **Publish**: write the doc with `status: draft`. Show its path, its Goal, and its Done when. Ask the user to approve or change it. On approval, set `status: approved`. If you changed a doc that was already approved, set every later doc in `.context/plans/<slug>/` back to `status: draft`.

## Interview

- Draft 7–12 questions. Drop each one that an active entry in `.context/decisions/`, an upstream doc, or the code already answers, and cite that source in the doc instead. If none are left, skip the interview.
- Tag each question product (what users see, scope, priorities) or technical (data, interfaces, libraries, patterns).
- Ask with the AskUserQuestion tool, up to 4 per call. Put your recommended answer first, marked (Recommended).
- Write each answer to `.context/decisions/product.md` or `technical.md` as soon as you get it, in the format the `agent-plugin:gather-context` skill gives. Log defaults you pick without asking too, with `by: default`.
- If the code contradicts an active decision, ask again and mark the old entry superseded.

## Review

- Spawn a fresh sub-agent. Give it the draft's path, the absolute paths of this skill's `references/scoring-sheet.md` and `references/reviewer-guide.md`, and the `.context/` files you read. Don't pass your reasoning.
- It returns scores, hard fails, and findings. Fix the findings, then spawn a new reviewer. Never reuse one.
- Stop when it passes, or after 3 rounds. Then show the user what still fails.
- A finding only the user can settle becomes a question, not a guess.

## Writing

- Plain English. Domain terms are fine; define one the first time a newcomer wouldn't know it.
- Short sentences, one idea each. Bullets and tables over paragraphs.
- The template's headings, in order. Leave out empty optional sections; never pad.
- Every claim about the code has a `path` or `path:line`.
- No filler, hedging, or restating the request.
- Write for someone who wasn't in the interview: cite decisions instead of "as discussed".

## Rules

- Don't edit code. Write only under `.context/`, unless the user names another place.
