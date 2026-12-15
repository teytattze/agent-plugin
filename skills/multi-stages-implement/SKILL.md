---
name: multi-stages-implement
description: Implement a large feature from its technical plan: milestones in order, each one PR, each built in stages, each stage one type of change (refactor, fix, feature, or cleanup), each task through the `refactor` or `implement` skill and each stage through `code-review`. Use when a request is too big for one `implement` run, when it needs restructuring before the feature, or when the user says "multi-stage", "waves", "milestones", or "plan then implement".
---

# Multi-stages implement

You orchestrate. Each step runs in its own fresh sub-agent; never reuse or message an earlier one.

## Before starting

- Get the plan: the one the user named, or `.context/plans/<slug>/technical-plan.md`. If the request has no approved plan, run the `agent-plugin:technical-planning` skill first. If it decides none is needed, follow its next step instead of this skill.
- Run the `agent-plugin:gather-context` skill with the request as its focus.
- Read `.context/index.md`, the focus file, the area files the plan touches, the plan, any scope, design, and breakdown docs it links, the `design/` files the design links, and the root `AGENTS.md` with any nested ones on the path.
- If one of those docs holds only a `remote:` link, read it from its page, as Published docs in the `agent-plugin:gather-context` skill says, and give sub-agents the paths of the temporary copies. If the page was edited on a later day than both the doc's `updated:` date and the one in `published.md`, show the user what you can of the edit and ask whether the plan still stands before running any of it.
- With no breakdown, if the scope's Constraints name a part of a split that has to merge first, and it hasn't, stop and tell the user. With one, its Can start says which milestones wait.
- Run the plan's test command once. If it's already red, stop and tell the user.
- Run this skill's `scripts/task-worktree.sh list`. It lists worktrees left by interrupted runs. Show the user each one's changes and ask whether to `collect`, `remove`, or leave it. Never remove one without their yes: it may hold the only copy of that work.
- With no breakdown, the scope's numbered checks are the acceptance criteria, and the PR title is in the plan.
- With no design, the tags on the scope's checks say how each is tested. Instead of design parts, give each task the pattern to follow (from the plan's Watch out or the breakdown's Changes) and the scope's path. Tell it the scope is background: it covers only the criteria it proves and the Blast radius rows it touches.

## Milestones

Run the plan's milestones in order, or only those the user names, if the breakdown says they can start. Each milestone is one PR. Its tasks are its table's rows, in order and as written; don't re-split them. A stage is a run of rows with the same type.

For each stage:

**IMPLEMENT** (1 sub-agent per task)
- Run the tasks in order, one at a time, but run a set marked "with T<n>" in parallel (see Parallel tasks).
- Before running a set, list the files each task will touch, from its design links and the current code. Run any that overlap one at a time too. Shared docs, such as a README that lists commands, don't count: tell the tasks to leave them for the stage's review to update.
- Spawn each with `model: "opus"` and `effort: "medium"`. Give it:
  - the request, its task and type, the text of the acceptance criteria it proves, and its Watch out lines
  - the design's Testing section, the test command, and the plan's path
  - if it has design links, the paths of those files and the parts to read and pass on
  - the focus file's name, and that context is already gathered in `.context/`
- Have it run `agent-plugin:refactor` for a `refactor` or `cleanup` task, or `agent-plugin:implement` for a `fix` or `feature` task, and report the files it changed, the suite output, and its Follow-ups.
- After each task or parallel set, run the suite yourself. If it's red, send the failure to a new sub-agent for the task that caused it.

**Parallel tasks**

Each task turns the suite red while it builds and when it breaks code to prove its tests. In one checkout, that turns every task's suite red, and reviewers see other tasks' half-done code. So give each task its own worktree with this skill's `scripts/task-worktree.sh`, run from the checkout you're building in:
- `start <task>` prints the path of a new worktree, `<this checkout>-<task>` in the project's `.claude/worktrees/`. It holds the current files, uncommitted ones too, links `.context/`, and commits nothing to the branch. Make all of the set's worktrees before any task starts.
- Files git ignores, such as installed dependencies and `.env`, aren't in it. Install what the suite needs and run the test command there. If it isn't green, or the suites share something outside the checkout, such as a database or a port, remove the worktrees and run the tasks one at a time.
- Give each sub-agent its worktree's path as the only place to work, and the command for its own diff there, `git add -N . && git diff HEAD -- . ':!.context'`. Tell it to pass both on to every sub-agent it spawns, and not to commit.
- When all return, `collect <path>` each in task order to apply its changes to your checkout. It refuses a worktree another checkout started. If one doesn't apply, the tasks overlapped: leave it out and rerun that task alone on the current files.
- `remove <path>` each worktree once its changes are in or its task is being rerun. Then run the suite: tasks that pass alone can still break each other.

**REVIEW** (sub-agent)
- Have it run the `agent-plugin:code-review` skill on the stage's changes only. Also ask for anything that isn't the stage's type: a behavior change in a `refactor` or `cleanup` stage, or restructuring of untouched code in a `fix` or `feature` stage.
- Have it address the findings about code the stage changed, undo anything of the wrong type, report what it changed, and list the other findings as Follow-ups, unfixed.
- After each fix, spawn a new review sub-agent, until one has no findings to address.
- If this is the milestone's only stage, skip this review. Have the milestone review also check the stage's type and update the shared docs.
- Run `agent-plugin:gather-context` again with the same focus so the next stage reads the new code, except after the last stage you'll run.

When the milestone's last stage is done:

**MILESTONE REVIEW** (sub-agent)
- Have it run the `agent-plugin:code-review` skill on the whole milestone's changes and do the By hand steps it can.
- Have it mark each acceptance criterion met, not met, or not checked, with what showed it. Reading the code isn't enough for met. Not met is a finding.
- Then have it address the findings about code the milestone changed and report what it changed. The rest are Follow-ups. Loop with a new sub-agent until clean.
- Report the milestone to the user, with any criterion not met or not checked and the By hand steps left for them. If they asked for PRs, ship it with the `agent-plugin:ship-pr` skill and the milestone's PR title.
- Name the other milestones that can start now, from the breakdown's Can start if there is one. The user can run each in its own session and branch; here, run one at a time. Wait for the user before starting the next.

## Rules

- If a task needs work the plan doesn't have, or the code makes a planned task wrong, stop and tell the user. Don't widen the task or rewrite the plan yourself.
- Don't act on Follow-ups. Collect them for the output.
- Stop and ask the user when a finding needs a product decision, or when three loop rounds in a row find bugs, even different ones. Log their answer in `.context/decisions/` as the `agent-plugin:gather-context` skill describes.
- Commit only if the user asked for commits.

## Output

After each milestone: its PR title, each acceptance criterion with its result, one line per stage with its type, tasks, and tests added, then Follow-ups: out-of-scope bugs and cleanups, and unfixed findings, each with a `path:line` and why.
