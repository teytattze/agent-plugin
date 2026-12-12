---
name: gather-context
description: Build or refresh `.context/`, the shared codebase context that other skills and fresh sub-agents read instead of exploring again. Two layers: a common map of the whole codebase, reused across requests, and a focus file with more detail for one request, given as the argument. Re-explores only what changed. Use before planning, implementing, or any multi-agent work, or when asked to gather, refresh, or rebuild context.
---

# Gather context

`.context/` at the repo root is cached context in two layers. Gather it once. Every later skill and fresh sub-agent reads it instead of exploring again.

- **Common**: a map of the whole codebase, the same for every request.
- **Focus**: more detail on the areas one request touches. The skill's argument is the focus. With no argument, gather the common layer only.

## Layout

- `.context/index.md`: the commit the map was made at, what the project is, and one line per area.
- `.context/conventions.md`: the repo-wide conventions, documented and observed. Area-specific ones stay in the area files.
- `.context/<area>.md`: one area's report, as `agent-plugin:explore-codebase` returns it. `<area>` is the area's path with `/` written as `-`.
- `.context/focus/<slug>.md`: one focus. `<slug>` is the focus in 3–5 kebab-case words.
- `.context/decisions/product.md` and `technical.md`: answers the user gave, shared across requests. See Decisions.
- `.context/plans/<slug>/`: the technical docs for one request, with the same `<slug>` as its focus. Written by the `write-technical-*-doc` skills.

The map (`index.md`, `conventions.md`, area files, `focus/`) can be rebuilt. `decisions/` and `plans/` can't: never delete them.

`index.md`:

```
# Codebase: <name>

commit: <full sha of HEAD when mapped>

<2–3 lines: what the project is, its language, and stack>

## Areas
- [`<path>`](<area>.md): one line on what it holds

## Gaps
<areas not covered or unclear; leave out if none>

Missing docs:
- <path>: <what project-docs expects there>
```

`conventions.md`:

```
# Conventions

commit: <full sha of HEAD when mapped>

## Documented
- <rule> — <source path> (<globs>)

## Observed
- <convention> — <evidence path>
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
- No `.context/index.md`, or git doesn't know its commit: Build.
- List what changed since the commit: `git diff --name-only <commit>` plus `git ls-files --others --exclude-standard`.
- Nothing changed: the map is current. If `conventions.md` is missing, Refresh with no stale areas.
- Otherwise: Refresh.

**Build**
- Delete `.context/index.md`, `.context/conventions.md`, the area files, and `.context/focus/` if they exist. Keep `decisions/` and `plans/`.
- Run the `agent-plugin:explore-codebase` skill with no focus, so the map serves every request.
- Write each area's report to its file. Write its `## Conventions` to `conventions.md`, then write the index with its `## Gaps`.
- Keep it out of git: if `git check-ignore -q .context` fails, append `.context/` to the file `git rev-parse --git-path info/exclude` names.

**Refresh**
- Match each changed file to the area whose path contains it. Files at the repo root and under `doc/engineering/` belong to no area: they only make the conventions stale. Any other file in no area gets a new area.
- If more than half the areas are stale, Build.
- Run the `agent-plugin:explore-codebase` skill with the stale areas as its areas and no focus, or with conventions only if no area is stale. Overwrite the stale areas' files.
- Overwrite `conventions.md` with what it returned. Rewrite the index's `Missing docs:` from the root docs it reported plus the `missing:` lines in every area file, so gaps in areas that weren't explored again are kept.
- Delete the file and index line of any area whose path is gone. Update the changed index lines and both commits.

## Focus layer

Skip this without an argument. Do it after the common layer is current.

- Look in `.context/focus/` for a file whose focus matches the argument. Reuse it if git knows its commit and no file in its areas changed since. Then stop.
- Otherwise pick the areas the focus touches from `index.md`, usually 1–3.
- Run the `agent-plugin:explore-codebase` skill with the argument as its focus, those areas as its areas, and focus only.
- Write the focus file, replacing a stale one for the same focus.

## Decisions

Skills that interview the user log each answer so no later skill asks again.

- **Product** (`product.md`): what users see, scope, priorities. **Technical** (`technical.md`): data, interfaces, libraries, patterns.
- Start a new file with `# Product decisions` or `# Technical decisions`. Append entries at the end:

```
## <the question, short>

- answer: <the answer>
- by: user | default
- date: <YYYY-MM-DD>
- plan: <slug>
- status: active | superseded by "<the newer entry's heading>"
```

- Never delete or rewrite an entry. When an answer changes, append the new one and mark the old one superseded.
- Before asking the user anything, check for an active entry that answers it. If one does, use it and cite its heading.

## Output

One line per layer: reused, refreshed (name the areas), or built. For a focus, give the focus file's path. If any docs are missing, one more line naming them and suggesting the `agent-plugin:project-docs` skill to add them. Don't print the reports.

## Reading the context

For any skill or sub-agent that uses `.context/`:

- Read `.context/index.md`, `.context/conventions.md`, the focus file if you were given one, then only the area files the task touches, including their Conventions.
- Follow documented conventions. Treat observed ones as the default where the docs are silent. Before applying a documented rule, read its source file: it wins over the summary.
- The context says what exists and where. Read the code itself before changing it or making a claim about it.
- If the code contradicts the context, trust the code.
- Don't run this skill from a sub-agent whose caller already gathered context.
