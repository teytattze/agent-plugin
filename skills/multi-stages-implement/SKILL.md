---
name: multi-stages-implement
description: Implement a large feature from its technical plan: milestones in order, each one PR, each built in stages, each stage one type of change (refactor, fix, feature, or cleanup), each task through the `refactor` or `implement` skill and each stage through `code-review`. Use when a request is too big for one `implement` run, when it needs restructuring before the feature, or when the user says "multi-stage", "waves", "milestones", or "plan then implement".
---

# Multi-stages implement

You orchestrate. Sub-agents implement and review. Every step runs in a new, fresh sub-agent; never reuse or message an earlier one.

## Before starting

- Get the plan: `.context/plans/<slug>/technical-plan.md`. If the user named one, use it. If there's no approved plan for the request, run the `agent-plugin:technical-planning` skill first. If it decides the change needs no plan, follow the next step it gives instead of this skill.
- Run the `agent-plugin:gather-context` skill with the request as its focus. Read `.context/index.md`, the focus file, and the area files the plan touches.
- Read the plan, the scope, design, and breakdown docs it links (a small change has only some of them), the files in `design/` the design links, and the root `AGENTS.md` and any nested ones on the path.
- If any of those docs holds only a `remote:` link, it's published: read it from its page, as Published docs in the `agent-plugin:gather-context` skill says, and give sub-agents the paths of the temporary copies. If a page was edited on a later day than both the doc's `updated:` date and the one in `published.md`, show the user what you can of the edit and ask whether the plan still stands before running anything from it.
- Run the plan's test command once. If it's already red, stop and tell the user.
- Run this skill's `scripts/task-worktree.sh list`. A line means an earlier run stopped before its parallel tasks were done. Show the user each worktree and what it changed, and ask whether to `collect` it, `remove` it, or leave it. Don't remove one without their yes: it may hold the only copy of that work.

- With no breakdown, the scope's numbered checks are the acceptance criteria, and the PR title is in the plan. With no design, the tags on those checks say how each is tested, and each task gets the scope's path and the pattern to follow (from the plan's Watch out or the breakdown's Changes) instead of design parts. Tell it the scope is background: it covers only the criteria it proves and the Blast radius rows it touches.

## Milestones

Run the plan's milestones in order, or only the ones the user names, if the breakdown says they can start. Each milestone is one PR. Its tasks are the rows of its table, in order. A stage is a run of rows with the same type. Use the plan's tasks as written; don't re-split them.

For each stage:

**IMPLEMENT** (1 sub-agent per task)
- Run the tasks one after another, top to bottom. Run a set marked "with T<n>" in parallel, each in its own worktree (see Parallel tasks). First list the files each will touch, from its design links and the code as it is now. If any overlap, run those one after another too. A shared doc, such as a README that lists commands, doesn't count: tell the tasks to leave it, and have the stage's review update it.
- Spawn each with `model: "opus"` and `effort: "medium"`.
- Give each the request, its task and type, the text of the acceptance criteria it proves, its Watch out lines, the design's Testing section, the test command, and the plan's path. If the task has design links, also give it the paths of those design files and the parts to read and pass on. Tell it context is already gathered in `.context/` and name the focus file. Have it run `agent-plugin:refactor` on a `refactor` or `cleanup` task, or `agent-plugin:implement` on a `fix` or `feature` task, and report the files it changed, the suite output, and its Follow-ups.
- After each task, or each parallel set, run the suite yourself. If it's red, send the failure to a new sub-agent for the task that caused it.

**Parallel tasks**

Each task writes a failing test first. In one checkout that turns every other task's suite red, and reviewers see each other's half-done code. So give each task its own worktree, with this skill's `scripts/task-worktree.sh`, run from the checkout you're building in:
- `start <task>` prints the path of a worktree that holds the current files, uncommitted ones too, and links `.context/`. It sits in the project's `.claude/worktrees/`, as `<this checkout>-<task>`, and commits nothing to the branch. Make all of the set's worktrees before any task starts.
- Files git ignores, such as installed dependencies and `.env`, aren't in it. Install what the suite needs, then run the test command there. If it isn't green, or the suites share something outside the checkout, such as a database or a port, remove the worktrees and run the set one after another.
- Give each sub-agent its worktree's path as the only place to work. Tell it that its own diff is `git add -N . && git diff HEAD -- . ':!.context'` there, to pass both on to every sub-agent it spawns, and not to commit.
- When all return, `collect <path>` each in task order. It applies that worktree's changes to your checkout, and refuses one that another checkout started. If one doesn't apply, the tasks overlapped after all: leave it out and run that task again, alone, on the current files.
- `remove <path>` each worktree once its changes are in, or its task is being run again. Then run the suite: tasks that pass alone can still break each other.

**REVIEW** (sub-agent)
- Have it run the `agent-plugin:code-review` skill on the stage's changes only, not the whole branch. Also ask whether the diff holds anything that isn't the stage's type: a behavior change in a `refactor` or `cleanup` stage, or restructuring of untouched code in a `fix` or `feature` stage.
- Have it address the findings about code the stage changed, undo anything of the wrong type, and report what it changed. It lists every other finding as a Follow-up and leaves it alone.
- Spawn a new review sub-agent after each fix. Loop until it reports no findings to address.
- If this is the milestone's only stage, skip this review: the milestone review covers the same changes. Have that one ask about the stage's type and update the shared docs.
- Run `agent-plugin:gather-context` again with the same focus so the next stage reads the new code. Skip it after the last stage of the last milestone you'll run.

When the milestone's last stage is done:

**MILESTONE REVIEW** (sub-agent)
- Have it run the `agent-plugin:code-review` skill on the whole milestone's changes, run the milestone's By hand steps it can, and mark each of its acceptance criteria met, not met, or not checked, with what showed it. Reading the code isn't enough for met. Not met is a finding. Then have it address the findings about code the milestone changed and report what it changed. The rest are Follow-ups. Loop with a new sub-agent until clean.
- Report the milestone to the user, with any criterion not met or not checked and the By hand steps left for them. If they asked for PRs, ship it with the `agent-plugin:ship-pr` skill, giving it the milestone's PR title. Name the other milestones that can start now, from the breakdown's Can start if there is one: the user can run each in its own session, on its own branch. Here, run one at a time. Wait for the user before starting the next milestone.

## Rules

- Stay in the plan. A task that turns out to need work the plan doesn't have stops the stage: tell the user, don't widen the task.
- Don't act on Follow-ups. Collect them for the output.
- Stop and ask the user when a finding needs a product decision, or when three rounds of a loop in a row still turn up bugs, even different ones. Log their answer in `.context/decisions/` as the `agent-plugin:gather-context` skill describes.
- If the code makes a task in the plan wrong, stop and tell the user. Don't rewrite the plan yourself.
- Commit only if the user asked for commits.

## Output

After each milestone: its PR title, each acceptance criterion with its result, one line per stage with its type, its tasks, and the tests added, then Follow-ups: out-of-scope bugs and cleanups, and findings left unfixed, each with a `path:line` and why.
