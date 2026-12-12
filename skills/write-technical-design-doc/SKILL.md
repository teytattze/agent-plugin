---
name: write-technical-design-doc
description: Write the technical design doc for a scoped change: the data model, the data flow, the interfaces, and the options weighed. Interviews the user, researches the code, and loops a fresh reviewer over the draft before publishing to `.context/plans/`. Use when asked to design a change, decide its data model, data flow, or interfaces, or write a design doc.
---

# Write technical design doc

Write `.context/plans/<slug>/technical-design.md`: how the scoped change works, meaning its data model, data flow, and interfaces, and why this approach over the others. The argument is the request.

## Before starting

- Run the `agent-plugin:gather-context` skill with the request as its focus, unless your caller says context is already gathered and names the focus file. `<slug>` is the focus file's slug.
- Read `.context/index.md`, the focus file, and the area files the request touches. Read the root `AGENTS.md` and any nested ones on the path.
- Read `.context/decisions/product.md` and `.context/decisions/technical.md` if they exist.
- **Needs** `technical-scope.md`. If it's missing, say so and ask whether to run `agent-plugin:write-technical-scope-doc` first. If it's a draft, say so and go on.
- If `technical-design.md` already exists, update it instead of starting over.

## Steps

1. **Frame** (optional): if the scope leaves the overall approach open, ask 1–3 high-level questions about it. Skip when the scope or the code already settles it.
2. **Research**: trace the current flow end to end. Find every caller of anything that changes, and the patterns and code the design can reuse. Check the fit: can the current structure take this change as it is, or does something need restructuring first? Settle each of the scope's questions under For the design doc, or carry it into Open questions.
3. **Deep dive**: interview the user (see Interview) on data shape and ownership, where state lives, the flow and where it can fail, interface contracts, compatibility and migration, the options worth weighing, and how to test it.
4. **Draft**: fill `references/template.md`. If the scope adds no data, flow, or interface change, write only the Summary, `No design changes: <why>`, and any Open questions, skip the interview, and still review.
5. **Review**: run the loop in Review.
6. **Publish**: write the doc with `status: draft`. Show its path, its Summary, and its Options considered. Ask the user to approve or change it. On approval, set `status: approved`. If you changed a doc that was already approved, set every later doc in `.context/plans/<slug>/` back to `status: draft`.

## Interview

- Draft 7–12 questions. Drop each one that an active entry in `.context/decisions/`, an upstream doc, or the code already answers, and cite that source in the doc instead. If none are left, skip the interview.
- Tag each question product (what users see, scope, priorities) or technical (data, interfaces, libraries, patterns).
- Ask with the AskUserQuestion tool, up to 4 per call. Put your recommended answer first, marked (Recommended).
- Write each answer to `.context/decisions/product.md` or `technical.md` as soon as you get it, in the format the `agent-plugin:gather-context` skill gives. Log defaults you pick without asking too, with `by: default`.
- If the code contradicts an active decision, ask again and mark the old entry superseded.

## Review

- Spawn a fresh sub-agent. Give it the draft's path, the absolute paths of this skill's `references/scoring-sheet.md` and `references/reviewer-guide.md`, the upstream docs, and the `.context/` files you read. Don't pass your reasoning.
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
- Reuse what the codebase already has before designing anything new. Follow its conventions.
- Don't widen the scope. Anything the design needs that the scope leaves out goes to Open questions.
