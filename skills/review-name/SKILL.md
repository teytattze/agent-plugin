---
name: review-name
description: Review a name, or the names a diff or doc adds, by having two sub-agents argue it out, one for the most accurate name and one for the name that best fits the repo's vocabulary. Covers functions, types, fields, files, endpoints, tables, flags, features, and skills. Use when asked what to call something, whether a name is good, for a better name, or to review naming. Suggests names; doesn't rename anything.
---

# Review name

A good name is accurate, so a reader who sees only the name guesses right, and it fits, so it uses the word the repo already uses for that thing. The two can pull apart. One sub-agent argues for each, and you decide.

## Target

The argument: one or more names, something that has no name yet, a diff, or a doc. With no argument, use the names the current branch adds or changes, including uncommitted changes (`git diff $(git merge-base HEAD origin/HEAD)`, plus untracked files).

You orchestrate, and the sub-agents only read. If you can't spawn sub-agents, or your caller told you not to, do each role yourself in order and say the review wasn't independent.

## 1. Screen

For a diff or a doc, list the names it adds or changes that are used outside the function or section that introduces them. Skip locals, names a framework or external API dictates, and names that were there before.

Read what each one really does or holds, then search the repo for other words for the same thing and other things with the same word. Keep a name only if you can say which problem it has:

- **Misleads**: it promises something the thing doesn't do, or hides something a caller must know, such as a write inside a `get`.
- **Vague**: it would fit many other things here as well, such as `data`, `process`, or `Manager`.
- **Clashes**: the repo uses another word for this thing, or this word for another thing.
- **Breaks a pattern**: its siblings share a form it doesn't follow, such as verb order, plural, casing, or a unit suffix.

"I'd have called it something else" isn't a problem. If no name is left, say so in one line and stop.

If a written rule alone settles a name, such as a missing unit suffix, fix it by the rule and skip to Output. It needs no discussion.

Skip this step for names the user asked about directly: those always go on.

## 2. Brief

Write a few lines per name: what the thing does or holds, with its side effects, units, and limits; who uses it; its kind; and its `path:line` or the doc section. Give facts from the code or doc, not your opinion or your favorite. If you can't say what the thing is, ask the user: no name can fix that.

Then ask whether the name or the code is wrong. The code is wrong when it does something its name, its siblings, or its callers give no reason to expect, such as a `get` that deletes, or two unrelated jobs in one function. Say so in the brief, with the fix, and have the agents name the thing as it would be after the fix.

## 3. Propose (2 sub-agents, in parallel)

Give both the same brief, covering all the names. Each returns up to three candidates per name, best first, with a reason for each. The current name may be one of them.

- **Accuracy**: what would a reader who sees only this name, where it's used, expect? Find the name that makes them right about what it does, when it applies, and what it costs. Read the code, not only the brief. Add a word only if leaving it out would mislead. Ignore what the repo calls things.
- **Repo fit**: what would this be called if the repo's authors had named it? Read the naming rules in `AGENTS.md`, `doc/engineering/`, and `.context/conventions.md`, where they exist, then the names of sibling and related things. Back each candidate with a written rule, or with `path:line` examples and how many there are. Say when the repo is split or has no pattern.

## 4. Discuss

Skip any name where both put the same candidate first: that one wins unless step 5 finds a problem with it. For the rest, send each agent the other's report as written. Continue the same two agents if you can, otherwise spawn fresh ones with both reports. For each name, each one must:

- attack the other's top candidate with evidence: a case where it misleads, or a place in the repo it clashes with
- concede, defend its own, or offer a name that does both jobs, and say what changed its mind

One round is enough, but wait for both replies before deciding. Agreeing is fine, but not without a reason. If they swap sides, weigh their reasons yourself.

## 5. Decide

Check the evidence that decides it in the code yourself: agents miscount and misread. Then pick from where the agents ended up, in this order:

1. A name that misleads loses, even if the repo uses it.
2. A written rule or a clear pattern beats a slightly more precise word.
3. Between equals, keep the current name. Otherwise take the shorter one.

Search for the winner to make sure nothing else in its scope has it. If the repo's own word is the misleading one, recommend the accurate name and say what else would need renaming to stay consistent. Don't recommend that wider rename as part of this change.

If the code is the problem, recommend fixing it and give the name that's right afterwards, which may be the current one. Don't recommend a name that spells out the flaw, such as `deleteExpiredAndGetBalance`. If the behavior turns out to be intended, the name does have to say it, so give that name as the fallback.

## Output

Answer the question first if the user asked one. Then, for each name, most harmful first:

```
`<current>` → `<recommended>` (or: keep `<current>`), <path:line>
- Problem: <which one, and the evidence; leave out if you keep it>
- Fix the code: <what to change, and the name to use if the behavior is intended; leave out if the code is fine>
- Most accurate: `<name>`, <why>
- Best repo fit: `<name>`, <the rule or the examples>
- Why this one: <what settled it>
- Cost: <what a rename touches, if it's stored, public, or used elsewhere>
```

Most accurate and Best repo fit are your verdict after the discussion, not each agent's first pick. When one name is both the most accurate and the best fit, put those two lines in one. If it's truly a close call, say so and name the runner-up.

Report only. Don't rename anything unless the user or your caller asks.
