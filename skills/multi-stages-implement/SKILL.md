---
name: multi-stages-implement
description: Implement a large feature in stages: the work runs as waves of parallel tasks, each task through the `implement` skill and each wave through `code-review`. Use when a request is too big for one `implement` run, or when the user says "multi-stage", "waves", or "plan then implement".
---

# Multi-stages implement

You orchestrate. Sub-agents implement and review. Every step runs in a new, fresh sub-agent; never reuse or message an earlier one.

## Before starting

- Run the `agent-plugin:gather-context` skill with the request as its focus. Read `.agent-plugin/context/index.md`, the focus file, and the area files the request touches.
- Read the root `AGENTS.md` and any nested ones on the path. Project docs are under `.agent-plugin/` when `.agent-plugin/AGENTS.md` exists, mirroring the repo's paths, and at the repo root otherwise.
- Find the test command. Run the suite once. If it's already red, stop and tell the user.

## Waves

Break the request into a sequence of waves. Each wave is a set of tasks that:
- can run in parallel: no task needs another task in the same wave, and no two tasks touch the same files;
- depend only on earlier waves.

For each wave, in order:

**IMPLEMENT** (1 sub-agent per task, in parallel)
- Spawn each with `model: "opus"` and `effort: "medium"`.
- Give each the request, its task, the test command, and the relevant file paths. Tell it context is already gathered in `.agent-plugin/context/` and name the focus file. Have it run the `agent-plugin:implement` skill on its task and report the files it changed and the suite output.
- When all return, run the suite yourself. If it's red, send the failure to a new sub-agent for the task that caused it.

**REVIEW** (sub-agent)
- Have it run the `agent-plugin:code-review` skill on the wave's changes, then address every finding and report what it changed.
- Spawn a new review sub-agent after each fix. Loop until it reports no findings.
- Run `agent-plugin:gather-context` again with the same focus so the next wave reads the new code, then start the next wave.

## Rules

- Stop and ask the user when a finding needs a product decision, or after the same loop fails three times.
- Commit only if the user asked for commits.

## Output

When every wave is done: one line per wave with its tasks and the tests added, then any findings left unfixed and why.
