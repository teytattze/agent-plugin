---
name: gather-context
description: Build or refresh `.context/`, the shared codebase map that other skills and fresh sub-agents read instead of exploring again. Reuses the map when nothing changed and re-explores only the areas whose files changed. Use before planning, implementing, or any multi-agent work, or when asked to gather, refresh, or rebuild context.
---

# Gather context

`.context/` at the repo root is a cached map of the codebase. Gather it once. Every later skill and fresh sub-agent reads it instead of exploring again.

## Layout

- `.context/index.md`: the commit the map was made at, what the project is, and one line per area.
- `.context/<area>.md`: one area's report, as `agent-plugin:explore-codebase` returns it. `<area>` is the area's path with `/` written as `-`.

```
# Codebase: <name>

commit: <full sha of HEAD when mapped>

<2–3 lines: what the project is, its language, and stack>

## Areas
- [`<path>`](<area>.md): one line on what it holds

## Gaps
<areas not covered or unclear; leave out if none>
```

## Check

- No `.context/index.md`, or git doesn't know its commit: go to Build.
- List what changed since the commit: `git diff --name-only <commit>` plus `git ls-files --others --exclude-standard`.
- Nothing changed: the map is current. Stop.
- Otherwise: go to Refresh.

## Build

- Run the `agent-plugin:explore-codebase` skill with no focus.
- Write each area's report to its file, then write the index.
- Keep the map out of git: if `git check-ignore -q .context` fails, append `.context/` to the file `git rev-parse --git-path info/exclude` names.

## Refresh

- Match each changed file to the area whose path contains it. A file in no area gets a new area.
- If more than half the areas are stale, go to Build.
- Run the `agent-plugin:explore-codebase` skill with the stale areas as its areas. Overwrite their files.
- Delete the file and index line of any area whose path is gone. Update the changed index lines and the commit.

## Output

One line: reused, refreshed (name the areas), or built. Don't print the reports.

## Reading the map

For any skill or sub-agent that uses `.context/`:

- Read `.context/index.md`, then only the area files the task touches.
- The map says what exists and where. Read the code itself before changing it or making a claim about it.
- If the code contradicts the map, trust the code.
- Don't run this skill from a sub-agent whose caller already gathered context.
