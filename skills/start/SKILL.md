---
name: start
description: Check where work stands (git, PRs, parked sessions, plans, other worktrees) and suggest the one next step, with the skill that does it. Read-only until the user says go. Use at the start of a session, or when the user says "start", "what's next", "where was I", "where are we", or "what should I work on". To resume a parked task the user names, use `dump-context` instead.
---

# Start

Tell the user where things stand and what to do next. Change nothing until they say yes.

The argument is what they want to work on, optional.

## Check

1. Run this skill's `scripts/status.sh` from the user's checkout. It prints git, PRs, `.context/`, and the other worktrees.
2. Pick the task: the one matching the argument, else the one this conversation or this branch is on. A plan or session belongs to this branch if it names the branch, or if the branch's name, commits, uncommitted changes, or PR title match it. Don't assume a plan is this branch's just because it's in `.context/`.
3. Read only what that task needs:
   - **Session file**: all of it. Where it and git differ, trust git.
   - **Plan**: the docs' statuses, and the active entry ``Which docs does `<slug>` need?`` in `.context/decisions/technical.md`, which says which docs were skipped on purpose. If a doc is published, read its page as Published docs in the `agent-plugin:gather-context` skill says, but only the pages you need: once milestones have PRs, the breakdown is usually enough.
   - **Milestones**: nothing marks them done. Match each one's PR title to the PRs and commits: merged, open, or not started. If the PR list doesn't go back far enough, search for the title with `gh pr list --state all --search`. With no PRs to check, a commit with that title on the default branch counts as merged.
   - **Uncommitted or unmerged work**: skim the diff and any new files to see what's finished and, for a milestone, which of its tasks are covered.
   - **PR** with failed checks or requested changes: which checks, and what the reviewers asked for. For one ready to merge, any unticked boxes in its body.
4. For tasks you only list under Also open, use what the script printed. A worktree whose PR is merged or closed is finished, even if it shows commits not in the default branch.
5. If something can't be checked, such as `gh` not signed in or a page that can't be reached, say so. Don't guess.

Don't map the codebase, run the tests, or spawn sub-agents: this should take seconds.

## Choose the next step

Finish what's closest to done before starting anything new, unless the user named something new. For the task, take the first that fits, skipping any step git shows is already done:

| Where it stands | Next step |
|---|---|
| A rebase, merge, or other git operation is half done | Finish or abort it |
| A session file | Its next step, resumed with `agent-plugin:dump-context`. Name the skill that does the work too, such as `agent-plugin:implement` |
| An open PR with failed checks, conflicts, or requested changes | Fix those |
| An open PR that's green, and approved or with no review required | The user does any checks left to do by hand, then merges it. If it's stacked on another open PR, that one goes first, and this one may need a rebase after |
| An open PR waiting on a required review or on checks | Nothing to do on it. Suggest the next milestone if the breakdown says it can start, else the next task |
| A milestone partly built | `agent-plugin:multi-stages-implement` with the plan's path, naming the milestone and what's already there |
| Changes or commits with no PR | `agent-plugin:implement` to finish them if they're incomplete, else `agent-plugin:code-review`, then `agent-plugin:ship-pr` |
| A draft doc, or one the plan needs and doesn't have | `agent-plugin:technical-planning` with the request, or the scope's goal if the request isn't known. For a draft, give its path to read first |
| Every needed doc approved, work left | `agent-plugin:multi-stages-implement` with the plan's path and the next milestone. With no plan doc, `agent-plugin:implement` with the paths of the docs |
| Everything merged | Say it's done. Offer to delete its session file, if any, and move to another task |
| A new request | `agent-plugin:technical-planning`, or `agent-plugin:implement` if it's one clear behavior |

- **No task on this branch**: suggest the unfinished one closest to done, here or in any worktree, and check it the same way. If there is none, ask what they want to work on.
- **A task in another worktree**: its files and `.context/` are only there, so the next step is to open a session in that path, and what to say there. Don't work on it from here.
- **The argument is new but this branch has unfinished work**: say so, and suggest a new worktree off the default branch for the new request. This comes before the table. On a yes, create the worktree, and the user opens a session there. If this conversation did the unfinished work, park it with `agent-plugin:dump-context` first.
- A missing or out-of-date map is never the next step: the skills above refresh it themselves.

## Output

Keep it under about 12 lines, with no headings:

- **Where you are**: the task and how far it got, in 1–3 sentences. Give evidence, such as a PR link, a doc's path, or uncommitted files.
- **Next**: one step, why it's the one, and the skill that does it, if one does. Add any open question that blocks it.
- **Also open**: up to 3 other unfinished tasks, one line each with its path or PR. Leave it out if there are none.
- Anything that couldn't be checked.

End by asking whether to go ahead with the next step. If only the user can do it, such as a merge or opening a session elsewhere, say so and ask what they'd like to do here instead. On a yes, run it. A yes covers that step only: each skill still asks for its own approvals.
