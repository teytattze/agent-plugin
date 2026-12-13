---
name: technical-planning
description: Plan a change end to end by writing its technical docs in order (scope, design, breakdown, then the plan `multi-stages-implement` runs), running only the docs that are missing or no longer approved, with the user's approval between each. Doesn't touch code. Use when asked to plan a change or feature, or "what would it take to" do something, before implementing.
---

# Technical planning

Produce an approved `.context/plans/<slug>/technical-plan.md` for the request. You compose the write skills below; they do the writing and the interviews. The argument is the request.

## Before starting

- Run the `agent-plugin:gather-context` skill with the request as its focus. `<slug>` is the focus file's slug.
- Read the docs already in `.context/plans/<slug>/`, and `.context/decisions/product.md` and `technical.md` if they exist.
- If a doc or decision under `.context/` holds only a `remote:` link, it's published: read it from its page, and make any update there instead of in `.context/`, as Published docs in the `agent-plugin:gather-context` skill says.
- If the request is one behavior that a single `agent-plugin:implement` run covers, say so and ask whether to skip planning.

## Docs

| # | Doc | Skill | Needs |
|---|---|---|---|
| 1 | `technical-scope.md` | `agent-plugin:write-technical-scope-doc` | — |
| 2 | `technical-design.md`, with its files in `design/` | `agent-plugin:write-technical-design-doc` | 1 |
| 3 | `technical-breakdown.md` | `agent-plugin:write-technical-breakdown-doc` | 1, 2 |
| 4 | `technical-plan.md` | `agent-plugin:write-technical-plan-doc` | 1, 2, 3 |

## Steps

- Go down the table. A doc is done when it exists with `status: approved`. Skip done docs.
- Run the skill for each doc that isn't done, in order. Tell it context is already gathered and name the focus file.
- Wait for the user to approve each doc before starting the next. If they ask for changes, rerun that doc's skill with them. It updates the doc and sets later docs back to draft.
- Don't re-ask across docs. Answers go to `.context/decisions/`, and each skill reads it before its interview.

## Rules

- Don't edit code. Write only under `.context/` and to the pages of published docs, unless the user names another place.
- Don't write a doc yourself. If a skill stops, tell the user why and where it stopped.

## Output

The plan's path, one line per milestone with its PR title from the breakdown, any open questions left, and the next step: `agent-plugin:multi-stages-implement` with the plan's path.
