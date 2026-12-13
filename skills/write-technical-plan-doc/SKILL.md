---
name: write-technical-plan-doc
description: Write the technical plan doc for a change: for each milestone in the breakdown, or for the one PR when there's no breakdown, a short table of tasks in order, each one a behavior with the acceptance criteria it proves and the design it builds, ready for `multi-stages-implement`. Interviews the user, researches the code, and loops a fresh reviewer over the draft before publishing to `.context/plans/`. Use when asked to turn a breakdown into an execution plan, or write a plan doc.
---

# Write technical plan doc

Write `.context/plans/<slug>/technical-plan.md`: how each milestone in the breakdown gets built, as tasks in order. Each task is a behavior, linked to the acceptance criteria it proves and the design it builds. The user approves it and `agent-plugin:multi-stages-implement` runs from it, so it has to be quick to read and complete enough to build from. The argument is the request.

## Before starting

- Run the `agent-plugin:gather-context` skill with the request as its focus, unless your caller says context is already gathered and names the focus file. `<slug>` is the focus file's slug.
- Read `.context/index.md`, the focus file, and the area files the request touches. Read the root `AGENTS.md` and any nested ones on the path.
- Read `.context/decisions/product.md` and `.context/decisions/technical.md` if they exist.
- If a doc or decision under `.context/` holds only a `remote:` link, it's published: read it from its page, and make any update there instead of in `.context/`, as Published docs in the `agent-plugin:gather-context` skill says.
- **Needs** `technical-scope.md`, `technical-design.md`, and `technical-breakdown.md`. If the design or breakdown is missing because it was skipped on purpose, go on without it (see Skipped docs): your caller says so, or the active entry ``Which docs does `<slug>` need?`` in `.context/decisions/technical.md` does. If one is missing otherwise, say so and ask whether to run its skill first (`agent-plugin:write-technical-scope-doc`, `agent-plugin:write-technical-design-doc`, `agent-plugin:write-technical-breakdown-doc`). If one is a draft, say so and go on. Read the files in `design/` that the design links too.
- If `technical-plan.md` already exists, update it instead of starting over.

## Steps

1. **Frame** (optional): if how to run the work is unclear (how much in parallel, whether to stop between milestones), ask 1–3 high-level questions. Skip when the docs or the repo already say.
2. **Research**: find the test command (scripts, Makefile, CI config) and run it once to confirm it works. For each milestone, trace the files its tasks will touch, with their callers, tests, and helpers. Use that to order the tasks and find the traps; the files themselves stay out of the doc.
3. **Deep dive**: interview the user (see Interview) on anything the upstream docs leave open about running the work: test command, test levels, task order, what gets checked by hand. Most questions here are already answered upstream; drop them.
4. **Draft**: fill `references/template.md`. Split each milestone into tasks and order them (see Rules). Then reread it, cut every line another doc already says, and count the words (see Length).
5. **Review**: run the loop in Review.
6. **Publish**: write the doc with `status: draft`. Show its path and, per milestone, its task count and what the user has to check by hand. Ask the user to approve or change it. On approval, set `status: approved`.

## Skipped docs

Leave a skipped doc out of the `needs:` line, and don't recreate it here.

- **No breakdown**: the change is one PR, so the plan has one milestone, M1, titled with what the change delivers. Give its PR title in place of the breakdown link. The scope's checks are the acceptance criteria: Proves uses their numbers, and every one is under Proves or By hand. If the tasks won't fit one PR, or restructuring has to land before the rest, stop and say the change needs a breakdown.
- **No design**: leave out the Design column. Each task follows the pattern the code already has; name it once under Watch out, with its path. Every row of the scope's Blast radius that changes is covered by a task. The tags on the scope's checks give the test level. If a task needs a choice neither the scope nor the code settles, stop and say the change needs a design. If your caller says the user skipped the design knowing the risk, ask them the question instead, log the answer, and go on.
- Say it to your caller, or to the user if there is none.

## Interview

- Draft 7–12 questions. Drop each one that an active entry in `.context/decisions/`, an upstream doc, or the code already answers, and cite that source in the doc instead. If none are left, skip the interview.
- Tag each question product (what users see, scope, priorities) or technical (data, interfaces, libraries, patterns).
- Ask with the AskUserQuestion tool, up to 4 per call. Put your recommended answer first, marked (Recommended).
- Write each answer to `.context/decisions/product.md` or `technical.md` as soon as you get it, in the format the `agent-plugin:gather-context` skill gives. Log defaults you pick without asking too, with `by: default`.
- If the code contradicts an active decision, ask again and mark the old entry superseded.

## Length

- Aim for 200 words a milestone, By hand included, and go over 250 only when a milestone has more than about 6 criteria. Count with `wc -w`, table markup included. The user reads this after three other docs, so every extra line costs approval.
- Over the limit, cut in this order: lists of names in Design cells, Watch out lines that a design link or the breakdown's Changes and Leaves behind already cover, By hand steps that repeat a setup, then behaviors that say more than the result.

## Review

- Spawn a fresh sub-agent. Give it the draft's path, the absolute paths of this skill's `references/template.md`, `references/scoring-sheet.md`, and `references/reviewer-guide.md`, the upstream docs, which of them were skipped on purpose, and the `.context/` files you read. Don't pass your reasoning.
- It returns scores, hard fails, and findings. Reviewers look for gaps, so each round pushes the doc to grow. Fix a finding by rewording, merging, or cutting first, and stay within Length.
- Fix every finding marked *(gap)*, even when the verdict is pass, then spawn a new reviewer. Never reuse one.
- Stop when a reviewer passes the doc with no gaps, or after 3 rounds. If round 3 left hard fails or gaps, fix them, and at Publish quote each line no reviewer has read.
- A finding only the user can settle becomes a question, not a guess.

## Writing

- Plain English. Domain terms are fine; define one the first time a newcomer wouldn't know it.
- Short sentences, one idea each. Bullets and tables over paragraphs.
- The template's headings, in order. Leave out empty optional sections; never pad.
- Every claim about the code has a `path` or `path:line`. Behavior cells don't make claims about the code.
- No filler, hedging, or restating the request.
- Write for someone who wasn't in the interview: cite decisions instead of "as discussed".

## Rules

- Don't edit code. Write only under `.context/` and to the pages of published docs, unless the user names another place.
- **Link, don't copy.** The scope owns why, the design owns how it works, and the breakdown owns the PR titles and acceptance criteria. A copy makes the doc longer and goes wrong when the original changes. The plan owns only the tasks, their order, what proves each criterion, and the traps. A behavior may name the same outcome as its criterion, in fewer words; that isn't a copy.
- One section per milestone, in the breakdown's order.
- **Say what is true when the task is done, not what gets built.** The person approving may never open the code. The test: if the task were built with different classes, would the line still be right? Write "A failed event comes back after its consumer's retry delay", not "add `retry` to the outbox repository". Name only what a user, operator, or caller types or reads. Keep it to the result; rules, limits, and edge cases stay behind the links.
- **Split by behavior, not by layer.** A table, a repository method, or a codec goes in the first task whose behavior needs it. `agent-plugin:implement` splits a task into slices itself, so two or three closely related outcomes can share a task. Split one too big for a single run by outcome.
- Every task has exactly one type. Split a task that needs two. Within a milestone, order them `refactor`, then `fix`, then `feature`, then `cleanup`; each run of one type gets reviewed together.
  - `refactor`: changes structure, not behavior. The suite stays green throughout.
  - `fix`: corrects existing behavior. Starts from a test that reproduces the bug.
  - `feature`: adds behavior. Starts from a failing test for it.
  - `cleanup`: deletions, renames, and doc edits the change leaves behind.
- A bug or cleanup the scope didn't ask for is not a task. It goes under Follow-ups.
- Number tasks through the whole plan, T1 to the last, so each number means one task. Tasks run top to bottom, and each needs only the ones above it. Mark a task "with T<n>" when it can run at the same time as T<n>: same type, neither needs the other, and no file in common, tests included. `agent-plugin:multi-stages-implement` gives each its own checkout, so half-done work in one can't break the other. In a set of three or more, each names the first one, and every pair must pass. When the breakdown lets a milestone start before another merges, its tasks and their tests don't use that one's code.
- **Proves** names the breakdown's acceptance criteria that the task's tests show, at the level the design's Testing gives. When a criterion takes several tasks, put it on the one that makes it true. Put a criterion about the docs on the `cleanup` task that edits them; reading them is the proof. Every criterion, with each limit it states, is under Proves or By hand. It's under both only when a test can show part of it, such as real locking behind a fake store. When a criterion stands for the whole scope, use the scope's check numbers instead, and say so on the line above the table. The checks under the breakdown's Every milestone are covered by the command that runs before each PR.
- If the breakdown's criteria have no numbers, number them there (AC1, AC2, … in each milestone) and change nothing else.
- **Design** links each part of the design the task builds, as short links: one per section, with its number, heading, or table as the text, such as [R1–R2], [flow 3], or [failure 2.3]. When a whole section applies, don't list what's in it. Name one item only when the rest of the section belongs to another task. Include the failure cases. Don't link Testing, which every coder follows, except from a task that builds something only Testing describes, such as a setting that fixes today's date, or that edits the docs it lists. Coders read only what's linked, so every part of the design that needs building is linked by a task. A `refactor` task from the design links its Fit; a task for design kept in the overview links its How it works. If the design doesn't cover a task, leave the cell empty.
- **Watch out** is for what a coder would get wrong without being told: a change that breaks a test or caller somewhere unexpected, a step that has to land early, a helper to reuse, which docs to edit. Don't list the files or test cases a coder would find anyway. They go stale as soon as an earlier task changes the code. Most tasks need no line; more than two on one task usually means the task is too big.
- **By hand** gives one line per check: what to do, then what you should see. Say a setup once, in the first milestone that needs it. Later ones say only what's different.
- Add no behavior, interface, or storage the breakdown and design don't have. When you find a gap, log a default if it's small and tell the user at Publish. If it would change what they approved, put it under Open questions.
