---
name: implement
description: Implement a feature or bug fix test-first with a RED → GREEN → REVIEW → REFACTOR → REVIEW cycle, each phase run by a fresh sub-agent. Use when asked to implement, build, add, or fix behavior in a codebase that has tests or should have them, or when the user says "TDD", "test-first", or "red-green-refactor".
---

# Implement

You plan and orchestrate. Sub-agents run the phases.

## Before starting

- Run the `agent-plugin:gather-context` skill with the request as its focus, unless your caller says context is already gathered and names the focus file.
- Read `.context/index.md`, the focus file, the area files the request touches, the code and tests the slices touch, any technical docs or parts your caller named, and the root `AGENTS.md` with any nested ones on the path.
- Find the test command and run the suite once. If it's already red, stop and tell the user.
- Split the work into slices, one observable behavior each, and run the cycle once per slice.
- If technical docs are the whole job, not background for one task of a plan, also read the `design/` files the design links. Together, the slices cover every numbered scope check, every Blast radius row that changes, and every design rule, failure, and change. Make doc edits after the last slice, in their own sub-agent, with no test.

## Spawning a phase

- Spawn a fresh sub-agent for every phase and retry, with `model: "opus"` and `effort: "medium"`. Never reuse or message an earlier one: a phase shouldn't inherit another's reasoning.
- Give it only the user's request, the slice, the test command, the relevant file paths, the `.context/` focus and area files to read first, any technical docs and parts your caller named, and, on a retry, the findings to address. Leave out your reasoning and earlier agents' explanations.
- Have it report the files it changed and the suite output. Then run the suite yourself and check the phase did what it must before moving on.

## Cycle

**RED**
- Write the smallest test that pins the slice's behavior from the outside. For a bug, reproduce it. Don't touch production code.
- The test must fail on an assertion about the missing behavior, not on an import, syntax, or setup error.

**GREEN**
- Write the least code that passes the test: no extra features, no cleanup, no test edits.
- The whole suite must be green.

**REVIEW** (correctness)
- Give it the request, the slice, and the diff. Ask whether the code is correct and the tests cover what the user asked for, including edge cases and errors. Findings only, no edits.
- Missing or wrong test: back to RED. Wrong code: back to GREEN. Clear: continue.

**REFACTOR**
- Improve names, remove duplication, and reuse existing code, only in what this slice added or changed. Don't change behavior or weaken the tests.
- The whole suite must stay green.

**REVIEW** (quality)
- Have it run the `agent-plugin:code-review` skill on the diff. Findings only, no edits.
- Real findings about code this slice added or changed: bugs back to GREEN, the rest to REFACTOR. Findings about other code: Follow-ups. Clear: start the next slice.

## Rules

- List bugs and cleanups outside the request under Follow-ups; don't fix them.
- If a slice needs existing code restructured first, stop and tell the user what's in the way. That's `agent-plugin:refactor`'s job, not GREEN's.
- No phase edits a test to make it pass. Send a wrong test back to RED with the reason.
- Stop and ask the user when a finding needs a product decision, or after the same review fails twice.
- Commit only if the user asked for commits.

## Output

When every slice is done: one line per slice with the tests added, any scope check no test shows and how to check it, then Follow-ups: out-of-scope bugs and cleanups, and unfixed findings, each with a `path:line` and why.
