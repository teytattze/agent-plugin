---
name: write-technical-breakdown-doc
description: Write the technical breakdown doc for a designed change: milestones that are vertical slices, each one PR that delivers a behavior someone can check, in dependency order, with when each can start. Interviews the user, researches the code, and loops a fresh reviewer over the draft before publishing to `.context/plans/`. Use when asked to break a change into milestones, PRs, or phases, or write a breakdown doc.
---

# Write technical breakdown doc

Write `.context/plans/<slug>/technical-breakdown.md`: the milestones the change ships in. Each milestone is a vertical slice: one PR that delivers a behavior someone can check and leaves the main branch working. The argument is the request.

## Before starting

- Run the `agent-plugin:gather-context` skill with the request as its focus, unless your caller says context is already gathered and names the focus file. `<slug>` is the focus file's slug.
- Read `.context/index.md`, the focus file, and the area files the request touches. Read the root `AGENTS.md` and any nested ones on the path.
- Read `.context/decisions/product.md` and `.context/decisions/technical.md` if they exist.
- If a doc or decision under `.context/` holds only a `remote:` link, it's published: read it from its page, and make any update there instead of in `.context/`, as Published docs in the `agent-plugin:gather-context` skill says.
- **Needs** `technical-scope.md` and `technical-design.md`. If the design is missing because it was skipped on purpose, go on without it (see No design): your caller says so, or the active entry ``Which docs does `<slug>` need?`` in `.context/decisions/technical.md` does. If one is missing otherwise, say so and ask whether to run its skill first (`agent-plugin:write-technical-scope-doc`, `agent-plugin:write-technical-design-doc`). If one is a draft, say so and go on. Read the files in `design/` that the design links too.
- If `technical-breakdown.md` already exists, update it instead of starting over.

## Steps

1. **Frame** (optional): if how the change should reach users is unclear (all at once, behind a flag, in phases), ask 1–3 high-level questions. Skip when the scope or design already says.
2. **Research**: map each numbered check from the scope's In scope section and each part of the design to the code it touches. Find the seams where the change splits cleanly. Follow the design's Rollout. Settle each of its questions under For the breakdown, or carry it into Open questions.
3. **Deep dive**: interview the user (see Interview) on which behavior should ship first, what's worth a PR on its own, what can wait, flags or rollout, and what must be true to accept each milestone.
4. **Draft**: fill `references/template.md`. A small change is one milestone; that's fine.
5. **Review**: run the loop in Review.
6. **Publish**: write the doc with `status: draft`. Show its path and one line per milestone, with when it can start. Ask the user to approve or change it. On approval, set `status: approved`. If you added this doc, or changed one that was already approved, set every later doc in `.context/plans/<slug>/` back to `status: draft`.

## No design

When the design was skipped, the scope and the pattern the code already has stand in for it:

- Changes names the code areas and the pattern to follow, with its path. Criteria come from the scope's checks and its Blast radius.
- Where this skill checks something against the design, check it against the scope instead. Leave the design out of the `needs:` line.
- The same edit in many places, with no behavior change, can be split by area into `refactor` milestones. Their criteria name the behavior that stays the same and the scope checks they meet.
- If a milestone needs a choice neither the scope nor the code settles, or restructuring first, stop and tell your caller, or the user if there is none, that the change needs a design. If your caller says the user skipped the design knowing the risk, ask them the question instead, log the answer, and go on.

## Interview

- Draft 7–12 questions. Drop each one that an active entry in `.context/decisions/`, an upstream doc, or the code already answers, and cite that source in the doc instead. If none are left, skip the interview.
- Tag each question product (what users see, scope, priorities) or technical (data, interfaces, libraries, patterns).
- Ask with the AskUserQuestion tool, up to 4 per call. Put your recommended answer first, marked (Recommended).
- Write each answer to `.context/decisions/product.md` or `technical.md` as soon as you get it, in the format the `agent-plugin:gather-context` skill gives. Log defaults you pick without asking too, with `by: default`.
- If the code contradicts an active decision, ask again and mark the old entry superseded.

## Review

- Spawn a fresh sub-agent. Give it the draft's path, the absolute paths of this skill's `references/scoring-sheet.md` and `references/reviewer-guide.md`, the upstream docs, which of them was skipped on purpose, and the `.context/` files you read. Don't pass your reasoning.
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

- Don't edit code. Write only under `.context/` and to the pages of published docs, unless the user names another place.
- Slice by behavior, not by layer. "Add the models" is not a milestone; "users can save a draft" is. A release order in the design, such as the server before the web app, is not a reason to split a small change: keep it one PR and put the order under Order and Risks.
- The one exception is a `refactor` milestone: restructuring the design's Fit section calls for, with no behavior change, ahead of the milestones that need it. Its PR type is `refactor`, and its acceptance criteria name the behavior that must stay the same, with no scope check. Don't fold that restructuring into a `feat` or `fix` milestone.
- **Depends on** names the milestones whose work this one uses. A preferred order is not a dependency: say it under Order.
- **Can start** tells a team who has to wait, which is less often than Depends on suggests. Use one of:
  - "now": it uses nothing that isn't merged yet.
  - "now, merges after M1": it uses something M1 adds, but the design already fixes its shape, such as a stored field or a signature. It can be built and tested without M1's code, and it changes different code.
  - "after M1 merges": it needs M1's code to build or test, or both change the same code, such as one loop, or both add a migration. This holds even when neither depends on the other: the later one waits, and Order says why.
- Adding a line each to a shared list, such as a README or a route table, is no reason to wait. Name the file under Risks.
- When several milestones need the same new piece, put it in the first one whose behavior uses it. Don't split a small change just to get parallel milestones: each PR costs a review.
- Acceptance criteria say what happens, not how it's built or tested, because the person accepting the PR may never open the code. The test: if the milestone were rebuilt with different classes and tests, could they still say yes or no to the line? They can be a user, an operator, or a developer who uses the result, so name only what that person types or reads. Write "An event whose stored data can't be read is retried, then dead-lettered", not "bus test for an undecodable payload". Tests, commands, and by-hand steps go in the plan.
- Number the criteria AC1, AC2, … in each milestone, so the plan can point to them. One outcome per criterion: split a line when one half could be true and the other false. Say what happens when things fail, too.
- Promise no more than the scope and design do. When the design says a check can fail, such as an upload that can be lost while offline, put that limit in the line, in every milestone it applies to. If the limit contradicts the scope check, add it to Open questions too.
- Keep the list short enough to use. A behavior only the design has gets a line when the person accepting would notice it or object to it, not for every detail. Group more than about 10 lines under short labels. If one milestone delivers the whole scope, write "Every check in the [scope](technical-scope.md)", then add only what the design adds. A check that applies to every PR goes once under the milestone table, in the same plain words: "the full build passes", not the command.
- Add no behavior, interface, or storage the design doesn't have. A gap in the design goes to Open questions. Work a scope check needs but the design leaves out, such as doc edits, is fine.
