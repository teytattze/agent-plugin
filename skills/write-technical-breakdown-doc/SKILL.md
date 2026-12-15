---
name: write-technical-breakdown-doc
description: Write the technical breakdown doc for a designed change: milestones, each one PR, split by technical layer (usually a new feature) or by domain (usually an existing one), in dependency order, with when each can start. Interviews the user, researches the code, and loops a fresh reviewer over the draft before publishing to `.context/plans/`. Use when asked to break a change into milestones, PRs, or phases, or write a breakdown doc.
---

# Write technical breakdown doc

Write `.context/plans/<slug>/technical-breakdown.md`: the milestones a change ships in. Each is one PR that delivers something someone can check and leaves the main branch working. The argument is the request.

## Before starting

- Run the `agent-plugin:gather-context` skill with the request as its focus, unless your caller says context is already gathered and names the focus file. `<slug>` is the focus file's slug.
- Read `.context/index.md`, the focus file, the area files the request touches, and the root `AGENTS.md` with any nested ones on the path.
- Read `.context/decisions/product.md` and `technical.md` if they exist.
- A doc or decision under `.context/` that holds only a `remote:` link is published: read and update it on its page, not in `.context/`, as Published docs in the `agent-plugin:gather-context` skill says.
- **Needs** `technical-scope.md` and `technical-design.md`, with the files in `design/` that the design links.
  - Go on without a design (see No design) if your caller or the active entry ``Which docs does `<slug>` need?`` in `.context/decisions/technical.md` says it was skipped on purpose.
  - If a doc is missing otherwise, say so and ask whether to run its skill first (`agent-plugin:write-technical-scope-doc`, `agent-plugin:write-technical-design-doc`). If one is a draft, say so and go on.
- If `technical-breakdown.md` already exists, update it instead of starting over.

## Steps

1. **Frame** (optional): if neither the scope nor the design says how the change should reach users (all at once, behind a flag, in phases), ask 1–3 high-level questions.
2. **Research**: map each numbered In scope check and each design part to the code it touches, and find where the change splits cleanly. Follow the design's Rollout. Settle each question under its For the breakdown or carry it into Open questions.
3. **Deep dive**: interview the user (see Interview) on which behavior ships first, what's worth its own PR, what can wait, flags or rollout, and what must be true to accept each milestone.
4. **Draft**: fill `references/template.md`. A small change is one milestone.
5. **Review**: run the loop in Review.
6. **Publish**: write the doc with `status: draft`. Show its path and one line per milestone, with when it can start. Ask the user to approve or change it. On approval, set `status: approved`. If you added this doc or changed an approved one, set every later doc in `.context/plans/<slug>/` back to `status: draft`.

## No design

The scope and the code's existing pattern stand in for a skipped design:

- Changes names the code areas and the pattern to follow, with its path. Criteria come from the scope's checks and Blast radius.
- Check against the scope wherever this skill says the design, and leave the design out of the `needs:` line.
- A repeated edit that changes no behavior can be split by area into `refactor` milestones, whose criteria name the unchanged behavior and the scope checks they meet.
- If a milestone needs restructuring first, or a choice neither the scope nor the code settles, stop and tell your caller, or the user if there is none, that the change needs a design. If your caller says the user skipped it knowing the risk, ask them the question instead, log the answer, and go on.

## Interview

- Draft 7–12 questions. Drop any that an active entry in `.context/decisions/`, an upstream doc, or the code already answers, and cite that source in the doc instead. If none are left, skip the interview.
- Tag each product (what users see, scope, priorities) or technical (data, interfaces, libraries, patterns).
- Ask with the AskUserQuestion tool, up to 4 per call, your recommended answer first, marked (Recommended).
- Log each answer in `.context/decisions/product.md` or `technical.md` as soon as you get it, in the format the `agent-plugin:gather-context` skill gives. Log defaults you pick without asking too, with `by: default`.
- If the code contradicts an active decision, ask again and mark the old entry superseded.

## Review

- Spawn a fresh sub-agent. Give it the paths of the draft, the upstream docs, and the `.context/` files you read, the absolute paths of this skill's `references/scoring-sheet.md` and `references/reviewer-guide.md`, and which doc was skipped on purpose. Don't pass your reasoning.
- Fix its findings, then spawn a new reviewer. Never reuse one.
- Stop when it passes, or after 3 rounds. Then show the user what still fails.
- A finding only the user can settle becomes a question, not a guess.

## Writing

- Plain English, short sentences, one idea each. Bullets and tables over paragraphs. Domain terms are fine; define one the first time a newcomer wouldn't know it.
- The template's headings, in order. Leave out empty optional sections; never pad.
- Every claim about the code has a `path` or `path:line`.
- No filler, hedging, or restating the request.
- Write for someone who wasn't in the interview: cite decisions instead of "as discussed".

## Rules

- Don't edit code. Write only under `.context/` and to the pages of published docs, unless the user names another place.
- When a change needs more than one PR, pick the split that fits it:
  - **By technical layer**, usually for a new feature: entity, database, query, command, use case, API, and so on. Go from the inside out, so each PR builds on the ones before it and users see nothing until the last. Small neighboring layers can share a PR.
  - **By domain**, usually for an existing feature: one bounded context or sub-domain per PR, through all the layers it touches.
- A layer milestone still delivers something to check: what the next layer, or a developer calling it, can now do. "Orders can be saved and loaded by ID", not "add the models". Its criteria are often "part of" a scope check that a later milestone finishes.
- When splitting by layer, settle every layer's open questions, the API's included, before M1 starts: a late answer can mean reworking merged layers. Ask them in the interview. Mark any still open "before M1", and M1 can start "once the open questions are settled".
- Put restructuring in its own `refactor` milestone, whichever split you use. This is for behavior-preserving restructuring that the design's Fit section calls for, ahead of the milestones that need it and never folded into a `feat` or `fix` one. Its PR type is `refactor`, and its criteria name the behavior that must stay the same, with no scope check.
- Each PR must be under 1000 changed lines, added plus deleted, tests included. Split a milestone you estimate would reach that. This is a limit, not a target: don't merge milestones to fill it.
- Each PR costs a review, so don't split a small change just for parallel milestones or the design's release order, such as the server before the web app. Put that order under Order and Risks.
- When several milestones need a new piece, put it in its layer's milestone, or in the first that uses it when splitting by domain.
- **Depends on** names the milestones whose work this one uses. A preferred order is not a dependency; put it under Order.
- **Can start** tells a team who has to wait, which is less often than Depends on suggests. Use one of:
  - "now": it uses nothing that isn't merged yet.
  - "once the open questions are settled": only for M1 of a layer split that still has some.
  - "now, merges after M1": it uses something M1 adds whose shape the design already fixes, such as a stored field or a signature, but can be built and tested without M1's code and changes different code.
  - "after M1 merges": it needs M1's code to build or test, or both change the same code, such as one loop, or both add a migration. This holds even when neither depends on the other; Order says why the later one waits.
  - "after `<part slug>` merges", with its milestone if it has a breakdown: it uses a part of a split that the scope's Constraints say has to merge first.
- Milestones that each add a line to a shared list, such as a README or a route table, needn't wait. Name the file under Risks.
- Acceptance criteria say what happens, not how it's built or tested: the person accepting may never open the code. The test: if the milestone were rebuilt with different classes and tests, could they still judge the line?
  - That person can be a user, an operator, or a developer who uses the result. Name only what they type or read: "An event whose stored data can't be read is retried, then dead-lettered", not "bus test for an undecodable payload". Tests, commands, and by-hand steps go in the plan.
  - Number them AC1, AC2, … in each milestone, so the plan can point to them. Give each one outcome: split a line when one half could be true and the other false. Cover failures too.
  - Promise no more than the scope and design do. If the design says a check can fail, such as an upload that can be lost while offline, put that limit in the line, in every milestone it applies to. If the limit contradicts the scope check, add it to Open questions too.
  - Keep the list short: give a design-only behavior a line only when the person accepting would notice or object to it. Group more than about 10 lines under short labels.
  - If one milestone delivers the whole scope, write "Every check in the [scope](technical-scope.md)", then add only what the design adds.
  - A check that applies to every PR goes once under the milestone table, in plain words: "the full build passes", not the command.
- Add no behavior, interface, or storage the design doesn't have; a gap in it goes to Open questions. Work a scope check needs but the design leaves out, such as doc edits, is fine.
