---
name: write-technical-plan-doc
description: Write the technical plan doc for a change: for each milestone in the breakdown, or for the one PR when there's no breakdown, a short table of tasks in order, each one a behavior with the acceptance criteria it proves and the design it builds, ready for `multi-stages-implement`. Interviews the user, researches the code, and loops a fresh reviewer over the draft before publishing to `.context/plans/`. Use when asked to turn a breakdown into an execution plan, or write a plan doc.
---

# Write technical plan doc

Write `.context/plans/<slug>/technical-plan.md`: how each breakdown milestone gets built, as ordered tasks, each a behavior linked to the acceptance criteria it proves and the design it builds. The user approves it and `agent-plugin:multi-stages-implement` builds from it, so keep it quick to read yet complete. The argument is the request.

## Before starting

- Run the `agent-plugin:gather-context` skill with the request as its focus, unless your caller says context is already gathered and names the focus file. `<slug>` is the focus file's slug.
- Read `.context/index.md`, the focus file, the area files the request touches, and the root `AGENTS.md` with any nested ones on the path.
- Read `.context/decisions/product.md` and `technical.md` if they exist.
- A doc or decision under `.context/` that holds only a `remote:` link is published: read and update it on its page, not in `.context/`, as Published docs in the `agent-plugin:gather-context` skill says.
- **Needs** `technical-scope.md`, `technical-design.md` with the files in `design/` it links, and `technical-breakdown.md`.
  - Go on without a design or breakdown (see Skipped docs) if your caller or the active entry ``Which docs does `<slug>` need?`` in `.context/decisions/technical.md` says it was skipped on purpose.
  - If a doc is missing otherwise, say so and ask whether to run its skill first (`agent-plugin:write-technical-scope-doc`, `agent-plugin:write-technical-design-doc`, `agent-plugin:write-technical-breakdown-doc`). If one is a draft, say so and go on.
- If `technical-plan.md` already exists, update it instead of starting over.

## Steps

1. **Frame** (optional): if neither the docs nor the repo says how to run the work (how much in parallel, whether to stop between milestones), ask 1–3 high-level questions.
2. **Research**: find the test command (scripts, Makefile, CI config) and run it once to confirm it works. Trace the files each milestone will touch, with their callers, tests, and helpers, to order the tasks and find the traps. Keep the files themselves out of the doc.
3. **Deep dive**: interview the user (see Interview) on what the upstream docs leave open about running the work, which is usually little: test command, test levels, task order, what gets checked by hand.
4. **Draft**: fill `references/template.md`, splitting each milestone into ordered tasks (see Rules). Then reread it, cut every line another doc already says, and count the words (see Length).
5. **Review**: run the loop in Review.
6. **Publish**: write the doc with `status: draft`. Show its path and, per milestone, its task count and what the user has to check by hand. Ask the user to approve or change it. On approval, set `status: approved`.

## Skipped docs

Leave a skipped doc out of the `needs:` line, and don't recreate it here. When a rule below says to stop, tell your caller, or the user if there is none.

- **No breakdown**: plan the one PR as a single milestone, M1, titled with what the change delivers, with its PR title in place of the breakdown link. The scope's checks are the acceptance criteria, and Proves uses their numbers. If the tasks won't fit one PR, or restructuring has to land before the rest, stop and say the change needs a breakdown.
- **No design**: leave out the Design column. Tasks follow the code's existing pattern, named once under Watch out with its path, and cover every row of the scope's Blast radius that changes. The tags on the scope's checks give the test level. If a task needs a choice neither the scope nor the code settles, stop and say the change needs a design. If your caller says the user skipped it knowing the risk, ask them the question instead, log the answer, and go on.

## Interview

- Draft 7–12 questions. Drop any that an active entry in `.context/decisions/`, an upstream doc, or the code already answers, and cite that source in the doc instead. If none are left, skip the interview.
- Tag each product (what users see, scope, priorities) or technical (data, interfaces, libraries, patterns).
- Ask with the AskUserQuestion tool, up to 4 per call, your recommended answer first, marked (Recommended).
- Log each answer in `.context/decisions/product.md` or `technical.md` as soon as you get it, in the format the `agent-plugin:gather-context` skill gives. Log defaults you pick without asking too, with `by: default`.
- If the code contradicts an active decision, ask again and mark the old entry superseded.

## Length

- Aim for 200 words a milestone, By hand included. Go over 250 only for one with more than about 6 criteria. Count with `wc -w`, table markup included. The user reads this after three other docs, so every extra line costs approval.
- Over the limit, cut in this order: lists of names in Design cells, Watch out lines that a design link or the breakdown's Changes and Leaves behind already cover, By hand steps that repeat a setup, then behaviors that say more than the result.

## Review

- Spawn a fresh sub-agent. Give it the paths of the draft, the upstream docs, and the `.context/` files you read, the absolute paths of this skill's `references/template.md`, `references/scoring-sheet.md`, and `references/reviewer-guide.md`, and which docs were skipped on purpose. Don't pass your reasoning.
- Each review pushes the doc to grow, so fix a finding by rewording, merging, or cutting first, and stay within Length.
- Fix every finding marked *(gap)*, even when the verdict is pass, then spawn a new reviewer. Never reuse one.
- Stop when a reviewer passes the doc with no gaps, or after 3 rounds. If round 3 left hard fails or gaps, fix them, and at Publish quote each line no reviewer has read.
- A finding only the user can settle becomes a question, not a guess.

## Writing

- Plain English, short sentences, one idea each. Bullets and tables over paragraphs. Domain terms are fine; define one the first time a newcomer wouldn't know it.
- The template's headings, in order. Leave out empty optional sections; never pad.
- Every claim about the code has a `path` or `path:line`. Behavior cells don't make claims about the code.
- No filler, hedging, or restating the request.
- Write for someone who wasn't in the interview: cite decisions instead of "as discussed".

## Rules

- Don't edit code. Write only under `.context/` and to the pages of published docs, unless the user names another place.
- **Link, don't copy.** A copy goes wrong when the original changes. The scope owns why, the design how it works, and the breakdown the PR titles and acceptance criteria. The plan owns only the tasks, their order, what proves each criterion, and the traps. A behavior may name its criterion's outcome in fewer words.
- One section per milestone, in the breakdown's order.
- **Say what is true when the task is done, not what gets built.** The person approving may never open the code. The test: would the line still be right if the task were built with different classes? Write "A failed event comes back after its consumer's retry delay", not "add `retry` to the outbox repository". Name only what a user, operator, or caller types or reads, and only the result. Rules, limits, and edge cases stay behind the links.
- **Split by behavior, not by layer.** When the milestone is itself one technical layer, the behavior is what that layer now does for its callers. Otherwise, a table, a repository method, or a codec goes in the first task whose behavior needs it. Two or three closely related outcomes can share a task, since `agent-plugin:implement` lists its behaviors itself. Split a task too big for one run by outcome.
- Every task has exactly one type; split a task that needs two. Within a milestone, order them by type as listed below, since each run of one type gets reviewed together.
  - `refactor`: changes structure, not behavior. The suite stays green throughout.
  - `fix`: corrects existing behavior. Starts from a test that reproduces the bug.
  - `feature`: adds behavior, with a test for it that fails when the behavior is broken.
  - `cleanup`: deletions, renames, and doc edits the change leaves behind.
- A bug or cleanup the scope didn't ask for goes under Follow-ups, not in a task.
- Number tasks from T1 through the whole plan. They run top to bottom, each needing only those above it.
- Mark a task "with T<n>" when both can run at once: same type, neither needs the other, and no file in common, tests included. In a set of three or more, each names the first one, and every pair must pass. `agent-plugin:multi-stages-implement` gives each its own checkout, so half-done work in one can't break another.
- If the breakdown lets a milestone start before another merges, its tasks and their tests don't use that one's code.
- **Proves** names the acceptance criteria the task's tests show, at the level the design's Testing gives.
  - Every criterion, with each limit it states, is under Proves or By hand. It's under both only when a test can show just part of it, such as real locking behind a fake store.
  - A criterion that takes several tasks goes on the one that makes it true. One about the docs goes on the `cleanup` task that edits them; reading them is the proof.
  - When a criterion stands for the whole scope, use the scope's check numbers instead, and say so on the line above the table.
  - The command that runs before each PR covers the checks under the breakdown's Every milestone.
  - If the breakdown's criteria have no numbers, number them there (AC1, AC2, … in each milestone) and change nothing else.
- **Design** links each part of the design the task builds, failure cases included. Coders read only what's linked, so every part that needs building is linked by a task.
  - Use one short link per section, its text the number, heading, or table, such as [R1–R2], [flow 3], or [failure 2.3]. Don't list what's in a section that applies whole; name one item only when the rest belongs to another task.
  - Every coder follows Testing, so link it only from a task that builds something only Testing describes, such as a setting that fixes today's date, or that edits the docs it lists.
  - A `refactor` task from the design links its Fit; a task for design kept in the overview links its How it works. If the design doesn't cover a task, leave the cell empty.
- **Watch out** is for what a coder would get wrong without being told: a change that breaks an unexpected test or caller, a step that has to land early, a helper to reuse, which docs to edit. Leave out files and test cases a coder would find anyway; they go stale once an earlier task changes the code. Most tasks need no line; more than two usually means the task is too big.
- **By hand** gives one line per check: what to do, then what you should see. Give a setup once, in the first milestone that needs it; later ones say only what differs.
- Add no behavior, interface, or storage the breakdown and design don't have. For a small gap, log a default and tell the user at Publish. One that would change what they approved goes under Open questions.
