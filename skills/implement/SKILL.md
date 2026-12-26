---
name: implement
description: Implement a feature, bug fix, or refactor with tests in a LIST → BUILD → MOVE & CUT → PROVE → REVIEW → FIX flow, where one sub-agent builds the whole task, a fresh one moves misplaced changes and cuts what isn't needed, and another reviews it. Use when asked to implement, build, add, or fix behavior, or to refactor, restructure, extract, move, rename, or clean up code without changing its behavior, in a codebase that has tests or should have them.
---

# Implement

List every behavior, have one sub-agent build and test them all, have a fresh one put the change in the right place, cut what isn't needed, and prove the tests catch a break, then get a fresh review. You plan and orchestrate. The agent that builds keeps its context from design to green suite; the agents after it never see its reasoning.

If the user asks for TDD or test-first, have BUILD write each behavior's failing test before its code. The rest of the flow stays the same.

## Before starting

- Run the `agent-plugin:gather-context` skill with the request as its focus, unless your caller says context is already gathered and names the focus file.
- Read `.context/index.md`, the focus file, the area files the request touches, the code and tests it will use or change, any technical docs or parts your caller named, and the root `AGENTS.md` with any nested ones on the path.
- Find the test command and run the suite once, timing it. If it's already red, stop and tell the user. If it takes more than about a minute, find which tests are slow and how to run one file or one test, and follow Slow suites.
- If technical docs are the whole job, not background for one task of a plan, also read the `design/` files the design links.

## Spawning a sub-agent

- Spawn a fresh sub-agent for BUILD, for MOVE & CUT, for every REVIEW, and for every FIX, with `model: "opus"` and `effort: "medium"`. Never reuse or message an earlier one.
- Give it only the user's request, the behavior list, the test command, the relevant file paths, the `.context/` focus and area files to read first, and any technical docs and parts your caller named. Leave out your reasoning and earlier agents' explanations.
- Have BUILD, MOVE & CUT, and FIX each report the files they changed and the suite output. BUILD adds how each `bug` test failed before the fix. MOVE & CUT adds what it moved or cut and why, and what PROVE showed. FIX adds what PROVE showed. Then run the suite yourself before moving on.

## Slow suites

When the whole suite takes more than about a minute, these replace "the whole suite" below. Give them to every sub-agent, with the slow tests and the commands to run one file or one test.

- Sub-agents run the fast tests freely, and a slow test only when it covers code they changed. They never run the whole suite.
- You run the whole suite once after each sub-agent that changed code or tests reports, before moving on. If it's red, the failures are must-fix findings for the next FIX.
- Test each behavior at the fastest level that can really show it. Add a slow test only for what a fast one can't show, such as real database behavior. A faster level means testing less of the code, never going around the setup or fixtures the project's tests use.
- When only slow tests cover several behaviors, make breaks that don't affect each other together, and run those tests once. Each test must still fail on its own behavior's assertion; if one doesn't, break that behavior alone.
- Never skip a slow test to save time, or replace it with a mock. If one can't run here, say so in the output.

## Flow

Run it once for the whole task. If the task is too big for one agent to build, split it into parts that each work on their own, and run the flow once per part.

**LIST** (you)
- Write down every behavior the request needs, including edge cases and errors, each as one outcome a test can observe from the outside. Include what happens when saved data refers to a record that has since been edited or deleted. Mark each one `feature`, `bug`, or `keep`.
- `keep` is behavior that exists today and must not change, on the path of code the task restructures. For a refactor, it's the whole list: also write down the target structure the code should have when you're done. Cover each limit from both sides, each rounding both up and down, and each place where copies being merged differ, as far as real inputs can reach them, and what a failure partway through a write leaves behind.
- If technical docs are the whole job, the list covers every numbered scope check, every Blast radius row that changes, and every design rule, failure, and change. List their doc edits separately: they need no test.

**BUILD** (1 sub-agent)
- Design for the whole list before writing code. Reuse what the codebase already has.
- For a `bug`, first write a test that reproduces it, and see it fail on an assertion about the wrong behavior, not on an import, syntax, or setup error. Then fix it.
- For a `feature`, write code and tests in any order, in small steps, running the related tests often.
- For a `keep`, write its test before touching the code it covers, and see it pass against the current code. If it fails because the code has a bug, don't fix the bug: report it and leave that test out. Then restructure in small steps, running the related tests after each.
- Move existing logic as written. Don't rewrite a condition, a rounding, or the order of checks into a form you believe is equivalent: it rarely is for every input.
- If the task merges or rewrites existing logic, compare old and new directly. Copy the original code to a temporary folder before the first change. After the last, call both with the same large set of generated inputs, including values at and between each limit and missing, `null`, and wrong-type values in arguments and saved data, and compare what they return, throw, and change. A difference is changed behavior: fix the new code. Delete the copy when done.
- Test every behavior on the list from the outside. Expected values come from the request, or for a `keep`, from reading the code as it was before the task, not from running the code.
- Clean up before finishing: names, duplication, dead code. Touch only code this task added or changed.
- Make any listed doc edits last.
- The whole suite must be green.

**MOVE & CUT** (1 fresh sub-agent)
- Give it the diff, and how each `bug` test failed before the fix. The goal is the smallest change that still delivers the whole list and reads clearly.
- First ask whether the change is in the right place. Find where the codebase already owns this behavior, from its written rules, module boundaries, and how similar code is done. Signs it's in the wrong place: the same guard or special case in several callers, a layer doing another layer's job, a value corrected after it's produced instead of where it's produced, data passed through code that doesn't use it, a base or shared class holding one feature's logic, or a caller making a decision that belongs to the code it calls. Move the change to where the behavior belongs, and undo what that makes unnecessary, if the result is smaller, fixes a broken rule or boundary, or is about the same size and puts the logic with the code that owns that job. If nothing owns it yet, that can be a new class or file. Don't move code that is only a matter of taste: name the sign it shows and the owner. If that means restructuring code the task didn't need to touch, leave it and report it.
- Then go through every hunk, tests included, and ask which listed behavior or doc edit, or for a refactor which part of the target structure, needs it. Undo the hunk if none does: unrelated edits, reformatting, renames, and comments on code the task didn't need to touch.
- In what's left, cut what the task doesn't need: options, parameters, and config nobody uses, abstractions with one user, checks for cases that can't happen, dead code, duplicate tests, and code that the codebase, the standard library, or an installed dependency already covers.
- Never cut a listed behavior, its test, or its error handling, validation at a boundary, or a security check. If you can't tell whether something is needed, keep it and report it.
- Simpler means less to understand, not fewer lines. Don't compress clear code, drop a name that explains something, or break the repo's written rules.
- Apart from moving a change to its right place, touch only what this task added or changed. Leave the logic of code moved or merged from existing code as BUILD wrote it: its comparison with the original is already done. If you change any other logic that replaced existing code, compare old and new again as BUILD does, with the original taken from the diff, and undo the change if it adds a difference the request didn't ask for that real data or a real caller can reach.
- Run the related tests after each move or cut, and undo one that turns a test red. Change a test only to follow a move, keeping what it checks. If nothing needs moving or cutting, say so and go on to PROVE.

**PROVE** (the same sub-agent as MOVE & CUT, or as FIX, before it reports)
- For each `feature` or `keep` behavior, break the production code that delivers it and check that its test fails on an assertion about that behavior. One break can cover several behaviors. A `bug` is already proved by its failing test, unless MOVE & CUT changed that test or the fix.
- After each break, run only the tests that should catch it, by file or name, never the whole suite.
- If the test still passes, fix the test and prove it again.
- Make and undo each break by editing the code. Don't use `git checkout`, `git restore`, or `git stash`: they can lose uncommitted work.
- With every break undone, the whole suite must be green again. Report each behavior with its test, the break, and the failure.

**REVIEW** (1 fresh sub-agent)
- Give it the request, the behavior list, the diff, and what PROVE showed, but not what MOVE & CUT moved or cut. Findings only, no edits.
- Ask whether the list misses anything the user asked for, whether the tests cover the list, and whether the code is correct. Then have it go through the checks in the `agent-plugin:code-review` skill itself, without spawning sub-agents.
- Have it mark each finding "must fix" or "note". Must fix: a missing or wrong behavior, any change to behavior the request didn't ask to change, a bug, security hole, or broken written rule in code this task added or changed, a listed behavior with no test that would catch a break, a doc this task made wrong (not `.context/`, which `gather-context` refreshes), or code this task added that should be deleted or replaced with something that already exists. Everything else is a note, including problems the code already had.
- A must-fix bug needs a trigger from normal use: something a user can enter, or a record the code refers to being edited or deleted, even if today's data has no such case. Trust the format of the project's own data: malformed records, and kinds of values it has never held, are notes.
- Any must fix: FIX. None: done. Notes go under Follow-ups; they never start a FIX.

**FIX** (1 sub-agent)
- Give it the diff and all the must-fix findings at once. It fixes them, adds any missing test, and runs PROVE on every test it added or changed, starting from a failing test when the finding is a bug. For a `keep`, the expected result comes from the code before the task, read from the diff, not from what the new code does.
- The whole suite must be green. If it changed production code, run REVIEW again with a fresh sub-agent. If it changed only tests or docs, check them yourself instead: each finding is answered, PROVE covered each new or changed test, and no test was weakened.

## Rules

- Stay in scope. Don't fix bugs or clean up code the request didn't ask about. List them under Follow-ups.
- If the task can't be built without restructuring existing code first, list the behavior on that path as `keep` and have BUILD restructure before adding anything. If the restructuring is too big for the same run, stop and say so.
- Don't change a behavior the request didn't ask to change. A bug found along the way goes under Follow-ups, including one a `keep` test exposed.
- Never weaken a test to make it pass. Change an existing test only when the request changes the behavior it pins, and report why, or to follow a rename or a move.
- Stop and ask the user when a finding needs a product decision, or when a second FIX still leaves a must-fix finding.
- Commit only if the user asked for commits.

## Output

When the task is done: one line per behavior with its test and how it was proved, any scope check no test shows and how to check it, then Follow-ups: out-of-scope bugs and cleanups, and unfixed findings, each with a `path:line` and why.
