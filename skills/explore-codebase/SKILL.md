---
name: explore-codebase
description: Map what a codebase contains by splitting it into areas, exploring each in a parallel Haiku sub-agent, and merging their reports, with a path on every finding. Covers what exists and where, not why it was built that way or how it works internally. Use when asked to explore, map, survey, or get oriented in a codebase, optionally with a focus area given as the argument. To prepare context for other skills, use `gather-context` instead.
---

# Explore codebase

You orchestrate. Sub-agents explore one area each. You merge.

## Focus

The skill's argument is the focus. Every sub-agent gets it. With no argument, explore the whole codebase evenly.

If the caller names the areas to explore, explore exactly those and skip the split. If the caller asks for focus only, each sub-agent returns just its `## Area` heading and `### Focus` section. If the caller asks for conventions only, do the Plan's first three steps, spawn nothing, and return just `## Conventions` and `## Gaps`.

## Plan

- Read the `agent-plugin:project-docs` skill. It says where the project docs live and what each one holds.
- List the top-level layout yourself (`git ls-files`, or the directory tree), and read the root `README.md`, `AGENTS.md`, `PRODUCT.md`, `doc/engineering/AGENTS.md`, and the topic files under `doc/engineering/`, subfolders included, if present.
- Check the root docs against `project-docs`. Note as missing any of `README.md`, `AGENTS.md`, `CLAUDE.md` (containing only `@AGENTS.md`), `PRODUCT.md`, and `doc/engineering/AGENTS.md` that doesn't exist, plus any topic file the index doesn't list and any index row whose file is gone.
- Note the repo-wide conventions: each documented rule with its source file and globs, then conventions the docs don't state but root config shows (formatter, linter, type checker, test runner, CI, commit style from `git log --oneline -20`), each with the file that shows it.
- Split the codebase into 3–6 independent areas: by top-level directory, package, or layer. Weight the split toward the focus.

## Spawn

- Spawn one sub-agent per area, all in a single message so they run in parallel. Use `model: "haiku"` and `effort: "medium"`.
- Give each one only: its area's paths, the focus, and these instructions:
  - Explore only your paths, yourself. Don't spawn sub-agents. Note anything outside your paths only as a dependency.
  - Read-only. Don't edit, run builds, or install anything.
  - Facts only, each with a `path` or `path:line`. No reasoning about why, no walkthroughs of how.
  - Return this report, leaving out empty sections:

    ```
    ## Area: <path>

    - `path` — one line on what it is

    ### Entry points
    ### Public APIs & commands
    ### Data models & config
    ### External dependencies
    ### Tests
    ### Docs
    <the area's `AGENTS.md` and `doc/engineering/` files, and `missing: <path>` for each `AGENTS.md` with no `CLAUDE.md` next to it>

    ### Conventions
    <the area's own conventions: rules from its docs with their source, and patterns its config or code shows (test layout, naming, error handling) with a path. Only patterns seen in at least two places or set by config. Leave out what the root docs already say>

    ### Focus: <focus>
    <anything touching the focus, in more detail>
    ```
- If an area comes back thin or contradicts another, spawn one more sub-agent for that gap. Don't loop more than once.

## Merge

Return to the caller if a skill called you. Otherwise print in the conversation, or to a file only if the user names one:

1. `# Codebase: <name>`, the focus, and 2–3 lines on what the project is, its language, and stack.
2. Each area's report as returned, minus duplicates across areas.
3. `## Conventions`: the repo-wide conventions from Plan, in two lists. **Documented**: `- <rule> — <source path> (<globs>)`. **Observed**: `- <convention> — <evidence path>`. Leave out an observed convention a documented rule contradicts. Write `None.` under an empty list.
4. `## Gaps`: areas not covered or unclear, then `Missing docs:` with one line per missing doc from Plan and each `missing:` line from the areas' Docs sections. Leave it out if there are none.

Don't add findings you didn't see reported or verify yourself.
