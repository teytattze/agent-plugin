---
name: setup-codebase
description: Set up a codebase you don't own for this plugin. Copies its existing conventions and rules into local project docs under `.agent-plugin/`, switches off its own Claude skills, commands, agents, rules, and hooks for you only, and keeps everything this plugin writes out of git. Use when entering a new codebase, when asked to set up, onboard, or bootstrap a codebase for the plugin, or to refresh that setup after the codebase's own rules change.
---

# Set up codebase

A codebase has its own docs layout and its own agent config. This skill gives it this plugin's layout as a local overlay, and switches the codebase's agent config off so the two don't mix.

- Everything is local to you. Never edit, delete, stage, or commit a tracked file. Never edit `.gitignore`.
- Run from the repo root. Safe to run again: it updates what is there.

## Layout

- `.agent-plugin/AGENTS.md`, `.agent-plugin/doc/engineering/`: the project docs, as the `agent-plugin:project-docs` skill defines them for an overlay.
- `.agent-plugin/context/`: written later by `agent-plugin:gather-context`.
- `.agent-plugin/sources.md`: what was copied from where, and what was left out.
- `CLAUDE.local.md`: loads `.agent-plugin/AGENTS.md` into every session.
- `.claude/settings.local.json`: switches the codebase's agent config off.

## 1. Ignore

For each of `.agent-plugin/`, `CLAUDE.local.md`, and `.claude/settings.local.json`: if `git check-ignore -q <path>` fails, append the path to the file `git rev-parse --git-path info/exclude` names.

If any of the three is tracked by git, stop and tell the user. An ignore rule can't hide a tracked file.

## 2. Inventory

List the codebase's own agent config and convention docs. Count tracked files only (`git ls-files`), so the user's own local files are left alone.

| Kind | Where |
|---|---|
| Instructions | `CLAUDE.md`, `AGENTS.md`, `.claude/CLAUDE.md`, root and nested |
| Rules | `.claude/rules/**`, `.cursor/rules/**`, `.cursorrules`, `.github/copilot-instructions.md`, `.github/instructions/**` |
| Skills | `.claude/skills/*/SKILL.md` |
| Commands | `.claude/commands/**` |
| Agents | `.claude/agents/**` |
| Hooks | `hooks` in `.claude/settings.json` |
| Convention docs | `CONTRIBUTING.md`, and style, architecture, or convention docs under `docs/` or `doc/` |

Read every file found, and any file they import or link to for rules.

## 3. Copy

Run the `agent-plugin:project-docs` skill to write the overlay docs from the inventory.

- Keep every rule that still holds. Rewrite each as a one-line imperative and file it by topic, with the globs it applies to.
- From a skill, command, or agent, take the conventions it encodes, such as commit format, branch names, or test layout. Leave its workflow behind.
- From a hook, write the rule it enforces and the command it runs, so the check still happens by hand.
- Check a rule against the code when the two disagree. Trust the code and leave the rule out.
- Leave out setup steps and commands. Link to the codebase's `README.md` for those.
- Leave out rules about tools you are switching off, such as when to run one of the codebase's own skills.
- On a rerun, add what is new and remove rules whose source is gone. Keep rules the user added by hand: a rule with no source in `sources.md` is theirs.

Write `.agent-plugin/sources.md`: one line per source file saying which overlay file its rules went to, then a `## Left out` list with the reason for each.

## 4. Load

`CLAUDE.local.md` at the repo root must contain the line `@.agent-plugin/AGENTS.md`. Create the file, or append the line if it's missing. Leave the rest of the file alone.

## 5. Switch off

Merge these into `.claude/settings.local.json`. Keep every key already there, and add to arrays instead of replacing them.

- `claudeMdExcludes`: the absolute path of each tracked instruction file from the inventory, plus `<repo root>/.claude/rules/**` if that directory has tracked files. List paths, not a `**/CLAUDE.md` glob: a glob would also match the user's own files outside the repo.
- `skillOverrides`: `"<name>": "off"` for each skill and each command.
- `permissions.deny`: `Agent(<name>)` for each agent, using the `name` in its frontmatter.
- `disableAllHooks: true`, only when `.claude/settings.json` defines hooks. This is all or nothing, and may also switch off the user's own hooks and plugin hooks. Ask the user before setting it, and name the hooks it is for.

The paths are absolute, so each worktree and each clone needs its own run.

## Output

- What was written, one line per file.
- What was switched off, by kind and count.
- What was left out, from `sources.md`.
- That the switch-off takes effect in the next session.
- To undo: delete `.agent-plugin/`, the import line in `CLAUDE.local.md`, and the keys added to `.claude/settings.local.json`.
