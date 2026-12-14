---
name: refactor
description: Restructure code without changing its behavior, in a LIST → PIN → RESTRUCTURE → REVIEW → FIX flow, where one sub-agent pins the behavior and makes every move, and a fresh one reviews it. Use when asked to refactor, restructure, extract, move, rename, or clean up code, or to prepare the code for a feature before building it.
---

# Refactor

List the moves, have one sub-agent pin the current behavior and make them all in small green steps, then get a fresh review that the behavior didn't change. You plan and orchestrate. The agent that restructures keeps its context from the first test to the last move; the agent that reviews never sees its reasoning.

## Before starting

- Run the `agent-plugin:gather-context` skill with the request as its focus, unless your caller says context is already gathered and names the focus file.
- Read `.context/index.md`, the focus file, the area files the request touches, the code to restructure with its callers and tests, any technical docs or parts your caller named, and the root `AGENTS.md` with any nested ones on the path.
- Find the test command and run the suite once. If it's already red, stop and tell the user.
- If technical docs are the whole job, not background for one task of a plan, also read the `design/` files the design links.

## Spawning a sub-agent

- Spawn one fresh sub-agent for PIN and RESTRUCTURE together, and a fresh one for every REVIEW and every FIX, with `model: "opus"` and `effort: "medium"`. Never reuse or message an earlier one.
- Give it only the user's request, the target, the list of moves, the test command, the relevant file paths, the `.context/` focus and area files to read first, and any technical docs and parts your caller named. Leave out your reasoning and earlier agents' explanations.
- Have the ones that edit report the files they changed, the tests they added, any bugs they found, the suite output after PIN and after the last move, and what the old-and-new comparison covered and found. Then run the suite yourself before moving on.

## Flow

Run it once for the whole refactor. If it's too big for one agent, split it into parts that each leave the code working, and run the flow once per part.

**LIST** (you)
- Write down the target: the structure the code should have when you're done, and, if this prepares for a feature, what that feature needs from it.
- List the moves that get there, in order: one structural change each (extract, move, rename, inline, delete), each leaving the suite green.
- If technical docs are the whole job, the moves together cover every numbered scope check, every Blast radius row that changes, and every design rule, failure, and change.

**PIN** (1 sub-agent)
- Before touching production code, find the behavior on the moves' path that no test pins. Write tests for it from the outside, at a level the moves won't change. Cover each limit from both sides, each rounding both up and down, and each place where copies being merged differ, as far as real inputs can reach them.
- Every new test must pass against the current code. If one fails because the code has a bug, don't fix the bug: report it, and leave that test out.
- Check that each new test can fail: break the code it pins, see it fail on an assertion, then undo the break by editing. Don't use `git checkout`, `git restore`, or `git stash`: they can lose uncommitted work.
- Skip this step for a path that's already covered, and for deletions of unused code, renames, and doc edits.

**RESTRUCTURE** (the same sub-agent)
- Make the moves one at a time, in order. Run the related tests after each move and the whole suite after the last. If a move turns them red, fix or undo that move before starting the next.
- When copies being merged differ, keep the difference in the caller that needs it if it reads naturally there. Otherwise make it an option that names the difference and that every caller passes. Don't give it a default: an unset option can quietly change the callers that don't use it.
- If the moves merge or rewrite logic, compare the old and new code directly. Copy the original code to a temporary folder before the first move. After the last, call both with the same large set of generated inputs, including missing, `null`, and wrong-type values in arguments and saved data, and compare what they return, throw, and change. A difference is changed behavior: fix the new code. Delete the copy when done.
- Don't add behavior, don't fix bugs, don't touch anything outside the moves.
- Don't edit a test's assertions. Change a test only to follow a rename or a move.

**REVIEW** (1 fresh sub-agent)
- Give it the request, the target, the moves, the diff, and the tests PIN added. Findings only, no edits.
- Ask whether any behavior changed, whether any test was weakened, whether any behavior on the path is still unpinned, and whether the moves reach the target. Then have it go through the checks in the `agent-plugin:code-review` skill itself, without spawning sub-agents.
- Have it mark each finding "must fix" or "note". Must fix: changed behavior, a weakened test, a bug or broken written rule this refactor added, a doc it made wrong, a target not reached, or unpinned behavior on its path that real inputs can reach. Everything else is a note, including bugs the code already had and behavior no real input can reach.
- Any must fix: FIX. None: done. Notes go under Follow-ups; they never start a FIX.

**FIX** (1 sub-agent)
- Give it the diff and all the must-fix findings at once. It follows the PIN and RESTRUCTURE rules.
- For unpinned behavior, the expected result comes from the code before the refactor, which it reads from the diff, not from what the new code does.
- The whole suite must be green. If it changed production code, run REVIEW again with a fresh sub-agent. If it changed only tests or docs, check them yourself instead: each finding is answered, each new test was seen to fail, and no existing assertion changed.

## Rules

- No behavior changes. A bug you find goes under Follow-ups, including one a PIN test exposed.
- Stop and ask the user when the target needs a behavior change to reach, or when a second FIX still leaves a must-fix finding.
- Commit only if the user asked for commits.

## Output

When the refactor is done: one line per move, the tests added, any scope check no test shows and how to check it, then Follow-ups: bugs found and unfixed findings, each with a `path:line` and why.
