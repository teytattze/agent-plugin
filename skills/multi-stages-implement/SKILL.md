---
name: multi-stages-implement
description: Implement a large change in stages from an approved plan: the work runs as waves of parallel tasks, each wave one type of change (refactor, fix, feature, or cleanup), each task through the `refactor` or `implement` skill and each wave through `code-review`. Use when a request is too big for one `implement` run, when it needs restructuring before the feature, or when the user says "multi-stage", "waves", or "plan then implement".
---

# Multi-stages implement

You orchestrate. Sub-agents implement and review. Every step runs in a new, fresh sub-agent; never reuse or message an earlier one.

## Before starting

- Run the `agent-plugin:gather-context` skill with the request as its focus. Read `.context/index.md`, the focus file, and the area files the request touches.
- Get the plan. If the user gave one from `agent-plugin:plan-code-changes`, use it. Otherwise run that skill on the request.
- Show the user the waves you'll run (below) and wait for approval before changing anything.
- Read the root `AGENTS.md` and any nested ones on the path.
- Find the test command. Run the suite once. If it's already red, stop and tell the user.

## Waves

Group the plan's steps into a sequence of waves. Each wave is a set of tasks that:
- share one type: `refactor`, `fix`, `feature`, or `cleanup`;
- can run in parallel: no task needs another task in the same wave, and no two tasks touch the same files;
- depend only on earlier waves.

Run every `refactor` wave first, then `fix`, then `feature`, then `cleanup`.

For each wave, in order:

**IMPLEMENT** (1 sub-agent per task, in parallel)
- Spawn each with `model: "opus"` and `effort: "medium"`.
- Give each the request, its task and type, the test command, and the relevant file paths. Tell it context is already gathered in `.context/` and name the focus file. Have it run `agent-plugin:refactor` on a `refactor` or `cleanup` task, or `agent-plugin:implement` on a `fix` or `feature` task, and report the files it changed, the suite output, and its Follow-ups.
- When all return, run the suite yourself. If it's red, send the failure to a new sub-agent for the task that caused it.

**REVIEW** (sub-agent)
- Have it run the `agent-plugin:code-review` skill on the wave's changes only, not the whole branch. Also ask whether the diff holds anything that isn't the wave's type: a behavior change in a `refactor` or `cleanup` wave, or restructuring of untouched code in a `fix` or `feature` wave.
- Have it address the findings about code the wave changed, undo anything of the wrong type, and report what it changed. It lists every other finding as a Follow-up and leaves it alone.
- Spawn a new review sub-agent after each fix. Loop until it reports no findings to address, then close the wave.

**CHECKPOINT**
- If the user asked for commits, commit the wave on its own, with its type as the commit prefix. Otherwise record the wave's changed files so the next review can tell this wave's changes from the next one's.
- Run `agent-plugin:gather-context` again with the same focus so the next wave reads the new code, then start the next wave.

## Rules

- Stay in the plan. A task that turns out to need work the plan doesn't have stops the wave: tell the user and replan, don't widen the task.
- Don't act on Follow-ups. Collect them for the output.
- Stop and ask the user when a finding needs a product decision, or after the same loop fails three times.
- Commit only if the user asked for commits.

## Output

When every wave is done: one line per wave with its type, its tasks, and the tests added, then Follow-ups: out-of-scope bugs and cleanups, and findings left unfixed, each with a `path:line` and why. If the `refactor` waves could ship on their own ahead of the rest, say so.
