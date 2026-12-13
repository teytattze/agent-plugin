---
name: technical-planning
description: Plan a change by deciding which technical docs it needs (scope, design, breakdown, plan), saying why each one is written or skipped, and writing only those, with the user's approval between each. A one-property change may need only a scope; a new subsystem needs all four. Doesn't touch code. Use when asked to plan a change or feature, or "what would it take to" do something, before implementing.
---

# Technical planning

Decide which technical docs the request needs, say why, and get those written and approved. You compose the write skills below; they do the writing and the interviews. The argument is the request.

## Before starting

- Run the `agent-plugin:gather-context` skill with the request as its focus. `<slug>` is the focus file's slug.
- Read the docs already in `.context/plans/<slug>/`, and `.context/decisions/product.md` and `technical.md` if they exist.
- If a doc or decision under `.context/` holds only a `remote:` link, it's published: read it from its page, and make any update there instead of in `.context/`, as Published docs in the `agent-plugin:gather-context` skill says.
- Trace what the request touches in the code: who reads, writes, stores, sends, or shows the thing that changes, and whether the codebase already does something like it. The next two sections need this evidence.

## Check a change is needed

People often ask for a fix they have in mind, not the problem they have. Before choosing docs, ask what the user is trying to get done, and whether something smaller already does it: a one-time cleanup, a setting, or something the product or code can do today.

- If you find one that does the whole job, stop and ask before anything else. Say what it is, how to do it, what it costs or can't be undone, and what the change they asked for would add. Recommend one.
- If they take it, the plan ends there. Log their answer in `.context/decisions/technical.md`, write no docs, and go to Output. Don't do it for them.
- If they want the change anyway, or already said why they need it, go on and don't raise it again.
- If there's nothing smaller, go on and say nothing. Don't ask someone to justify a feature, and don't offer a way around that only does part of the job.

## Choose the docs

A doc earns its place when it settles something that would otherwise be guessed, or lets the user catch a mistake before code exists. Answer each question from the code, not from how big the request sounds.

| Doc | Skill | Write it when | Skip it when |
|---|---|---|---|
| `technical-scope.md` | `agent-plugin:write-technical-scope-doc` | What's in, what's out, or what done looks like could be read two ways, or the change could break code, data, or people beyond the lines it edits. Always, when any other doc is written: they all build on its checks. | The request already says what done looks like, and nothing else reads or depends on what changes, even if the same edit is made in many places. If one quick question is all that's unclear, ask it instead. |
| `technical-design.md`, with its files in `design/` | `agent-plugin:write-technical-design-doc` | Two good coders could build it in ways that matter to users, callers, or stored data. Or a mistake would be hard to undo or costly. Or the code needs restructuring first, or the change itself moves responsibilities between parts. | It copies a pattern the code already has. Small choices left over, such as a length limit, are settled in the scope. |
| `technical-breakdown.md` | `agent-plugin:write-technical-breakdown-doc` | It's too big to review as one PR. Or parts must be released in order, or are worth shipping on their own. Or restructuring has to land before a feature or fix. | It's one PR. |
| `technical-plan.md` | `agent-plugin:write-technical-plan-doc` | There's a breakdown. Or the work takes more than one `agent-plugin:implement` or `agent-plugin:refactor` run: it mixes fixing, adding, and restructuring, or has more than about three outcomes. Count an outcome as something a user or caller could check on its own, not each edge case of it. | One run covers it. Doc edits alone don't make it two. |

- **Small doesn't mean safe.** These need a design however few lines they take: permissions or secrets, running untrusted input, money, changing or deleting stored data, breaking something other code or people rely on, and work that can run twice or at the same time. Skip it only when the code already does this same thing, for the same kind of data, with the same consequences. A pattern that points the same way isn't enough: other tables deleting their children doesn't settle whether this one should.
- **Big doesn't mean complex.** The same simple edit in many places often fits one PR and one run. Even when it's too much for that, it needs a breakdown and a plan, not a design.
- **When it's close, skip the doc** and say what would change your mind. Adding one later is cheap. The exception is the list under Small doesn't mean safe: when one of those is close, write the design.
- **Several requests in one**: if parts serve different goals and one is useful without the other, or the request rests on something it doesn't mention and the code doesn't have, such as sharing in an app with no sign-in, say so and ask which part to plan first.
- If the user asked for a doc, or for all of them, write it. If they said to skip one, skip it. Before skipping a design on the list above, say what that risks and ask once. The scope can't be skipped while another doc is written: say so, and ask whether to write it or drop the others. What an active entry from Log it says the user asked for or skipped still holds; don't ask again.
- A doc that already exists counts as needed. If the change no longer needs it, ask the user whether to remove it.

Examples, to calibrate. The code decides, so the same request can land elsewhere in another codebase:

| Request | Docs | Why |
|---|---|---|
| Fix the wording of an error message | none | One behavior in one place. |
| Add an optional property, the way its neighbors work | scope | Nothing big to choose. The risk is who else reads it, which the scope's Blast radius shows. |
| Show an order's refunds on its page, the way its payments work | none | It only adds, the pattern settles it, and nothing depends on it yet. |
| Retry failed webhooks | scope, design | One run builds it, but limits, duplicates, and giving up are real choices. |
| Add archive, restore, bulk archive, a filter, and an export to orders, as customers already have | scope, plan | The pattern settles the design: archiving hides a record, can be undone, and means the same for orders. It's one PR, but too much for one run. |
| Build a sandbox where an AI agent runs code | scope, design, breakdown, plan | New parts, untrusted code, and several PRs. |

## Steps

1. **Decide**: choose the docs, then show the user one table with a row for each of the four: the doc, write or skip, and why. Each reason is a sentence or two about this change, with what you found in the code. "It's small" is not a reason; "`Order.note` already goes through the same three places" is. For a close call, add what would change it. Don't wait for an answer: the user can overrule you at any time.
2. **Log it** in `.context/decisions/technical.md`, in the format the `agent-plugin:gather-context` skill gives, so later skills and sessions know a missing doc was skipped on purpose. The heading is ``Which docs does `<slug>` need?`` and the answer names the docs to write, then each skipped one with its reason. Say which docs the user asked for or skipped, and carry that into every entry that replaces this one. Use `by: user` if there are any, otherwise `by: default`.
3. **None needed**: stop here. Write no docs, and go to Output.
4. **Write**: run the skill for each doc you chose, in the table's order. A doc is done when it exists with `status: approved` and was written for the docs you chose; skip done ones. Tell the skill that context is already gathered, name the focus file, and say which docs are being written, which are skipped, and which of those the user asked for or skipped. Wait for the user to approve each doc before starting the next. If they ask for changes, rerun that doc's skill with them. It updates the doc and sets later docs back to draft.
5. **Decide again** after each approval, and whenever a skill stops because the choice looks wrong. Each doc teaches you something: a technical question the code can't settle may call for a design, and a design that restructures first calls for a breakdown. If the choice changes, say what changed and why, and log a new entry that replaces the old one. If it doesn't, say nothing.

**When the choice doesn't match the docs that exist**, an approved doc can still be out of date:

- No design follows, but the scope has no Blast radius or still has questions For the design doc: rerun the scope skill.
- No breakdown follows, but the design still has questions For the breakdown: rerun the design skill.
- A doc was added or removed ahead of ones that exist: set those back to `status: draft`, so their skills run again.

Don't re-ask across docs. Answers go to `.context/decisions/`, and each skill reads it before its interview.

## Rules

- Don't edit code. Write only under `.context/` and to the pages of published docs, unless the user names another place.
- Don't write a doc yourself. If a skill stops for a reason you can't settle by deciding again, tell the user why and where it stopped.

## Output

- The path of each doc written, and one line naming the skipped ones.
- Any open questions left.
- With a plan: one line per milestone with its PR title.
- The next step:
  - With no change needed: how to do the smaller thing, step by step, with any warning first.
  - With a plan: `agent-plugin:multi-stages-implement` with the plan's path.
  - With no plan: `agent-plugin:implement`, or `agent-plugin:refactor` when no behavior changes, with the paths of the docs written and of `.context/decisions/`. With no docs, give it the request. If there's nothing to test, such as a wording fix, say a direct edit will do.
