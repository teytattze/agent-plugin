---
name: project-docs
description: Write, update, or review a repo's README.md and its `.agent-plugin/` docs (AGENTS.md, PRODUCT.md, and doc/engineering/ rule files) using a fixed, lean section convention. Use when creating or editing any of these files, bootstrapping project docs, restructuring existing docs, or deciding which file a piece of project information belongs in.
---

# Project docs

Three files, one reader each, plus engineering rule files. Every fact lives in exactly one file. The others link to it.

| File | Reader | Sections, in this order |
|---|---|---|
| `PRODUCT.md` | Someone deciding what to build | Problem · Assumption · Solution · Reference |
| `README.md` | A person getting the project running | Overview · Project Setup · Command · Reference |
| `AGENTS.md` | A coding agent working in the repo | Structure · Rule · Reference |
| `doc/engineering/AGENTS.md` | A coding agent looking for a rule | Index |
| `doc/engineering/<topic>.md` | A coding agent applying a rule | Rule · Reference |

To create a file, start from its template in `references/` (`doc/engineering/topic.md` for a topic file). Replace every `<placeholder>`, and fix the links for nested files.

## Placement

- Everything except `README.md` lives under `.agent-plugin/` at the repo root. Paths in this skill are relative to it unless they say otherwise.
- `README.md` lives in the repo itself, at the root, and may be nested in any directory that needs its own.
- `PRODUCT.md` lives only at `.agent-plugin/PRODUCT.md`. There is one per repo.
- `AGENTS.md` lives at `.agent-plugin/AGENTS.md`. A directory that needs its own gets one at the mirrored path, so `apps/web/` has `.agent-plugin/apps/web/AGENTS.md`. A nested file covers only its directory's subtree. It inherits everything from its parents and links up instead of repeating them.
- `doc/engineering/` lives at `.agent-plugin/doc/engineering/` and holds repo-wide rules. Add a `<topic>.md` when a topic has its first rule.
- In a monorepo, an app or package with its own rules gets its own `doc/engineering/` at the mirrored path, such as `.agent-plugin/apps/web/doc/engineering/`. It covers only that app. It inherits the root's rules and doesn't repeat them.
- Paths in Structure and globs in `paths:` are relative to the repo root, not to `.agent-plugin/`.
- A codebase set up with the `agent-plugin:setup-codebase` skill keeps its own docs, and `.agent-plugin/` is git-ignored there. Don't write `README.md` or `PRODUCT.md` in it, and never edit its tracked docs to match this convention. Link to them from Reference instead.

Each section is a `##` heading with exactly that name. Add no other sections. If a section has nothing true to say yet, write `None.` under it.

## PRODUCT.md

- **Problem**: who has the problem, and what it costs them. Don't mention the solution here.
- **Assumption**: what must be true for the solution to work. Write each one so it can be proven wrong.
- **Solution**: what the product does for the user, described as behavior, not implementation.
- **Reference**: links only.

## README.md

- **Overview**: one or two sentences on what the project is. Link to PRODUCT.md for why it exists.
- **Project Setup**: prerequisites, then copy-pasteable steps from clone to running.
- **Command**: the everyday commands (run, test, lint, build), each with a short note.
- **Reference**: links only.

## AGENTS.md

- **Structure**: one line per path, saying what lives there. List only what an agent couldn't guess from the names.
- **Rule**: conventions and constraints an agent would get wrong unless told. Write each as a one-line imperative. Design, code-style, and convention rules go in a `doc/engineering/` topic file instead.
- **Reference**: links to README.md, PRODUCT.md, and external docs. Don't copy their content. Every `AGENTS.md` links here to the nearest `doc/engineering/AGENTS.md`: its own app's if there is one, otherwise the root's.

Claude Code must load the root one: `CLAUDE.md` or `CLAUDE.local.md` at the repo root must contain the line `@.agent-plugin/AGENTS.md`. If neither does, add it to `CLAUDE.local.md` when `.agent-plugin/` is git-ignored, and to `CLAUDE.md` otherwise. Nested ones aren't loaded automatically. Skills read them.

## doc/engineering/

- `AGENTS.md` is an index only. **Index**: a table with columns File · Paths · Description, one row per rule file. File links to `[<topic>.md](<topic>.md)`. Paths lists one or more globs the rules apply to, comma-separated, such as `src/api/**`, `test/api/**`, or `**` for everything. Description says what the file covers in a few words. No rules here.
- An app's index starts with a line linking to the root index, above the table.
- Each `<topic>.md` covers one topic, such as `code-style.md`, `error-handling.md`, or `api-design.md`. Name it after the topic.
- Each `<topic>.md` starts with YAML frontmatter, `paths:`, listing the globs its rules apply to. Its row in the index lists the same globs.
- **Rule**: one-line imperatives. Add a short code example only when the rule is unclear without one.
- **Reference**: links only.
- An app's `<topic>.md` holds only rules that add to or override the root's file of the same name. Where they conflict, the app's rule wins inside that app.
- Adding, renaming, or removing a rule file means updating the index in the same change.

## Rules

- **Lean**: use one-line bullets, not paragraphs. Cut any line the reader wouldn't miss.
- **No duplication**: before writing a fact, check whether another file owns it, including a parent README.md or AGENTS.md. If one does, link to it. For example, AGENTS.md links to the Command section of README.md instead of listing the commands again.
- **Don't describe code**: don't explain what functions, classes, or modules do or how they work. Code is the source of truth, and prose about it goes stale. Structure says where things live, not how they work.
- **Only what is true now**: no roadmaps, TODOs, or plans.
- **Restructuring an existing file**: move its content into these sections, and drop duplicates and code descriptions. Afterwards, list what you dropped so the user can restore anything they want to keep.
