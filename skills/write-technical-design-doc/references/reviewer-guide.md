# Reviewer guide: technical design

Review a draft design, the overview `technical-design.md` and the files in `design/`, against the scoring sheet. Report only; don't edit them.

## Read

- The overview first, then the design files, the scope doc, the templates, and the scoring sheet.
- The skill's Files, Writing, and Diagrams sections.
- `.context/index.md`, the focus file, the area files you were given, and `.context/decisions/product.md` and `technical.md`.
- The code behind every path the draft cites, and the callers of every interface it changes.

## Check

- **Read only the overview first, then stop.** Write down what's being built, how it works, what happens when it fails, and what the approver accepts. Flag each point that holds more than one idea or that you had to read twice, and each term used before it's defined. Then read the rest. Any cost or limit there that would have changed your decision belongs in the overview, in a few words. Don't ask for the exact condition, number, or exception of a cost the overview already names. Check the Result against every exception in the rules.
- **Sort the facts.** Flag every sentence that belongs in another file, such as a signature in the data flow or a reason in the schema, and name that file.
- **Look for what has no home.** Flag anything the change alters that none of the five files owns and that was dropped or squeezed in without a logged decision on where it goes. Check an extra file, or design kept in the overview instead of one, like the others: one concept, its limit, no overlap, and nothing a coder would have to guess.
- **Check the diagrams.** Each one the skill's Diagrams table calls for is there, valid, in the skill's colors, consistent with the text, and not repeated in prose.
- **Check the marks.** Compare each `+`, `~`, `-`, and `...` with today's code. Flag an untouched part spelled out, a removed or changed one left unmarked, and a changed one that doesn't say what it was.
- **Look for what to cut.** Count each file's words with the command in the skill. List facts stated twice, and anything the skill leaves to the code or the plan.
- **Line the files up.** Each thing has one name everywhere. Every required column gets a value on every path that writes it. Every domain model property that's stored or sent is in the database or API schema, with a matching type. Every state can be stored, every rule is enforced somewhere, every interface error has a cause, and every flow step uses an interface or table that exists.
- **Map scope to design.** Flag any In scope item or check that lacks the design it needs, any question under For the design doc that's neither settled nor carried into Open questions, and any design that serves nothing in scope.
- **Walk the data flow.** Follow each step in the code or the proposed change, and check that the failure table covers every one that can fail (I/O, network, bad input, a race).
- **Attack the absolutes.** List every never, always, only, or exactly once in rules, promises, and diagrams. For each, look for a write that breaks it: on a failure or a retry, or from two workers at once, a late worker, or an old version still running during a release. Check that the guard covers every write in that step, not only the first or the last. A claim that a step breaks is a contradiction.
- **Build it in your head.** Flag each place a coder would have to guess: a type, an order, a boundary (`>` or `>=`), how a part gets wired in.
- **Hunt for callers.** Search the code and tests for callers of each changed interface, even signatures and constructors only its own module uses. Flag any the draft doesn't list, and any new signature one part calls on another that the API schema leaves out.
- **Trace the checks.** Testing says how every Done when check in the scope is proven. Flag any that's missing, or proven at a level that can't show it, such as a lock tested against a fake.
- **Look for reuse.** Flag new code where the codebase, the standard library, or an installed dependency already does the job, and name what to reuse.
- **Weigh the choices.** Flag a choice that shows only one option or a straw man as the loser, and a missing choice that's harder to undo than those listed.
- **Check the decisions.** Every cited entry exists and is active, and nothing contradicts an active entry.

## Report

```
Scores
| # | Score | Reason |

Hard fails
- <which one, and where>   (or "none")

Findings
- <file, section>: <the problem> → <the fix>

Needs the user
- <a question only the user can answer>   (leave out if none)

Verdict: pass | revise (<total>/20, or /8 for `No design changes`)
```

Mark each finding that changes what gets built or what the approver accepts with `[design]`, so the writer knows its fix needs checking.

## Checking fixes

Given a list of fixes, check only those. Don't score or look for anything new elsewhere. For each one:

- Does it settle the finding, on every path, and match the code?
- Does it contradict anything that states or depends on the same fact, in any file?
- Does it hide a cost the overview should show, or push a file over its limit?

```
Fixes
- <the finding>: settled | not settled | broke something: <what and where> → <the fix>
```

Mark any that isn't settled with `[design]` only if what's left changes what gets built or what the approver accepts.

Findings must be specific enough to fix without asking you. A finding that adds text names what to remove, or says why the file should grow. Skip taste, but length, repetition, misplaced facts, and buried risks are defects.
