---
name: multi-stages-implement
description: Implement a large feature from its technical plan: milestones in order, each one PR, each built in stages, each stage one type of change (refactor, fix, feature, or cleanup), each task through the `refactor` or `implement` skill and each stage through `code-review`. Use when a request is too big for one `implement` run, when it needs restructuring before the feature, or when the user says "multi-stage", "waves", "milestones", or "plan then implement".
---

# Multi-stages implement

You orchestrate. Sub-agents implement and review. Every step runs in a new, fresh sub-agent; never reuse or message an earlier one.

## Before starting

- Get the plan: `.context/plans/<slug>/technical-plan.md`. If the user named one, use it. If there's no approved plan for the request, run the `agent-plugin:technical-planning` skill first.
- Run the `agent-plugin:gather-context` skill with the request as its focus. Read `.context/index.md`, the focus file, and the area files the plan touches.
- Read the plan, the scope, design, and breakdown docs it links, the files in `design/` the design links, and the root `AGENTS.md` and any nested ones on the path.
- Run the plan's test command once. If it's already red, stop and tell the user.

## Milestones

Run the plan's milestones in order. Each milestone is one PR. Its tasks are the rows of its table, in order. A stage is a run of rows with the same type. Use the plan's tasks as written; don't re-split them.

For each stage:

**IMPLEMENT** (1 sub-agent per task)
- Run the tasks one after another, top to bottom. Tasks marked "with T<n>" can run in parallel with it. First list the files each will touch, from its design links and the code as it is now. If any overlap, or one's half-done work would break the other's suite (they share a compiled module, say), run them one after another too.
- Spawn each with `model: "opus"` and `effort: "medium"`.
- Give each the request, its task and type, the text of the breakdown's acceptance criteria it proves, its Watch out lines, the design's Testing section, the test command, and the plan's path. If the task has design links, also give it the paths of those design files and the parts to read and pass on. Tell it context is already gathered in `.context/` and name the focus file. Have it run `agent-plugin:refactor` on a `refactor` or `cleanup` task, or `agent-plugin:implement` on a `fix` or `feature` task, and report the files it changed, the suite output, and its Follow-ups.
- After each task, or each parallel set, run the suite yourself. If it's red, send the failure to a new sub-agent for the task that caused it.

**REVIEW** (sub-agent)
- Have it run the `agent-plugin:code-review` skill on the stage's changes only, not the whole branch. Also ask whether the diff holds anything that isn't the stage's type: a behavior change in a `refactor` or `cleanup` stage, or restructuring of untouched code in a `fix` or `feature` stage.
- Have it address the findings about code the stage changed, undo anything of the wrong type, and report what it changed. It lists every other finding as a Follow-up and leaves it alone.
- Spawn a new review sub-agent after each fix. Loop until it reports no findings to address.
- Run `agent-plugin:gather-context` again with the same focus so the next stage reads the new code.

When the milestone's last stage is done:

**MILESTONE REVIEW** (sub-agent)
- Have it run the `agent-plugin:code-review` skill on the whole milestone's changes, run the milestone's By hand steps it can, and mark each of its acceptance criteria in the breakdown met, not met, or not checked, with what showed it. Reading the code isn't enough for met. Not met is a finding. Then have it address the findings about code the milestone changed and report what it changed. The rest are Follow-ups. Loop with a new sub-agent until clean.
- Report the milestone to the user, with any criterion not met or not checked and the By hand steps left for them. If they asked for PRs, ship it with the `agent-plugin:ship-pr` skill, giving it the milestone's PR title from the breakdown. Wait for the user before starting the next milestone.

## Rules

- Stay in the plan. A task that turns out to need work the plan doesn't have stops the stage: tell the user, don't widen the task.
- Don't act on Follow-ups. Collect them for the output.
- Stop and ask the user when a finding needs a product decision, or after the same loop fails three times. Log their answer in `.context/decisions/` as the `agent-plugin:gather-context` skill describes.
- If the code makes a task in the plan wrong, stop and tell the user. Don't rewrite the plan yourself.
- Commit only if the user asked for commits.

## Output

After each milestone: its PR title, each acceptance criterion with its result, one line per stage with its type, its tasks, and the tests added, then Follow-ups: out-of-scope bugs and cleanups, and findings left unfixed, each with a `path:line` and why.
