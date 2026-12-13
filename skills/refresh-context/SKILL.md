---
name: refresh-context
description: Bring an existing `.context/` up to date with the code in one pass. Refreshes the codebase map and every stale focus file, then reports plans, decisions, and published copies the code has moved past, without changing them. Use when asked to refresh, update, or sync the context, or to check whether it's stale, such as after a pull or merge. To build context for the first time or prepare one request, use `gather-context` instead.
---

# Refresh context

Update what can be rebuilt from the code. Report what only the user can settle. The argument, optional, is one plan or focus slug to limit steps 3–5 to.

If there's no `.context/index.md`, stop and suggest `agent-plugin:gather-context`. If the user only asked whether the context is stale, run the checks and change nothing.

## Steps

1. **List the focus files** with their focus, commit, and areas. Do this first: a map rebuild deletes them.
2. **Map**: run `agent-plugin:gather-context` with no argument.
3. **Focus files**: for each one that step 2 deleted, or whose areas have changes since its commit (uncommitted and untracked count), run `agent-plugin:gather-context` with its focus as written. Keep its slug, since plans share it. If all its areas are gone, report it instead.
4. **Plans and decisions**: find the files each doc names that changed since its `updated:` date, and read the changes. Report a doc or active technical decision the code now contradicts. Building what the plan describes isn't a contradiction. Read published ones from their pages. If one can't be reached, report it and go on.
5. **Published copies**: for each record in `.context/published/`, report the files changed since its `updated:` time.

Don't edit code, plans, decisions, or remote pages: the user approved those.

## Output

- **Refreshed**: the areas and focus files updated, or "already current".
- **Needs you**: one line per stale doc, decision, or copy, with what changed and the next step (the `write-technical-*-doc` skill, a new answer, or `agent-plugin:publish-context`). Leave out if none.
