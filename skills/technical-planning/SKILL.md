---
name: technical-planning
description: Plan a change by deciding which technical docs it needs (scope, design, breakdown, plan), saying why each one is written or skipped, and writing only those, with the user's approval between each. A one-property change may need only a scope; a new subsystem needs all four. Proposes splitting a change too big for one scope into parts that can be planned in parallel sessions. Doesn't touch code. Use when asked to plan a change or feature, or "what would it take to" do something, before implementing.
---

# Technical planning

Decide which technical docs the request needs, say why, and get them written and approved. The write skills below do the writing and interviews. The argument is the request.

## Before starting

- Run the `agent-plugin:gather-context` skill with the request as its focus. `<slug>` is the focus file's slug.
- Read the docs already in `.context/plans/<slug>/`, and `.context/decisions/product.md` and `technical.md` if they exist.
- If an active `How is <a bigger request> split?` entry lists this request as a part, plan only that part, under its slug. Read the docs of the parts it needs. Before a doc the entry says waits for another part's doc that isn't approved yet, say so and ask whether to go on. Tell the scope skill to keep any approved checks the entry moved to this part, to name the other parts under Out of scope, and to name under Constraints any part its building needs.
- A doc or decision under `.context/` that holds only a `remote:` link is published: read and update it on its page, not in `.context/`, as Published docs in the `agent-plugin:gather-context` skill says.
- Trace in the code who reads, writes, stores, sends, or shows what changes, and whether something like it already exists.

## Check a change is needed

People often name a fix, not the problem behind it. Before choosing docs, ask what the user is trying to get done, and whether something smaller already does it: a one-time cleanup, a setting, or something the product or code can do today.

- If something smaller does the whole job, stop and ask before anything else. Say what it is, how to do it, what it costs, what can't be undone, and what the requested change would add. Recommend one.
- If they take it, log their answer in `.context/decisions/technical.md`, write no docs, and go to Output. Don't do it for them.
- If they want the change anyway, or already said why, go on and don't raise it again.
- If nothing smaller does, go on and say nothing: don't ask them to justify a feature, and don't offer a partial way around.

## Check it fits one scope

A scope doc holds about 8 things that ship, in 1,000 words. Follow `references/splitting.md` to propose a split before choosing docs when:

- the request clearly won't fit that,
- its parts solve different problems, rather than add several actions to one thing, and one is useful alone, or
- it rests on something it doesn't mention and the code lacks, such as sharing in an app with no sign-in.

For the last two, a part that would need no docs, and that neither builds on another part nor is built on by one, isn't split off: say it's separate and give its next step, such as a direct edit. If at most one part needing docs is left, plan only it here, without `references/splitting.md`, and tell the scope skill to name the parts you set aside under Out of scope. If only the size is in doubt, go on and say nothing: the scope skill checks again after its research. If the user already settled it, don't ask again.

## Choose the docs

A doc earns its place when it settles what would otherwise be guessed, or lets the user catch a mistake before code exists. Judge from the code, not how big the request sounds.

| Doc | Skill | Write it when any of these is true | Skip it when |
|---|---|---|---|
| `technical-scope.md` | `agent-plugin:write-technical-scope-doc` | What's in, what's out, or what done looks like could be read two ways. The change could break code, data, or people beyond the lines it edits. Any other doc is written: then always, since they all build on its checks. | The request says what done looks like, and nothing else reads or depends on what changes, even if the same edit is in many places. If one quick question would clear it up, ask that instead. |
| `technical-design.md`, with its files in `design/` | `agent-plugin:write-technical-design-doc` | Two good coders could build it in ways that matter to users, callers, or stored data. A mistake would be costly or hard to undo. The code needs restructuring first, or the change moves responsibilities between parts. | It copies a pattern the code already has. The scope settles small leftovers, such as a length limit. |
| `technical-breakdown.md` | `agent-plugin:write-technical-breakdown-doc` | It's too big to review as one PR. Parts must be released in order, or are worth shipping alone. Restructuring has to land before a feature or fix. | It's one PR. |
| `technical-plan.md` | `agent-plugin:write-technical-plan-doc` | There's a breakdown. The work takes more than one `agent-plugin:implement` or `agent-plugin:refactor` run: it mixes fixing, adding, and restructuring, or has more than about three outcomes, each something a user or caller could check on its own, not an edge case. | One run covers it. Doc edits alone don't make it two. |

- **Small doesn't mean safe.** These need a design however few lines they take: permissions or secrets, running untrusted input, money, changing or deleting stored data, breaking something other code or people rely on, and work that can run twice or at the same time. Skip it only when the code already does the same thing, for the same kind of data, with the same consequences. A similar pattern isn't enough: other tables deleting their children doesn't settle whether this one should.
- **Big doesn't mean complex.** The same simple edit in many places often fits one PR and one run. When it doesn't, it needs a breakdown and a plan, not a design.
- **When it's close, skip the doc** and say what would change your mind; adding one later is cheap. But when something on the Small doesn't mean safe list is close, write the design.
- **The user asked for or skipped a doc**: do as they say. If an active log entry says so, it still holds; don't ask again. Before skipping a design on the list above, say what that risks and ask once. The scope can't be skipped while another doc is written: say so, and ask whether to write it or drop the others.
- An existing doc counts as needed. If the change no longer needs it, ask the user whether to remove it.

Examples, to calibrate. The code decides, so the same request can land elsewhere in another codebase:

| Request | Docs | Why |
|---|---|---|
| Fix the wording of an error message | none | One behavior in one place. |
| Add an optional property, the way its neighbors work | scope | Nothing big to choose. The risk is who else reads it, which the scope's Blast radius shows. |
| Show an order's refunds on its page, the way its payments work | none | It only adds, the pattern settles it, and nothing depends on it yet. |
| Retry failed webhooks | scope, design | One run builds it, but limits, duplicates, and giving up are real choices. |
| Add archive, restore, bulk archive, a filter, and an export to orders, as customers already have | scope, plan | The pattern settles the design: archiving hides a record, can be undone, and means the same for orders. It fits one PR but not one run. |
| Build a sandbox where an AI agent runs code | scope, design, breakdown, plan | New parts, untrusted code, and several PRs. |

## Steps

1. **Decide**: show the user one table with a row for each of the four docs: write or skip, and why, in a sentence or two about this change with evidence from the code. "It's small" is not a reason; "`Order.note` already goes through the same three places" is. For a close call, add what would change it. Don't wait for an answer: the user can overrule you at any time.
2. **Log it** in `.context/decisions/technical.md`, in the format the `agent-plugin:gather-context` skill gives, so later skills and sessions know a doc was skipped on purpose. The heading is ``Which docs does `<slug>` need?`` The answer names the docs to write, each skipped one with its reason, and which of them the user asked for or skipped. Carry the user's choices into every replacing entry. Use `by: user` if there are any, otherwise `by: default`.
3. **None needed**: write no docs and go to Output.
4. **Write**: run the skill for each chosen doc, in the table's order. Skip a doc that has `status: approved` and was written for the docs you chose. Tell the skill that context is already gathered, the focus file's name, which docs are being written or skipped, and which of those choices were the user's. Wait for the user to approve each doc before starting the next. If they ask for changes, rerun that doc's skill with them; it updates the doc and sets later docs back to draft.
5. **Decide again** after each approval, whenever a skill stops because the choice looks wrong, and when the change is split. A technical question the code can't settle may call for a design, and a design that restructures first calls for a breakdown. If the choice changes, say how and why, and log an entry replacing the old one. Otherwise say nothing.

**When the choice doesn't match the docs that exist**, an approved doc can be out of date:

- No design follows, but the scope has no Blast radius or still has questions For the design doc: rerun the scope skill.
- No breakdown follows, but the design still has questions For the breakdown: rerun the design skill.
- A doc was added or removed ahead of existing ones: set those back to `status: draft`, so their skills run again.

Don't re-ask across docs: each skill reads `.context/decisions/` before its interview.

## Rules

- Don't edit code. Write only under `.context/` and to the pages of published docs, unless the user names another place.
- Don't write a doc yourself. If a skill stops for a reason you can't settle by deciding again, tell the user why and where.

## Output

- The path of each doc written, one line naming the skipped ones, and any open questions left.
- With a plan: one line per milestone with its PR title.
- If you split the change: one line per other part, with its session, or its prompt and when it can start.
- If you set a part aside as needing no docs: one line with its next step.
- The next step:
  - No change needed: how to do the smaller thing, step by step, with any warning first.
  - With a plan: `agent-plugin:multi-stages-implement` with the plan's path.
  - Stopped with chosen docs unwritten: `agent-plugin:technical-planning` with the same request, or this part's prompt after a split, in this checkout, since `.context/` isn't in git. It picks up from the approved docs.
  - If the scope's Constraints name a part of a split that has to merge first, say the build waits for it, or with a breakdown, which milestones do.
  - No plan: `agent-plugin:implement`, or `agent-plugin:refactor` when no behavior changes, with the paths of the docs written and of `.context/decisions/`. With no docs, give it the request. If there's nothing to test, such as a wording fix, say a direct edit will do.
