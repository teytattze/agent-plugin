---
name: dump-context
description: Save where the current task stands to `.context/sessions/`, so a fresh session can pick it up, or resume a task saved that way. Use when asked to dump, save, or park the context, hand off, or wrap up before clearing, and when asked to resume or pick up a parked task. When the user starts something unrelated while a task is unfinished, offer this in one line first; don't run it unasked. To map the codebase, use `gather-context` instead.
---

# Dump context

Save what only this conversation knows. Code, git, and the docs in `.context/` already hold the rest, so link to them.

The argument is the task, optional. With none, use the unfinished task this conversation was on, not the new one the user is switching to. If several are unfinished, ask which.

## Dump

1. **Pick the file**: `.context/sessions/<slug>.md`. Use the slug of the task's plan or focus file if it has one, else the task in 3–5 kebab-case words. If the file is there for the same task, read it, carry over what's still true, and overwrite it. If it's for another task, pick another slug.
2. **Check the facts**: take the branch, commit, and uncommitted files from git, not memory. Say a test passes only if it ran after the last change to what it covers.
3. **Log decisions**: append each answer the user gave that isn't logged yet to `.context/decisions/`, as Decisions in the `agent-plugin:gather-context` skill says. Log only what the user decided, not your own guesses.
4. **Write** the file from the template. Keep it to one screen. Leave out credentials and customer data: say where they're kept instead.
5. **Keep it out of git**: if `git check-ignore -q .context` fails, append `.context/` to the file `git rev-parse --git-path info/exclude` names.

Don't commit, stash, or change code.

```
# Session: <the task>

updated: <YYYY-MM-DD HH:MM>
branch: <branch> at <full sha>
worktree: <absolute path>

## Goal
<what the user wants and how we'll know it's done>

## Done
- <what's finished, with its path or commit>

## In progress
- <what's half done, its uncommitted files, and what's missing>

## Learned
- <what was tried and failed, and why; anything surprising that isn't in the code>

## Open questions
- <what the user still has to answer>

## Next step
<the first thing to do, specific enough to start without asking>

## Links
- <the plan, focus file, PR, or issue>
```

Leave out a section with nothing in it, except Goal and Next step.

## Resume

1. Find the file in `.context/sessions/` that matches the task. If none is named and there are several, list them with their dates and ask.
2. Compare its branch, commit, and uncommitted files with git now. If they differ, trust git and tell the user what moved.
3. Give the goal, the next step, and any open questions in a few lines, then continue. The file records what was true, not permission: ask again before anything that needed a yes.

Delete the file when the user says the task is done or dropped.

## Output

The file's path, the next step, and how many decisions were logged. If `git rev-parse --git-dir` and `git rev-parse --git-common-dir` give different directories, warn that the file is lost if this worktree is deleted. Then go on to what the user asked for next, if anything. If they want a clean start, suggest `/clear` or a new session in this directory.
