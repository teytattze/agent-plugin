---
name: plan-code-changes
description: Plan a code change before writing it: map the code it touches, check whether the current structure fits it, then write a plan of the files to change, the ordered steps typed as refactor, fix, feature, or cleanup, the tests, and the open questions. Read-only. Use when asked to plan, scope, or design a change, or "what would it take to" do something, before implementing.
---

# Plan changes

Plan the change. Don't make it. The argument is the request.

## Before starting

- Run the `agent-plugin:gather-context` skill with the request as its focus. Read `.context/index.md`, the focus file, and the area files the request touches.
- Read the root `AGENTS.md` and any nested ones on the path.
- Read the code the change touches yourself. Trace the real flow end to end, and find every caller of anything you plan to change.

## Rules

- Read-only. Don't edit, commit, or install anything.
- Reuse what the codebase already has before planning anything new. Follow its existing conventions.
- Check the fit before writing steps: can the current structure take this change as it is? If not, plan the restructuring as `refactor` steps ahead of the steps that need it. Don't hide it inside a `feature` step.
- Every step has exactly one type. Split a step that needs two.
  - `refactor`: changes structure, not behavior. The suite stays green throughout.
  - `fix`: corrects existing behavior. Starts from a test that reproduces the bug.
  - `feature`: adds behavior. Starts from a failing test for it.
  - `cleanup`: deletions, renames, and doc edits the change leaves behind.
- Order the steps `refactor`, then `fix`, then `feature`, then `cleanup`, and in dependency order within a type. A `fix` the request didn't ask for goes under Follow-ups, not Steps.
- Each `fix` or `feature` step is one observable behavior, small enough for one `agent-plugin:implement` slice. Each `refactor` or `cleanup` step is one structural change, small enough for one `agent-plugin:refactor` move.
- Every claim about the code has a `path` or `path:line`.
- If an ambiguity changes the plan, ask the user before writing it. Otherwise pick the obvious default and note it under Decisions.

## Plan

Print in the conversation, or to a file only if the user names one:

```
# Plan: <request in one line>

## Goal
<what changes for the user, 1–3 lines>

## Fit
<what in the current structure blocks or bends the change, with paths, and the structure it needs instead; "Fits as is" if nothing>

## Files
- `path` — add | change | delete: what and why

## Steps
1. refactor: <structural change> — files, tests that pin the behavior
2. feature: <behavior> — files, test that proves it

## Decisions
<defaults picked, and alternatives rejected in one line each>

## Risks
<callers, migrations, or behavior that could break>

## Open questions
<anything only the user can decide>

## Follow-ups
<bugs and cleanups found on the way that the request didn't ask for, each with a path>

## Next
`agent-plugin:refactor` for `refactor` and `cleanup` steps, `agent-plugin:implement` for `fix` and `feature` steps, `agent-plugin:multi-stages-implement` if there are many steps or more than one type.
```

Leave out empty sections.
