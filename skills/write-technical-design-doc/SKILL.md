---
name: write-technical-design-doc
description: Write the technical design doc for a scoped change: a one-read overview to approve, plus a separate file each for the domain model, domain logic, data flow, API schema, and database schema. Interviews the user, researches the code, and loops a fresh reviewer over the draft before publishing to `.context/plans/`. Use when asked to design a change, decide its domain model, business rules, data flow, API, or database schema, or write a design doc.
---

# Write technical design doc

Write `.context/plans/<slug>/technical-design.md`, an overview a person can approve in one read, and one file per concept in `.context/plans/<slug>/design/`, with the detail a coder needs. Together they say how the scoped change works and why this approach over the others. The argument is the request.

## Files

| File | Owns | Never holds | Template | Words, at most |
|---|---|---|---|---|
| `technical-design.md` | the idea, what the approver accepts, the choices and why | signatures, columns, steps in detail | `template.md` | 800 |
| `design/domain-model.md` | the entities, value objects, and enums: what each is, its properties and their types, how they relate, their states | tables, columns, methods, request and response shapes, steps | `domain-model-template.md` | 800 |
| `design/domain-logic.md` | what is always true, how decisions are made, validation, defaults | which part does it, code, columns | `domain-logic-template.md` | 900 |
| `design/data-flow.md` | which part does what, in order, and what happens when a step fails | signatures (a bare method or endpoint name is fine), columns, reasons for a rule | `data-flow-template.md` | 1,000 |
| `design/api-schema.md` | the exact shape of what other code uses: endpoints, page URLs, events, commands, config keys, code interfaces, how they're wired together, and who calls the changed ones | what only one file sees, steps, columns | `api-schema-template.md` | 1,400 |
| `design/database-schema.md` | tables, columns, keys, indexes, migration | what an entity or property means, business rules | `database-schema-template.md` | 900 |

- Always write the overview. Write a design file only when the change adds or alters what it owns, and list the others under Not changed.
- **Which code goes in the API schema**: a signature, constructor, or exception belongs there, even when only its own module uses it, if it exists today and changes, or if it's new and one part in the data flow calls it on another. Two people building the two sides would otherwise have to guess it. A helper only its own file uses stays out.
- Limits are for a large change and leave out Sources. Aim for half on a small one. Count with `awk '/^## Sources/{exit} /^```mermaid/{s=1} !s{for(i=1;i<=NF;i++) if($i ~ /[[:alnum:]]/) n++} /^```$/{s=0} END{print n}' <file>`, which skips Mermaid blocks. Never pad to reach one, and never cut a cost, a contract, or a failure to fit one: if it doesn't fit, ask the user whether it's two changes. If they say it's one, log that decision and let the file run over.
- **When something fits none of the five**, such as screens, infrastructure, a prompt, or a security model, don't squeeze it in or drop it. Propose an extra file: its name, what it owns, its headings, and why none of the five fits. Ask with AskUserQuestion before writing it, along with the choice to put it in the overview instead, under How it works. Log the answer in `.context/decisions/technical.md` and cite it in the overview's Sources. An extra file is `design/<what-it-owns>.md`, at most 900 words, starts with the same `part of:` line, ends with Build notes and Sources, and is listed under Design files.
- **For a screen**, propose `design/screens.md` with these headings, one set per screen: Layout (a plain-text sketch, then what's in each area, in order), Controls (what each one does, and when it's hidden or disabled), States (loading, empty, error, and partly loaded, with what the user sees and the exact words), and Look (existing components to reuse, and what color or format means). The page's URL goes in the API schema, which data is allowed or compared in the domain logic, and when data loads in the data flow. Recommend the overview instead only when a line or two describes the whole change, such as a new label or column. Anything that needs a sketch, a dialog, or several states gets the file, even on a small change: in the overview it crowds out what the approver has to decide.
- Only the overview has a status. Approving it approves the design files too.
- A refactor that moves responsibilities needs a design too. The Result says what stays the same, How it works shows before and after, Fit lists each piece of restructuring, and Testing says what pins today's behavior.
- Test cases, file lists, and doc edits belong to the plan. What only one file sees, and log text, belong to the code. Leave them all out.

## Before starting

- Run the `agent-plugin:gather-context` skill with the request as its focus, unless your caller says context is already gathered and names the focus file. `<slug>` is the focus file's slug.
- Read `.context/index.md`, the focus file, and the area files the request touches. Read the root `AGENTS.md` and any nested ones on the path.
- Read `.context/decisions/product.md` and `.context/decisions/technical.md` if they exist.
- If a doc or decision under `.context/` holds only a `remote:` link, it's published: read it from its page, and make any update there instead of in `.context/`, as Published docs in the `agent-plugin:gather-context` skill says.
- **Needs** `technical-scope.md`. If it's missing, say so and ask whether to run `agent-plugin:write-technical-scope-doc` first. If it's a draft, say so and go on.
- Find out whether a breakdown follows: your caller says, or the active entry ``Which docs does `<slug>` need?`` in `.context/decisions/technical.md` does. If none follows, leave out For the breakdown and settle its questions under Rollout. If the change then turns out to need more than one PR, or restructuring that has to land before a feature or fix, tell your caller at Publish.
- If `technical-design.md` already exists, update it and its design files instead of starting over. If it holds everything in one file, split it.

## Steps

1. **Frame** (optional): if the scope leaves the overall approach open, ask 1–3 high-level questions about it. Skip when the scope or the code already settles it.
2. **Research**: trace the current flow end to end. Find every caller of anything that changes, and the patterns and code the design can reuse. Check the fit: can the current structure take this change as it is, or does something need restructuring first? Settle each of the scope's questions under For the design doc, or carry it into Open questions. List what the change alters that none of the five files owns, and propose a file for it (see Files). If the change needs no design, meaning it alters nothing the five files own and nothing that would need an extra one, skip step 3. If `agent-plugin:technical-planning` called you and didn't say the user asked for this doc, stop instead and tell it why no design is needed, so it can drop this doc.
3. **Deep dive**: interview the user (see Interview) on the entities, their properties, and who owns them, the business rules, the flow and where it can fail, API and database shape, compatibility and migration, the options worth weighing, and how to test it.
4. **Draft**: fill the templates in `references/` and write the files in place, with `status: draft` in the overview. Write the design files in the order of the Files table, so the later ones use the words and rule numbers of the earlier ones. Write the overview last, at no more than about 650 words, since review adds to it. For What you're agreeing to, go through every rule, failure, and choice, and keep the ones an approver would object to or be surprised by. Check the Result against every exception in the rules, so it promises no more than they do. Test every rule, promise, and diagram that says never, always, only, or exactly once: go through each write in the data flow, including the ones on a failure, a retry, a late or second worker, or an old version still running during a release, and name what stops it from breaking the rule. If nothing does, add the guard or write the exception into the rule. Then cut every fact stated twice and count each file's words. If the change needs no design, write only the overview's Summary, `No design changes: <why>`, Sources, and any of the overview's other sections that have something to say, and still review.
5. **Review**: run the loop in Review.
6. **Publish**: show the overview's path, its Summary, What you're agreeing to, the questions under For you, and a link to each design file. Ask the user to answer those questions. Log each answer in `.context/decisions/`, update the files to match, and remove the question. Then ask them to approve or change the design. Set `status: approved` only when they approve and For you is empty. If you added this doc, or changed one that was already approved, set every later doc in `.context/plans/<slug>/` back to `status: draft`.

## Interview

- Draft 7–12 questions. Drop each one that an active entry in `.context/decisions/`, an upstream doc, or the code already answers, and cite that source under Sources instead. If none are left, skip the interview.
- Tag each question product (what users see, scope, priorities) or technical (data, interfaces, libraries, patterns).
- Ask with the AskUserQuestion tool, up to 4 per call. Put your recommended answer first, marked (Recommended).
- Write each answer to `.context/decisions/product.md` or `technical.md` as soon as you get it, in the format the `agent-plugin:gather-context` skill gives. Log defaults you pick without asking too, with `by: default`.
- If the code contradicts an active decision, ask again and mark the old entry superseded.

## Review

- Spawn a fresh sub-agent. Give it the paths of the overview and every design file, the absolute paths of this `SKILL.md` and its `references/` folder, the upstream docs, and the `.context/` files you read. Don't pass your reasoning.
- It returns scores, hard fails, and findings. Fix the findings by rewording, moving, or cutting before adding, and recount the words. Put a missing condition or exception in the design file that owns it; the overview changes only when the approver would decide differently. After each round, read the overview again as the approver, and split or cut any sentence you had to read twice. Then spawn a new reviewer. Never reuse one. Stop when it passes, or after 3 rounds.
- **Check the last fixes.** The last round's findings get fixed too, even after a pass, and a late fix is as likely to be wrong as the draft was. If any of those fixes changed what gets built or what the approver accepts, such as a rule, an outcome, an interface, a column, or a cost, or cleared a hard fail, spawn one more fresh sub-agent. Give it the same files, plus a list of those fixes: the finding, what changed, and where. It follows Checking fixes in the reviewer guide: only whether each fix works, not a fourth review. Fix what it finds, and don't check again.
- If the last round didn't pass, the design has passed once the fix check finds its hard fails and every `[design]` fix settled, so what's left is only wording. Otherwise, tell the user what still fails. Either way, tell them about any change to the design that nobody has checked.
- A finding only the user can settle becomes a question, not a guess.

## Writing

- Plain English. Domain terms are fine; define one the first time a newcomer wouldn't know it.
- Short sentences, one idea each. Bullets and tables over paragraphs.
- Each template's headings, in order. Leave out empty sections; never pad.
- **Say each fact once**, in the file that owns it. Elsewhere, point to it with its number and a few words: "R5, in order per entity". The overview may preview a design file, without its detail.
- **Show the change, not the whole thing.** Mark each property, column, signature, setting, or rule `+` added, `~` changed, or `-` removed. Collapse everything untouched into one `...`. For a changed one, say what it was: "was `int`, in seconds". Name an untouched thing only when a changed one can't be understood without it.
  - Class diagram: the mark goes in front of the property or the relation's label, and the entity's tag says `new`, `changed`, or `removed`. An entity is changed only if its own properties or states change. One that only gains or loses a relation stays untouched: it shows `...`, and the mark goes on the relation.
  - Table: the mark goes in a narrow first column, and `...` is one row. Leave the column out when everything in the table is new.
  - Code or payload: a `diff` block for an existing one, a normal block for a new one.
  - Rules: the mark goes in front of the number. A removed rule stays listed with what replaces it; if it never had a number, it gets the next one.
  - A file where everything is new says `Everything here is new.` in place of the legend, and uses no marks outside diagrams. In a diagram it keeps the color.
  - Flow: the mark goes at the start of a numbered step. A removed step goes under Today, not in the diagram or the numbering.
  - Flow: one message, step, or box named `...` for an untouched stretch.
- **A property appears in up to three files, each with its own job.** The domain model says what it means. The API schema gives its exact shape in a signature or payload, and the database schema its column. Neither explains it again.
- **One name per thing** in every file. When code must use another word, the domain model's In code column, the API schema, or the Parts table says which entity or part it stands for.
- **What you're agreeing to**: about 6 points at most, one idea each, the one most likely to change the approver's mind first. Consequences, not features. Turn settings into effects: "about 8 minutes of failures, then we give up", not "10 attempts". Two short sentences at most: the effect, then what it means in practice. Its exact conditions, numbers, and exceptions stay in the file that owns them, with a pointer such as "(R5)". If there are more than 6, leave the ones that wouldn't change the approver's decision in their design files. Add a seventh rather than pack separate gaps into one point, because the approver then misses all of them. A cost stated in Choices doesn't need a point too. Leave the section out if there's nothing to accept.
- **For you** holds only questions whose answer changes what the approver accepts. Settle smaller technical ones yourself: pick the safe default, log it with `by: default`, and put it in the file that owns it.
- **Choices**: up to 5, hardest to undo first. The rest stay in `.context/decisions/`.
- **Numbers**: P for points, R for rules, N for build notes. Build notes count up across files, so each number is used once. After approval, numbers never change: add at the end, and don't reuse a removed one.
- **Build notes**: only what a capable coder would get wrong and the code wouldn't tell them.
- **Diagrams**: use Mermaid wherever the table in Diagrams says one helps. A diagram replaces the prose or column it shows; it never sits next to a copy of it.
- **Tables**: leave out a column that would say the same in every row, and say it once above the table.
- Leave out a link to a design file this change doesn't have.
- Every claim about today's code has a `path` or `path:line` in that file's Sources. Elsewhere, paths appear only under Fit, Parts, Compatibility, and Migration.
- No filler, hedging, or restating the request.
- Write for someone who wasn't in the interview: say what was decided instead of "as discussed".

## Diagrams

| File | Draw | When | It replaces |
|---|---|---|---|
| overview | `flowchart` from trigger to outcomes | two or more parts, or more than one outcome | a prose walkthrough |
| domain model | `classDiagram` with each entity's properties and types, and how many on each relation; no methods | any new or changed entity | a type column, and sentences about relations |
| domain model | `stateDiagram-v2`, with the cause on each arrow | three or more states | a "moves to" column |
| domain logic | `flowchart` of a decision | three or more branches | the numbered branches |
| data flow | `sequenceDiagram` with `autonumber`, so failures can name a step, and method or endpoint names on the arrows | three or more parts take turns | the numbered steps |
| database schema | `erDiagram` with keys only, no other columns | two or more related tables | sentences about relations |
| extra file | whichever of these fits | as above | as above |

- Color what changed, like a git diff, and leave what's unchanged uncolored. The fills are see-through, so they work on light and dark pages. Copy them exactly:

  | | Color | Style |
  |---|---|---|
  | added | green | `fill:#2ea04333,stroke:#2ea043` |
  | changed | yellow | `fill:#d2992233,stroke:#d29922` |
  | removed | red | `fill:#f8514933,stroke:#f85149` |

  - Flowchart and state diagram: one `classDef` per color used, then `class <ids> added`. Put a mark on the label of an arrow that changed between two unchanged boxes.
  - Class diagram: `style <Name> <style>` per entity. Mermaid can't color a single property, so the marks show those.
  - Sequence diagram: wrap the steps in `rect rgba(46,160,67,0.15)` for added, `rgba(210,153,34,0.15)` for changed, or `rgba(248,81,73,0.15)` for removed, and close it with `end`.
  - ER diagram: no color, since older Mermaid versions fail on it. Put the mark on the relation's label.
- Never put a space after a mark in a label: `+pays`, not `+ pays`. Some Mermaid versions read the space as a list and show an error.
- None for the API schema: signatures and examples say it better. The order of calls belongs to the data flow.
- Keep tables for failures, settings, validation, and columns. Sketch a screen in plain text, since Mermaid can't draw one.
- At most about 12 boxes, or 12 messages. Split a bigger one. Use the same names as the text, in plain words.
- In flowcharts and ER diagrams, put labels with punctuation in double quotes. In class diagrams, quote only the how-many. Leave sequence messages and state labels unquoted. Don't use `;` or `#` in any label.
- Render every diagram if a Mermaid tool is installed. If not, read each one line by line for syntax, and tell the user they weren't rendered.

## Rules

- Don't edit code. Write only under `.context/` and to the pages of published docs, unless the user names another place.
- Reuse what the codebase already has before designing anything new. Follow its conventions.
- Don't widen the scope. Anything the design needs that the scope leaves out goes to Open questions.
