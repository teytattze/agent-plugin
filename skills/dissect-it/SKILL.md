---
name: dissect-it
description: "Turn a messy or ambiguous thought into a clear structure: find the real question, break it top-down into dimensions that don't overlap, abstract it into one reusable idea, and show the user how they were thinking. Clarifies; doesn't solve, plan, or decide. Use when the user says \"dissect it\", dumps unorganized thoughts, asks to organize, untangle, or break down their thinking or something ambiguous, or asks how they're thinking about something or why they keep going in circles. Not when they want an answer, or something built or fixed, however messy the message is. To scope, plan, or split a code change, use `technical-planning` instead."
---

# Dissect it

The argument is the thought. Without one, use this conversation, or ask for a raw dump if there's nothing yet.

The structure is theirs, not yours. Use their words for the things they named, and quotation marks only for their exact words. Put *(mine)* after each dimension or answer you add; if you added them all, say so once above the list.

Requests are about a topic by default, and the dimensions are the main part. If one is about their thinking ("how am I thinking about this", "why do I keep going in circles"), the result changes as the template describes.

## Steps

Read `references/result-template.md` first. Work through these steps before replying, and show only the result.

1. **Collect**: split the input into single points: goals, facts, assumptions, constraints, options, feelings, questions. An opinion stated as a fact is an assumption. If a point could mean two things, read it with the sentences around it; if it's still unclear, say which reading you used. Read files or links they point to, but research nothing beyond that.
2. **Find the question**: write the one question all the points are trying to answer.
   - Go up a level from a solution: "should I use X?" is often "how do I get Y?".
   - If it only rewords the input, work out from their points what the goal is for, or what goes wrong without it.
   - It must not contain a claim they didn't make, or already answer a dimension.
   - A deadline or meeting is usually why they're asking now, not the question.
   - If your question is narrower than the one they opened with, say what it leaves out.
   - If there are several questions, dissect the one the others depend on, or the one with the most points. Park the rest and offer to dissect them next.
3. **Cut**: split the question into 2–5 dimensions.
   - A dimension is a question whose possible answers are alternatives. "Cost" is a topic; "How much can I lose: a weekend, or my savings?" is a dimension. Word it so they could answer it straight away.
   - Cut the whole level one way: by part, stage, person, cause, or trade-off. Name the cut concretely: "stages of a note's life", not "parts of the problem". Try at least two ways and keep the one that makes the hard part easiest to see.
   - Every option they named is a possible answer, or goes under the table with why it belongs to a different level.
   - Add a second level only where a dimension's answer has parts of its own and is useless without them.
   - Then test the cut:
     - **Bundle**: split a dimension if its answers could all be true at once, or if it joins two questions. Asking which matters "most" or "mainly" doesn't fix it. For goals that can coexist, ask which wins when they pull apart.
     - **Overlap**: check every pair. If an answer to one gives away the other, merge them. If one only matters for some answers to the other, nest it under that one.
     - **Coverage**: make up an answer to every dimension, then answer the question from those alone. If you can't, a dimension is missing. If switching a row's answer wouldn't change the answer to the question, drop the row and park its points. Move any point that doesn't help choose between its row's answers.
     - **Blind spot**: run their most concrete example through the cut. If it or the question clearly depends on something they never brought up, or a word they never defined ("important", "better"), add that as a dimension, within the 5. If the whole question rests on it, put it above the table as a premise to check. If nothing is missing, add nothing.
   - If there are more than 5 dimensions, nest the closest ones. If a test fails, cut again, at most twice, then keep the best cut and say where it's weak.
4. **Abstract**: say what kind of problem this is, not how to solve it, in one sentence that would still be true for a different case. If nobody could disagree with it, or it would fit any messy input, go more specific. Then name it in a few words.
5. **Mirror**: look at how they were thinking, not what about. First trace the path: where they started, what turned them, where they stopped. Then, by default, keep the one move that shaped the thinking most. If none stands out, keep only the path.
   - Moves that tangle: a solution picked before the question, two questions treated as one, an assumption carrying the weight, a jump between levels, a key word left undefined, the same step repeated without settling anything.
   - Gaps between what they said and did: something agreed to and not done, a reason they half believe, a thing that matters and was never said to the person it involves. Never park one: these often explain the circling better than the topic does.
   - Moves that help: questioning their own premise, naming what they don't know. Look for the moment they nearly reached the real question, then moved on. Say what it opened up, without praise.
   - Use only their own moves, not those of people they mention. If their points make a move reasonable, drop it or say so. An answer to your own question isn't a move.

## Ask

Ask only in these two cases, once, and wait for the answer before you cut.

- **Two readings** that lead to different questions in step 2: use the AskUserQuestion tool, with one reading per option. Put a best guess first only if their words favor it.
- **Too little**, when the input only names a topic or goal: ask in plain text for one recent example of it.

Otherwise state your reading and go on. If something unclear is already an open dimension, leave it open; don't also assume an answer.

## Output

Fill in the template. Print the result in the conversation, or to a file only if the user names one.

End by asking whether the question and the cut match what they meant. If they correct you, go back to the step they corrected and show only what changed.

## Rules

- Don't solve, recommend, plan, or pick an option unless they ask after seeing the structure.
- Lose nothing. Every distinct point is under a dimension, in How you were thinking, or parked. Merge or group points before you drop one.
- Say each insight once. In short, The pattern, each move, and Next make one plain claim each. If two match, replace one with something else from the input, or cut it.
- Keep it easier to read than the input. Draft, count the words, then cut repeats before wording.
  - One line in: 150 words, no headings or table. Give the question, 2–3 dimensions as a list, the pattern in one sentence, one move if the line shows one, and Next.
  - Up to about 400 words in: aim for 300, never over 400. They came with too much in their head, and a long reply puts the mess back. Spend the words like this:
    - The question, the line under it, and In short: 60.
    - Dimensions: 3–4 rows, with each question under 20 words and each What you said cell under 15.
    - Parked and Weak spot: one short line each, only if needed. Explain a parked point only if they'd be surprised to see it there.
    - The pattern: 35. How you were thinking: 60. Next: 25.
    - For a request about their thinking: How you were thinking 170, at most 45 per move; all dimensions together 70.
  - Longer, a file, or a whole conversation: 700. Group similar points under a label that names each one.
- Describe moves, not the person: "You compared tools before naming the goal", not "you're impulsive". Say what happened in this input, not what they always do.
- Plain English, one idea per sentence. No framework names (MECE, first principles) and no jargon they didn't use.
