---
name: write-technical-plan-doc
description: Write the technical plan doc for a change: it links the scope, design, and breakdown docs with a summary of each, then lays out each milestone as waves of parallel tasks with their files and tests, ready for `multi-stages-implement`. Interviews the user, researches the code, and loops a fresh reviewer over the draft before publishing to `.context/plans/`. Use when asked to turn a breakdown into an execution plan, or write a plan doc.
---

# Write technical plan doc

Write `.context/plans/<slug>/technical-plan.md`: the top-level doc for the change. It links the scope, design, and breakdown docs with a short summary of each, then lays out how each milestone gets built, as waves of tasks with their files and tests. `agent-plugin:multi-stages-implement` runs from this file. The argument is the request.

## Before starting

- Run the `agent-plugin:gather-context` skill with the request as its focus, unless your caller says context is already gathered and names the focus file. `<slug>` is the focus file's slug.
- Read `.context/index.md`, the focus file, and the area files the request touches. Read the root `AGENTS.md` and any nested ones on the path.
- Read `.context/decisions/product.md` and `.context/decisions/technical.md` if they exist.
- **Needs** `technical-scope.md`, `technical-design.md`, and `technical-breakdown.md`. If one is missing, say so and ask whether to run its skill first (`agent-plugin:write-technical-scope-doc`, `agent-plugin:write-technical-design-doc`, `agent-plugin:write-technical-breakdown-doc`). If one is a draft, say so and go on. Read the files in `design/` that the design links too.
- If `technical-plan.md` already exists, update it instead of starting over.

## Steps

1. **Frame** (optional): if how to run the work is unclear (how much in parallel, whether to stop between milestones), ask 1–3 high-level questions. Skip when the docs or the repo already say.
2. **Research**: find the test command (scripts, Makefile, CI config) and run it once to confirm it works. For each milestone, find every file its tasks touch, and the existing tests and helpers each task can reuse.
3. **Deep dive**: interview the user (see Interview) on anything the upstream docs leave open about running the work: test command, test levels, task order, files that must change together. Most questions here are already answered upstream; drop them.
4. **Draft**: fill `references/template.md`. Split each milestone into tasks, then group the tasks into waves (see Rules).
5. **Review**: run the loop in Review.
6. **Publish**: write the doc with `status: draft`. Show its path and, per milestone, its waves and task count. Ask the user to approve or change it. On approval, set `status: approved`.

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
- One section per milestone, in the breakdown's order, with its PR title.
- Every acceptance criterion in the breakdown, with each limit it states, is proven by a task's `test:` or a By hand line, at the level the design's Testing gives. Don't copy the criteria; they live in the breakdown.
- Every task has exactly one type. Split a task that needs two.
  - `refactor`: changes structure, not behavior. The suite stays green throughout.
  - `fix`: corrects existing behavior. Starts from a test that reproduces the bug.
  - `feature`: adds behavior. Starts from a failing test for it.
  - `cleanup`: deletions, renames, and doc edits the change leaves behind.
- A `fix` or `feature` task is one observable behavior, small enough for one `agent-plugin:implement` run. A `refactor` or `cleanup` task is one structural change, small enough for one `agent-plugin:refactor` move.
- A wave holds one type. Within a milestone, order the waves `refactor`, then `fix`, then `feature`, then `cleanup`.
- A bug or cleanup the scope didn't ask for is not a task. It goes under Follow-ups.
- Tasks in a wave touch no file in common and need nothing from each other. A task depends only on earlier waves of its milestone, or on earlier milestones.
- A task names the design it builds under `design:`: the file, then a number, heading, table, or interface, such as `domain-model.md` Delivery, `domain-logic.md` R3, or `data-flow.md` When something goes wrong. A `refactor` task from the design names `technical-design.md` Fit, and a task for design kept in the overview names its How it works. Coders read only what's named there, so every part of the design that needs building is named by a task. If the design doesn't cover a task, leave `design:` out.
- Add no behavior, interface, or storage the breakdown and design don't have. A gap goes to Open questions. Files, test cases, and doc edits first appear here; the design leaves them out.
