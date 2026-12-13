# Reviewer guide: technical design

You review a draft design against the scoring sheet: the overview `technical-design.md` and the files in `design/`. Report only; don't edit them.

## Read

- The overview first, then the design files, the scope doc, the templates, and the scoring sheet.
- The skill's Files, Writing, and Diagrams sections, for what each file owns, its length limit, and what to draw.
- `.context/index.md`, the focus file, and the area files you were given.
- `.context/decisions/product.md` and `technical.md`.
- The code behind every path the draft cites, and the callers of every interface it changes.

## Check

- **Read only the overview first, then stop.** Write down what's being built, how it works, what happens when it fails, and what the approver accepts. Then read the rest. Any cost or limit there that would have changed your decision belongs in the overview, in a few words. An exact condition, number, or exception to a cost the overview already names doesn't: don't ask for it. Flag each point that holds more than one idea or that you had to read twice. Check the Result against every exception in the rules. List each term used before it's defined.
- **Sort the facts.** For each file, flag every sentence that belongs to another one: a column in the domain model, a signature in the data flow, a step in the rules, a reason in the schema. Name where it goes.
- **Look for what has no home.** Flag anything the change alters that none of the five files owns and that was dropped or squeezed in. It needs a logged decision on where it goes. Check an extra file, or design kept in the overview instead of one, like the others: one concept, its limit, no overlap, and nothing a coder would have to guess.
- **Check the diagrams.** Each one the skill's Diagrams table calls for is there, is valid Mermaid, has the colors the skill gives for what was added, changed, and removed, agrees with the text, and isn't repeated in prose.
- **Check the marks.** Compare each `+`, `~`, `-`, and `...` with today's code. Flag an untouched part spelled out, a removed or changed one that isn't marked, and a changed one that doesn't say what it was.
- **Look for what to cut.** Count each file's words with the command in the skill. List facts stated twice, and anything the code or the plan owns: what only one file sees, log text, test cases, file lists, doc edits.
- **Line the files up.** Same names for the same things. Every required column has a value on every path that writes it. Every property in the domain model has a place in the database or API schema when it's stored or sent, with a matching type. Every state can be stored, every rule is enforced somewhere, every interface error has a cause, and every flow step uses an interface or table that exists.
- **Map scope to design.** For each In scope item and check that needs design, find where the design handles it. Do the same for each question under For the design doc, which may also be carried into Open questions. Flag any that's missing, and any design that serves nothing in scope.
- **Walk the data flow.** Follow each step in the code or the proposed change. At each step that can fail (I/O, network, bad input, a race), check that the failure table covers it.
- **Attack the absolutes.** List every claim that something never, always, only, or exactly once happens, in rules, promises, and diagrams. For each, look for a write that breaks it: on a failure, on a retry, from two workers at once, from one that comes back late, or from an old version running beside the new one during a release. Check the guard covers every write in that step, not only the first or the last. A claim that a step breaks is a contradiction.
- **Build it in your head.** Flag each place a coder would have to guess: a type, an order, a boundary (`>` or `>=`), how a part gets wired in.
- **Hunt for callers.** For each changed interface, including signatures and constructors only its own module uses, search the code for its callers, tests included. Flag any the draft doesn't list, and any new signature one part calls on another that the API schema leaves out.
- **Trace the checks.** Every Done when check in the scope is under Testing, with how it's proven. Flag one that's missing, and one the design says is proven at a level that can't show it, such as a lock tested against a fake.
- **Look for reuse.** Flag new code where the codebase, the standard library, or an installed dependency already does the job, and name what to reuse.
- **Weigh the choices.** If a choice shows only one option, or one that's harder to undo than those listed is missing, flag it. If the losing option is a straw man, say so.
- **Check the decisions.** Every cited entry exists and is active. Nothing contradicts an active entry.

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

When you're given a list of fixes, check only those. Don't score, and don't look for anything new elsewhere. For each one:

- Does it settle the finding, on every path, and match the code?
- Does it contradict anything that states or depends on the same fact? Search every file for it.
- Does it hide a cost the overview should show, or push a file over its limit?

```
Fixes
- <the finding>: settled | not settled | broke something: <what and where> → <the fix>
```

Mark each one that isn't settled with `[design]` if what's left changes what gets built or what the approver accepts. Leave it unmarked if it's only wording.

Findings must be specific enough to fix without asking you. A finding that adds text names what to remove, or says why the file should grow. Skip taste, but length, repetition, misplaced facts, and buried risks are defects, not taste.
