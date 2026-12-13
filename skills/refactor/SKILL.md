---
name: refactor
description: Restructure code without changing its behavior, with a CHARACTERIZE → RESTRUCTURE → REVIEW cycle, each phase run by a fresh sub-agent. Use when asked to refactor, restructure, extract, move, rename, or clean up code, or to prepare the code for a feature before building it.
---

# Refactor

You plan and orchestrate. Sub-agents run the phases.

## Before starting

- Run the `agent-plugin:gather-context` skill with the request as its focus, unless your caller says context is already gathered and names the focus file.
- Read `.context/index.md`, the focus file, the area files the request touches, the code to restructure with its callers and tests, any technical docs or parts your caller named, and the root `AGENTS.md` with any nested ones on the path.
- Find the test command and run the suite once. If it's already red, stop and tell the user.
- Write down the target: the end structure and, if this prepares for a feature, what that feature needs from it.
- Split the work into moves, one structural change each (extract, move, rename, inline, delete), each leaving the suite green. Run the cycle once per move.
- If technical docs are the whole job, not background for one task of a plan, also read the `design/` files the design links. Together, the moves cover every numbered scope check, every Blast radius row that changes, and every design rule, failure, and change.

## Spawning a phase

- Spawn a fresh sub-agent for every phase and retry, with `model: "opus"` and `effort: "medium"`. Never reuse or message an earlier one: a phase shouldn't inherit another's reasoning.
- Give it only the user's request, the target, the move, the test command, the relevant file paths, the `.context/` focus and area files to read first, any technical docs and parts your caller named, and, on a retry, the findings to address. Leave out your reasoning and earlier agents' explanations.
- Have it report the files it changed and the suite output. Then run the suite yourself and check the phase did what it must before moving on.

## Cycle

**CHARACTERIZE**
- Write tests, from the outside, for any behavior on the move's path that no test pins. Don't touch production code.
- Every new test must pass against the current code. One that fails has found a bug: report it, don't fix it.
- Skip this phase for deletions, renames, doc edits, and paths already covered.

**RESTRUCTURE**
- Make the move. Don't add behavior, fix bugs, or touch anything outside the move.
- Change a test only to follow a rename or a move, never its assertions.
- The whole suite must stay green.

**REVIEW**
- Give it the request, the target, the move, and the diff. Ask whether any behavior changed, any test was weakened, and the move reaches the target. Findings only, no edits.
- Changed behavior or a weakened test: back to RESTRUCTURE. Uncovered behavior: back to CHARACTERIZE. Clear: start the next move.

After the last move, have a sub-agent run the `agent-plugin:code-review` skill on the whole diff. Send findings about the changed code to RESTRUCTURE and list the rest under Follow-ups.

## Rules

- No behavior changes. Any bug found, even by a characterization test, goes under Follow-ups.
- Stop and ask the user when the target needs a behavior change, or after the same review fails twice.
- Commit only if the user asked for commits.

## Output

When every move is done: one line per move with the tests added, any scope check no test shows and how to check it, then Follow-ups: bugs found and unfixed findings, each with a `path:line` and why.
