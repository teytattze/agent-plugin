---
name: structure-it
description: Restructure an existing document so a person can follow it, without changing what it says. Fixes the breakdown, the heading levels, the grouping, and the order. One fresh sub-agent restructures from a checklist and another checks that the meaning survived. Use when asked to structure, restructure, reorganize, or reorder a doc, fix its hierarchy or flow, or when someone says a doc, spec, guide, README, or prompt is messy, all over the place, or hard to follow. Not for shortening text (`concise-it`), organizing raw thoughts (`dissect-it`), or restructuring code (`implement`).
---

# Structure it

Say the same things in a shape a person can follow: the reader sees what the doc is about, finds their part from the headings alone, and never needs something that comes later. There are two ways to fail: losing or changing meaning while moving text, and adding headings to the old order without fixing it.

The target is the argument: a file, pasted text, or something earlier in the conversation. With no argument, use the last substantial text you wrote. If that's unclear, ask.

## 1. Read and understand

Read the whole text and any link needed to understand it. Work out:

- Who reads it, and whether they read it through, follow it as steps, or look things up.
- The main point, in one sentence.
- The 3–6 questions the reader comes with, in the order they'd ask them.
- What depends on its shape: links to its headings, section numbers cited elsewhere, a tool that parses it, a template it must follow. If it's a file, search the repo for these.

Then run the Outline tests and the Change list in step 2 against the doc as it is. If it passes, change nothing: say the structure works, report what step 5 asks for, and stop. If only one part fails, fix only that part.

In a temporary directory outside the repo, save two copies with the source's extension: `original`, which stays untouched, and `draft`, which gets the edits.

## 2. Write the checklist

Save `checklist.md` next to them, as notes in four parts, with nothing repeated between parts.

**Reader**: the reader, the main point, and their questions, from step 1.

**Outline**: the new headings, nested, with what goes under each and where in the original it comes from. Every passage has a place. Design it from the reader's questions, not by rearranging the old headings, then test it:

- **Top**: the opening gives the main point, and anything the reader must know before acting.
- **Split**: the sections at one level are the same kind of thing (such as all steps), don't overlap, and together cover their parent.
- **Level**: a detail sits under what it details. Things that matter equally, or that don't contain each other, share a level.
- **Order**: what the reader needs first comes first: time order for steps, otherwise the most important or most general first. A term, prerequisite, or warning comes before it's needed, and a rule that overrides others comes before them.
- **One home**: each topic is explained in one place, with pointers only where a reader would otherwise miss it or go wrong. If a short doc needs many pointers, the split is wrong: move what's used together into one section. An opening may repeat the main point, and a step may briefly repeat a warning. One audience's own rules get one section, pointed to from the rules it changes.
- **Depth**: as flat as the content allows. A doc of a page or so rarely needs more than labelled bullets below its top-level headings. Merge a heading with a single child, or with too little under it for anyone to look for it by name. Split a section that answers two questions.
- **Headings**: each one tells the reader what they'll find: "Roll back a release", not "Notes".

**Change**: each structural problem in the original, where it is, and the fix. Look inside sections too, since dense paragraphs are hard to use even under a good outline:

- A sequence becomes numbered steps, one action each. Anything needed first, such as an approval or a warning, comes before the step's command, and is a step of its own if it can stop the reader. A command to copy gets its own code block.
- The same facts about several things become a table, with what the reader needs most, such as the recommended option, first. Separate parallel items become bullets.
- Reasoning stays as prose, because it falls apart in bullets.
- A sentence with several rules is split, one rule each.

**Keep**: the facts this restructure could break, one per item, in a few words. Skip the safe ones, since the checker compares the whole text. Moving text most easily breaks:

- Scope that comes from position. A line under "Staging" applies only to staging, and must say so if it moves out.
- Conditions, exceptions, and strength: must, should, and may differ.
- Links between statements, such as "because" or "unless".
- Order that carries meaning, such as steps or a ranking.
- Near-duplicates that differ in a number, a condition, or who they apply to: they're separate facts.
- Contradictions and ambiguities. Don't pick a meaning; report them. Put conflicting statements side by side, with a short note in the doc that they conflict. Add no note for an ambiguity, and none at all in a prompt or a file a tool reads, since it would change the behavior.

Mark what must stay verbatim: quotes, code, commands, identifiers, error messages, frontmatter, and headings that something links to or parses.

Last, check the Outline against Keep, and change it if a section would narrow or widen a fact's scope.

## 3. Restructure (sub-agent)

Spawn a fresh sub-agent with `model: "opus"` and `effort: "medium"`. Give it `original`, `draft`, `checklist.md`, and these instructions:

- Rebuild `draft` to match the Outline, making every Change item and keeping every Keep item at the same strength.
- Keep the author's words and reword only where the new place or form needs it: a heading, a missing subject or scope, a joining sentence, a sentence cut to fit a step or a table cell, or two copies of one fact merged into one.
- Watch for lost strength in steps and tables: "we should rotate the keys" isn't "we rotate the keys".
- Fix what each move breaks: "above", "below", "as mentioned", "this" and "it" whose subject is gone, step and section numbers, a table of contents, and links to headings.
- Add no fact, advice, or certainty. A new link can be advice too: linking a problem to a fix the author didn't connect to it tells the reader to use that fix. An opening uses only what the doc already says.
- Don't cut content to save space. Add links at the top only if the doc is too long to scan or used in a hurry, and only to what readers would jump to.
- If the Outline doesn't fit the content or would break a Keep item, keep the meaning and report it.

For several docs, spawn one sub-agent per doc, in parallel. Don't split one doc between sub-agents: its order and cross-references need one editor.

## 4. Check (sub-agent)

Spawn another fresh sub-agent, same model and effort, so the reasoning behind the edits doesn't sway it. Give it `original`, `draft`, and `checklist.md`, but not what the restructurer said. Put the reader and their questions in its prompt, so it can do the first part before it sees the Outline. It makes no edits, and works in this order:

1. **As the reader**, with only `draft` open: for each question, pick a section from the headings alone, then see if it has the answer. Report each miss, and each place that needs something from later on.
2. **Against `original`**, passage by passage: report anything lost, added, or changed in strength, scope, or order. Then check each Keep item. Report only failures, each with the line from both files.
3. **Against `checklist.md`**: report Outline tests that fail, Change items not done, changed verbatim items, and broken links and references.

A small fix changes wording, a link, or the form of one passage. Make it yourself, in the checklist too if that caused the problem, and reread the passage against the Keep items. For anything more, such as a lost fact or a section that has to move, correct the checklist if the Outline was at fault, then spawn a new restructurer with the findings, then a new checker. After three rounds, restore the original wording of whatever still fails and tell the user.

If you can't spawn sub-agents, do steps 3 and 4 yourself and tell the user the check wasn't independent.

## 5. Deliver

Replace the file with `draft`, unless the user asked only for a suggestion. Update links elsewhere in the repo to renamed headings. If it isn't a file, reply with the new text, ready to copy.

Then briefly report the new outline, the main moves and why, any merged repeats, and any contradiction, ambiguity, or gap for the author to settle. Don't fill gaps yourself. If the doc should be split into several files, or is also too long, say so and let the user choose.
