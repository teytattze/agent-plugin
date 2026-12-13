---
name: refactor
description: Restructure code without changing its behavior, with a CHARACTERIZE → RESTRUCTURE → REVIEW cycle, each phase run by a fresh sub-agent. Use when asked to refactor, restructure, extract, move, rename, or clean up code, or to prepare the code for a feature before building it.
---

# Refactor

Pin the current behavior, change the structure, prove the behavior didn't move. You plan and orchestrate. Every phase runs in a new, fresh sub-agent, so no phase inherits the reasoning of the one before it.

## Before starting

- Run the `agent-plugin:gather-context` skill with the request as its focus, unless your caller says context is already gathered and names the focus file. Read `.context/index.md`, the focus file, and the area files the request touches to find the code to restructure, its callers, and its tests.
- Read the request, any technical docs or parts of them your caller named, and the code it touches. Read the root `AGENTS.md` and any nested ones on the path.
- Find the test command. Run the suite once. If it's already red, stop and tell the user.
- Write down the target: the structure the code should have when you're done, and, if this prepares for a feature, what that feature needs from it.
- Split the work into moves: one structural change each (extract, move, rename, inline, delete), each leaving the suite green. Run the cycle once per move.
- If you were given technical docs as the whole job, not as background for one task of a plan, read the files in `design/` the design links too. The moves together cover each numbered check in the scope, each Blast radius row that changes, and each rule, failure, and change in the design.

## Spawning a phase

- Spawn a new sub-agent for every phase, including every retry. Never reuse or message an earlier one.
- Spawn it with `model: "opus"` and `effort: "medium"`.
- Give it only what it needs: the user's request, the target, the move, the test command, the relevant file paths, the `.context/` focus and area files to read first, any technical docs and parts your caller named, and, on a retry, the findings it must address. Don't pass your own reasoning or earlier agents' explanations.
- Tell it to report the files it changed and the suite output.
- After it returns, run the suite yourself and check the result matches what the phase requires before moving on.

## Cycle

**CHARACTERIZE** (sub-agent)
- Find the behavior on the move's path that no test pins. Write tests for it from the outside. Don't touch production code.
- Every new test must pass against the current code. A test that fails has found a bug: report it, don't fix it.
- Skip this phase if the path is already covered, and for deletions, renames, and doc edits.

**RESTRUCTURE** (sub-agent)
- Make the move. Don't add behavior, don't fix bugs, don't touch anything outside the move.
- Don't edit a test's assertions. Change a test only to follow a rename or a move.
- The whole suite must stay green.

**REVIEW** (sub-agent)
- Give it the request, the target, the move, and the diff. Ask whether any behavior changed, whether any test was weakened, and whether the move reaches the target. Findings only, no edits.
- Changed behavior or a weakened test: back to RESTRUCTURE. Uncovered behavior: back to CHARACTERIZE. Clear: start the next move.

After the last move, have a sub-agent run the `agent-plugin:code-review` skill on the whole diff. Send findings about the changed code to RESTRUCTURE. List the rest under Follow-ups.

## Rules

- No behavior changes. A bug you find goes under Follow-ups, including one a characterization test exposed.
- Stop and ask the user when the target needs a behavior change to reach, or after the same review fails twice.
- Commit only if the user asked for commits.

## Output

When every move is done: one line per move with the tests added, any scope check no test shows and how to check it, then Follow-ups: bugs found and findings left unfixed, each with a `path:line` and why.
