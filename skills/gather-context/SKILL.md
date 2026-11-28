---
name: gather-context
description: Build or refresh `.agent-plugin/context/`, the shared codebase context that other skills and fresh sub-agents read instead of exploring again. Two layers: a common map of the whole codebase, reused across requests, and a focus file with more detail for one request, given as the argument. Re-explores only what changed. Use before planning, implementing, or any multi-agent work, or when asked to gather, refresh, or rebuild context.
---

# Gather context

`.agent-plugin/context/` under the repo root is cached context in two layers. Gather it once. Every later skill and fresh sub-agent reads it instead of exploring again.

- **Common**: a map of the whole codebase, the same for every request.
- **Focus**: more detail on the areas one request touches. The skill's argument is the focus. With no argument, gather the common layer only.

## Layout

- `.agent-plugin/context/index.md`: the commit the map was made at, what the project is, and one line per area.
- `.agent-plugin/context/<area>.md`: one area's report, as `agent-plugin:explore-codebase` returns it. `<area>` is the area's path with `/` written as `-`.
- `.agent-plugin/context/focus/<slug>.md`: one focus. `<slug>` is the focus in 3–5 kebab-case words.

`index.md`:

```
# Codebase: <name>

commit: <full sha of HEAD when mapped>

<2–3 lines: what the project is, its language, and stack>

## Areas
- [`<path>`](<area>.md): one line on what it holds

## Gaps
<areas not covered or unclear; leave out if none>
```

`focus/<slug>.md`:

```
# Focus: <the focus as given>

commit: <full sha of HEAD when explored>
areas: <the area paths it covers>

## Area: <path>
<that area's Focus section>
```

## Common layer

**Check**
- No `.agent-plugin/context/index.md`, or git doesn't know its commit: Build.
- List what changed since the commit: `git diff --name-only <commit>` plus `git ls-files --others --exclude-standard`.
- Nothing changed: the map is current.
- Otherwise: Refresh.

**Build**
- Delete `.agent-plugin/context/` if it exists.
- Run the `agent-plugin:explore-codebase` skill with no focus, so the map serves every request.
- Write each area's report to its file, then write the index.
- Keep it out of git: if `git check-ignore -q .agent-plugin/context` fails, append `.agent-plugin/context/` to the file `git rev-parse --git-path info/exclude` names.

**Refresh**
- Match each changed file to the area whose path contains it. A file in no area gets a new area.
- If more than half the areas are stale, Build.
- Run the `agent-plugin:explore-codebase` skill with the stale areas as its areas and no focus. Overwrite their files.
- Delete the file and index line of any area whose path is gone. Update the changed index lines and the commit.

## Focus layer

Skip this without an argument. Do it after the common layer is current.

- Look in `.agent-plugin/context/focus/` for a file whose focus matches the argument. Reuse it if git knows its commit and no file in its areas changed since. Then stop.
- Otherwise pick the areas the focus touches from `index.md`, usually 1–3.
- Run the `agent-plugin:explore-codebase` skill with the argument as its focus, those areas as its areas, and focus only.
- Write the focus file, replacing a stale one for the same focus.

## Output

One line per layer: reused, refreshed (name the areas), or built. For a focus, give the focus file's path. Don't print the reports.

## Reading the context

For any skill or sub-agent that uses `.agent-plugin/context/`:

- Read `.agent-plugin/context/index.md`, the focus file if you were given one, then only the area files the task touches.
- The context says what exists and where. Read the code itself before changing it or making a claim about it.
- If the code contradicts the context, trust the code.
- Don't run this skill from a sub-agent whose caller already gathered context.
