---
name: multi-stages-implement
description: Implement a large feature from its technical plan: milestones in order, each one PR, each built as waves of parallel tasks through the `implement` skill and reviewed through `code-review`. Use when a request is too big for one `implement` run, or when the user says "multi-stage", "waves", "milestones", or "plan then implement".
---

# Multi-stages implement

You orchestrate. Sub-agents implement and review. Every step runs in a new, fresh sub-agent; never reuse or message an earlier one.

## Before starting

- Get the plan: `.context/plans/<slug>/technical-plan.md`. If the user named one, use it. If there's no approved plan for the request, run the `agent-plugin:technical-planning` skill first.
- Run the `agent-plugin:gather-context` skill with the request as its focus. Read `.context/index.md`, the focus file, and the area files the plan touches.
- Read the plan, the breakdown and design docs it links, and the root `AGENTS.md` and any nested ones on the path.
- Run the plan's test command once. If it's already red, stop and tell the user.

## Milestones

Run the plan's milestones in order. Each milestone is one PR. Within a milestone, run its waves in order. Use the plan's waves and tasks as written; don't re-split them.

For each wave:

**IMPLEMENT** (1 sub-agent per task, in parallel)
- Spawn each with `model: "opus"` and `effort: "medium"`.
- Give each the request, its task, the files and test the plan lists for it, the test command, and the plan's path. Tell it context is already gathered in `.context/` and name the focus file. Have it run the `agent-plugin:implement` skill on its task and report the files it changed and the suite output.
- When all return, run the suite yourself. If it's red, send the failure to a new sub-agent for the task that caused it.

**REVIEW** (sub-agent)
- Have it run the `agent-plugin:code-review` skill on the wave's changes, then address every finding and report what it changed.
- Spawn a new review sub-agent after each fix. Loop until it reports no findings.
- Run `agent-plugin:gather-context` again with the same focus so the next wave reads the new code.

When the milestone's last wave is done:

**MILESTONE REVIEW** (sub-agent)
- Have it run the `agent-plugin:code-review` skill on the whole milestone's changes, check them against the milestone's Verify line in the plan, then address every finding and report what it changed. Loop with a new sub-agent until clean.
- Report the milestone to the user. If they asked for PRs, ship it with the `agent-plugin:ship-pr` skill. Wait for the user before starting the next milestone.

## Rules

- Stop and ask the user when a finding needs a product decision, or after the same loop fails three times. Log their answer in `.context/decisions/` as the `agent-plugin:gather-context` skill describes.
- If the code makes a task in the plan wrong, stop and tell the user. Don't rewrite the plan yourself.
- Commit only if the user asked for commits.

## Output

After each milestone: its PR title, one line per wave with its tasks and the tests added, then any findings left unfixed and why.
