---
name: concise-it
description: Make existing text more concise without losing its meaning or intent, whether a doc, prompt, skill, message, PR body, or code comment. Writes a checklist of what to change and what to keep, then has one fresh sub-agent make the edits and another check that nothing was lost and nothing is still wordy. Use when asked to shorten, tighten, trim, condense, or cut the fluff from something, or to make it more concise. Not for summarizing, which drops detail, or for refactoring code.
---

# Concise it

Say the same thing in fewer words. This is not a summary: a reader of the new version should know, decide, and do exactly what a reader of the original would.

You read, write the checklist, and deliver. Fresh sub-agents edit and check, so the checker isn't swayed by the reasoning behind the edits. If you can't spawn sub-agents, do both steps yourself, one after the other, and tell the user the check wasn't independent.

There are two ways to fail: losing meaning, and playing it so safe that the text stays long. Protect what the text says, not how it says it.

The target is the argument: a file, pasted text, or something earlier in the conversation. With no argument, use the last substantial text you wrote. If that's unclear, ask.

## 1. Read and understand

Read the whole text, and whatever it links to that you need to understand it. Work out who reads it, what it should make them do, and what else depends on its wording, such as a link to one of its headings or a script that parses it.

Make a temporary directory outside the repo. Save an untouched copy of the text there as `original`, and a second copy as `draft`, both with the source's extension. All edits go to `draft`.

## 2. Write the checklist

Save it as `checklist.md` in the same directory, in two parts.

**Change**: what to cut or rewrite, and how, pointing to the exact place. Go through every passage, not just the worst ones, from large to small:

- Repetition: name the one place that keeps the point. Two facts that share a number or a date are not repetition.
- Passages that do nothing: preambles, recaps, announcements of what comes next, and anything the reader already knows.
- Structure: sections or bullets that make one point, or a list that would be shorter as a sentence.
- Wordy sentences: passive voice, weak verbs, hedges stacked on hedges, and filler ("in order to" → "to").

**Keep**: the meaning that must survive, one item per fact, so each can be checked alone. Note each in as few words as you can instead of quoting it, or the updater will copy the long wording back in. For example, "Please make sure that the oven has been fully preheated before the dough goes in, because otherwise the crust is not going to rise properly" becomes "preheat fully before the dough goes in, or the crust won't rise".

- Facts, numbers, names, dates, links, and commands.
- Requirements and their strength: must, should, and may are not interchangeable, and neither are "up to 10" and "about 10". One word is enough to carry it: "it would generally be advisable to label" → "you should label". Watch for a should or may turning into a plain order.
- Conditions, exceptions, and scope: "only if", "unless", "up to 3".
- Real uncertainty: "probably caused by" must not become "caused by".
- Reasons that help the reader judge a case the text doesn't cover, and examples that settle something a rule leaves unclear.
- Order, when it matters, and tone, when it does a job, such as an apology or a warning.
- Ambiguities and contradictions. Don't pick a meaning for the author. Put statements that conflict next to each other, so the reader sees the conflict, and report it.

Mark the few items that must stay verbatim: quotes, code, commands, identifiers, error messages, frontmatter, and headings that something links to or parses. Everything else is free to be reworded.

Then check the two parts against each other: no Change item may remove a Keep item.

Nothing worth changing? Say the text is already tight and stop.

## 3. Update (sub-agent)

Spawn a fresh sub-agent with `model: "opus"` and `effort: "medium"`. Give it the paths of `draft` and `checklist.md`, who the reader is, any length the user asked for, and these instructions:

- Edit `draft` in place. Make every Change item, and keep the meaning of every Keep item at the same strength.
- Rewrite each passage from its meaning, in the fewest plain words that carry it. Don't just delete words from the original sentences. Only items marked verbatim keep their wording.
- Then reread every sentence and ask what would be lost without it, or with half its words. If nothing, cut it. Add no claim, certainty, or instruction the text doesn't make.
- Keep the author's voice, terms, and language, and write full, grammatical sentences. Don't drop articles or invent abbreviations to save space: shorter but harder to read is a failure.
- If a Change item would break a Keep item, keep the meaning and report the conflict.

## 4. Check (sub-agent)

Spawn another fresh sub-agent with the same model and effort. Give it the paths of `original`, `draft`, and `checklist.md`, and who the reader is. Don't pass on what the updater said. It makes no edits, and reports:

- Each Change item: done or not done.
- Each Keep item: kept, changed in strength, or lost, quoting the line in `draft` that carries it. Different wording is fine when it tells the reader the same thing. A fact the reader has to work out from another sentence is lost.
- Anything else in `original` that `draft` lost, since the checklist can miss things.
- Anything in `draft` that `original` doesn't say.
- Anything in `draft` that could still be shorter with no loss, with the shorter wording.
- Any sentence that got harder to read.

If it finds a problem, spawn a new updater with the findings, then a new checker. Fix a loss with the fewest words that restore the meaning, not by pasting the original sentence back. If all that's left is small trims, apply the good ones yourself and skip the extra round, but reread each sentence you touched against the Keep items, since nobody checks it after you. After three rounds, stop, restore the original wording for whatever is still failing, and tell the user.

## 5. Deliver

- **A file**: replace it with `draft`, unless the user asked only for a suggestion.
- **Anything else**: reply with the new text, ready to copy.

Then add one line with the word count before and after. List any cut the author might want back (never a Keep item: put those back instead), and any ambiguity or contradiction you found. If the user's length couldn't be met without losing meaning, say what would have to go and let them choose. Otherwise stop there.
