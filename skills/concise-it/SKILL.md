---
name: concise-it
description: Make existing text more concise without losing its meaning or intent, whether a doc, prompt, skill, message, PR body, or code comment. One fresh sub-agent edits from a checklist and another checks the result. Use when asked to shorten, tighten, trim, condense, cut the fluff from, or make something more concise. Not for summarizing, which drops detail, or for refactoring code.
---

# Concise it

Say the same thing in fewer words. A reader of the new version should know, decide, and do exactly what a reader of the original would. There are two ways to fail: losing meaning, and playing it so safe that the text stays long. Protect what the text says, not how it says it.

The target is the argument: a file, pasted text, or something earlier in the conversation. With no argument, use the last substantial text you wrote. If that's unclear, ask.

## 1. Read and understand

Read the whole text and any link you need to understand it. Work out who reads it, what it should make them do, and what depends on its wording, such as a link to a heading or a script that parses it.

In a temporary directory outside the repo, save two copies: `original`, which stays untouched, and `draft`, which gets the edits. Keep the source's extension.

## 2. Write the checklist

Save `checklist.md` next to them, in two parts.

**Change**: what to cut or rewrite, where, and how. Cover every passage, from large to small: repetition (name the copy to keep), passages that do nothing or tell the reader what they already know, sections or bullets that could merge, then wordy sentences. Two facts that share a number or a date are not repetition.

**Keep**: the meaning that must survive, one fact per item. Note each in a few words; if you quote the original, its long wording comes back. Easy to lose:

- Strength: must, should, and may differ, and so do "up to 10" and "about 10". One word can carry it, but don't let a should or may turn into a plain order.
- Conditions, exceptions, and real uncertainty: "probably caused by" is not "caused by".
- Reasons and examples that help the reader judge a case the text doesn't cover, or settle an unclear rule.
- Order, when it matters, and tone that does a job, such as an apology or a warning.
- Contradictions and ambiguities. Don't pick a meaning: put conflicting statements side by side and report them.

Mark the few items that must stay verbatim: quotes, code, identifiers, error messages, frontmatter, and headings that something links to or parses.

No Change item may remove a Keep item. If nothing is worth changing, say the text is already tight and stop.

## 3. Update (sub-agent)

Spawn a fresh sub-agent with `model: "opus"` and `effort: "medium"`. Give it `draft`, `checklist.md`, who the reader is, any length the user asked for, and these instructions:

- Edit `draft` in place. Make every Change item, and keep every Keep item at the same strength.
- Rewrite each passage from its meaning, in the fewest plain words that carry it, instead of deleting words from the original sentences. Only items marked verbatim keep their wording.
- Then reread every sentence and ask what would be lost without it, or with half its words. If nothing, cut it.
- Add no claim, certainty, or instruction.
- Keep the author's voice and terms. Write full, grammatical sentences: shorter but harder to read is a failure.
- If a Change item would break a Keep item, keep the meaning and report the conflict.

## 4. Check (sub-agent)

Spawn another, same model and effort, so the checker isn't swayed by the reasoning behind the edits. Give it `original`, `draft`, `checklist.md`, and who the reader is, but not what the updater said. It makes no edits, and reports:

- Change items not done.
- Each Keep item: the line in `draft` that carries it, or that it's lost or changed in strength. New wording is fine, but a fact the reader has to work out from another sentence is lost.
- Anything else lost, since the checklist can miss things, and anything added.
- Anything that could still be shorter with no loss, with the shorter wording, and anything harder to read.

For anything but small trims, spawn a new updater with the findings, then a new checker. Restore a loss in the fewest words; don't paste the original sentence back. Apply good small trims yourself, and reread those sentences against the Keep items. After three rounds, restore the original wording of whatever still fails and tell the user.

If you can't spawn sub-agents, do steps 3 and 4 yourself and tell the user the check wasn't independent.

## 5. Deliver

Replace the file with `draft`, unless the user asked only for a suggestion. For anything else, reply with the new text, ready to copy.

Then give, briefly, the word count before and after, any cut the author might want back (never a Keep item: restore those), and any contradiction or ambiguity. If the user's length would cost meaning, say what would have to go and let them choose.
