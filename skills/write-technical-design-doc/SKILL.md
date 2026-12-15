---
name: write-technical-design-doc
description: Write the technical design doc for a scoped change: a one-read overview to approve, plus a separate file each for the domain model, domain logic, data flow, API schema, and database schema. Interviews the user, researches the code, and loops a fresh reviewer over the draft before publishing to `.context/plans/`. Use when asked to design a change, decide its domain model, business rules, data flow, API, or database schema, or write a design doc.
---

# Write technical design doc

Write an overview a person can approve in one read, `.context/plans/<slug>/technical-design.md`, and one file per concept in `.context/plans/<slug>/design/`, with the detail a coder needs. Together they say how the scoped change works and why this approach over the others. The argument is the request.

## Files

| File | Owns | Never holds | Template | Words, at most |
|---|---|---|---|---|
| `technical-design.md` | the idea, what the approver accepts, the choices and why | signatures, columns, steps in detail | `template.md` | 800 |
| `design/domain-model.md` | the entities, value objects, and enums: what each is, its properties and their types, how they relate, their states | tables, columns, methods, request and response shapes, steps | `domain-model-template.md` | 800 |
| `design/domain-logic.md` | what is always true, how decisions are made, validation, defaults | which part does it, code, columns | `domain-logic-template.md` | 900 |
| `design/data-flow.md` | which part does what, in order, and what happens when a step fails | signatures (a bare method or endpoint name is fine), columns, reasons for a rule | `data-flow-template.md` | 1,000 |
| `design/api-schema.md` | the exact shape of what other code uses: endpoints, page URLs, events, commands, config keys, code interfaces, how they're wired together, and who calls the changed ones | what only one file sees, steps, columns | `api-schema-template.md` | 1,400 |
| `design/database-schema.md` | tables, columns, keys, indexes, migration | what an entity or property means, business rules | `database-schema-template.md` | 900 |

- Always write the overview. Write a design file only when the change adds or alters what it owns; list the others under Not changed.
- **Which code goes in the API schema**: any signature, constructor, or exception that changes, or that's new and one part in the data flow calls on another, even if only its own module uses it. Otherwise whoever builds each side has to guess it. A helper only its own file uses stays out.
- Limits are for a large change and exclude Sources; aim for half on a small one. Count with `awk '/^## Sources/{exit} /^```mermaid/{s=1} !s{for(i=1;i<=NF;i++) if($i ~ /[[:alnum:]]/) n++} /^```$/{s=0} END{print n}' <file>`, which skips Mermaid blocks. Never pad to reach a limit, or cut a cost, a contract, or a failure to fit one. If a drafted file still doesn't fit after cutting, propose a split as `../technical-planning/references/splitting.md` says, unless the user or an active decision already settled it. If they keep it as one, let it run over.
- **When something fits none of the five**, such as screens, infrastructure, a prompt, or a security model, propose an extra file instead of squeezing it in or dropping it. Give its name, what it owns, its headings, and why none of the five fits. Before writing it, ask with AskUserQuestion, offering How it works in the overview as the alternative. Log the answer in `.context/decisions/technical.md` and cite it in the overview's Sources. The file is `design/<what-it-owns>.md`, at most 900 words, starts with the same `part of:` line, ends with Build notes and Sources, and is listed under Design files.
- **For a screen**, propose `design/screens.md` with these headings, one set per screen:
  - Layout: a plain-text sketch, then what's in each area, in order.
  - Controls: what each one does, and when it's hidden or disabled.
  - States: loading, empty, error, and partly loaded, with what the user sees and the exact words.
  - Look: existing components to reuse, and what color or format means.

  The page's URL goes in the API schema, which data is allowed or compared in the domain logic, and when data loads in the data flow. Recommend the overview instead only when a line or two describes the whole change, such as a new label or column. Anything that needs a sketch, a dialog, or several states gets the file, even on a small change: in the overview it crowds out what the approver must decide.
- Only the overview has a status; approving it approves the design files too.
- A refactor that moves responsibilities needs a design too. Result says what stays the same, How it works shows before and after, Fit lists each piece of restructuring, and Testing says what pins today's behavior.
- Leave test cases, file lists, and doc edits to the plan, and log text and what only one file sees to the code.

## Before starting

- Run the `agent-plugin:gather-context` skill with the request as its focus, unless your caller says context is already gathered and names the focus file. `<slug>` is the focus file's slug.
- Read `.context/index.md`, the focus file, the area files the request touches, and the root `AGENTS.md` with any nested ones on the path.
- Read `.context/decisions/product.md` and `technical.md` if they exist.
- A doc or decision under `.context/` that holds only a `remote:` link is published: read and update it on its page, not in `.context/`, as Published docs in the `agent-plugin:gather-context` skill says.
- **Needs** `technical-scope.md`. If it's missing, say so and ask whether to run `agent-plugin:write-technical-scope-doc` first. If it's a draft, say so and go on.
- Find out from your caller, or the active entry ``Which docs does `<slug>` need?`` in `.context/decisions/technical.md`, whether a breakdown follows. If not, leave out For the breakdown and settle its questions under Rollout. If the change then needs more than one PR, or restructuring that must land before a feature or fix, tell your caller at Publish.
- Update an existing `technical-design.md` and its design files instead of starting over. If it holds everything in one file, split it.

## Steps

1. **Frame** (optional): ask 1–3 high-level questions about the overall approach if neither the scope nor the code settles it.
2. **Research**: trace the current flow end to end. Find every caller of anything that changes, the patterns and code to reuse, and whether the current structure needs restructuring first. Settle each scope question under For the design doc, or carry it into Open questions. Propose a file for anything the change alters that none of the five files owns (see Files).

   If the change alters nothing the five files or an extra one would own, it needs no design, so skip step 3. But if `agent-plugin:technical-planning` called you and didn't say the user asked for this doc, stop and tell it why, so it can drop this doc.
3. **Deep dive**: interview the user (see Interview) on the entities, their properties, and who owns them; business rules; the flow and where it can fail; API and database shape; compatibility and migration; options worth weighing; and testing.
4. **Draft**: fill the templates in `references/` and write the files in place, with `status: draft` in the overview.
   - Write the design files in the Files table's order, so later ones reuse earlier words and rule numbers. Write the overview last, in at most about 650 words, since review adds to it.
   - For What you're agreeing to, go through every rule, failure, and choice, and keep those an approver would object to or be surprised by.
   - Check that the Result promises no more than the rules and their exceptions do.
   - Test every rule, promise, and diagram that says never, always, only, or exactly once against each write in the data flow, including those on a failure, a retry, a late or second worker, or an old version still running during a release. Name what stops each write from breaking it, or else add the guard or write the exception into the rule.
   - Then cut every fact stated twice and count each file's words.
   - Settle the names before anyone reviews or approves them: run the `agent-plugin:review-name` skill on the names the design files add or change, such as entities, properties, states, endpoints, and tables. Use each name it recommends in every file. If the user chose the old name, ask first. Skip this if the design adds no names.
   - If no design is needed, write only the overview's Summary, `No design changes: <why>`, Sources, and any other overview section with something to say. Still review it.
5. **Review**: run the loop in Review.
6. **Publish**: show the overview's path, Summary, What you're agreeing to, the For you questions, and a link to each design file. Ask the user to answer the questions. Log each answer in `.context/decisions/`, update the files, and remove the question. Then ask them to approve or change the design. Set `status: approved` only when they approve and For you is empty. If you added this doc or changed an approved one, set every later doc in `.context/plans/<slug>/` back to `status: draft`.

## Interview

- Draft 7–12 questions. Drop any that an active entry in `.context/decisions/`, an upstream doc, or the code already answers, and cite that source under Sources instead. If none are left, skip the interview.
- Tag each product (what users see, scope, priorities) or technical (data, interfaces, libraries, patterns).
- Ask with the AskUserQuestion tool, up to 4 per call, your recommended answer first, marked (Recommended).
- Log each answer in `.context/decisions/product.md` or `technical.md` as soon as you get it, in the format the `agent-plugin:gather-context` skill gives. Log defaults you pick without asking too, with `by: default`.
- If the code contradicts an active decision, ask again and mark the old entry superseded.

## Review

- Give a fresh sub-agent the paths of the overview and every design file, the absolute paths of this `SKILL.md` and its `references/` folder, the upstream docs, and the `.context/` files you read. Don't pass your reasoning.
- Fix the reviewer's findings by rewording, moving, or cutting before adding, and recount the words. Put a missing condition or exception in the design file that owns it; change the overview only when the approver would decide differently. Then reread the overview as the approver, and split or cut any sentence you had to read twice. Spawn a new reviewer each round; never reuse one. Stop when it passes, or after 3 rounds.
- **Check the last fixes.** Fix the last round's findings too, even after a pass. Late fixes are as likely to be wrong as the draft, so spawn one more fresh sub-agent if any cleared a hard fail, or changed what gets built or what the approver accepts, such as a rule, an outcome, an interface, a column, or a cost. Give it the same files and, for each of those fixes, the finding, what changed, and where. It follows Checking fixes in the reviewer guide; it's not a fourth review. Fix what it finds, and don't check again.
- If the last round didn't pass, the design has passed once the fix check finds its hard fails and every `[design]` fix settled, since only wording is left. Otherwise, tell the user what still fails. Either way, tell them about any design change nobody has checked.
- A finding only the user can settle becomes a question, not a guess.

## Writing

- Plain English, short sentences, one idea each. Bullets and tables over paragraphs. Domain terms are fine; define one the first time a newcomer wouldn't know it.
- Each template's headings, in order. Leave out empty sections; never pad.
- **Say each fact once**, in the file that owns it. Elsewhere, point to it with its number and a few words: "R5, in order per entity". The overview may preview a design file, without its detail. A property may appear in up to three files: the domain model alone gives its meaning, the API schema its exact shape in a signature or payload, and the database schema its column.
- **Show the change, not the whole thing.** Mark each property, column, signature, setting, or rule `+` added, `~` changed, or `-` removed, and say what a changed one was: "was `int`, in seconds". Collapse everything untouched into one `...`; name an untouched thing only when a changed one can't be understood without it.
  - Class diagram: put the mark in front of the property or the relation's label, and tag the entity `new`, `changed`, or `removed`. An entity is changed only if its own properties or states change. One that only gains or loses a relation shows `...`, with the mark on the relation.
  - Table: marks go in a narrow first column, left out when the whole table is new. `...` is one row.
  - Code or payload: a `diff` block for an existing one, a normal block for a new one.
  - Rules: the mark goes before the number. A removed rule stays listed with what replaces it; if it had no number, it gets the next one.
  - An all-new file says `Everything here is new.` instead of the legend, and uses marks only in diagrams, which keep the color.
  - Flow: the mark starts a numbered step, and an untouched stretch is one message, step, or box named `...`. A removed step goes under Today, not in the diagram or the numbering.
- **One name per thing** in every file. When code must use another word, the domain model's In code column, the API schema, or the Parts table says which entity or part it stands for.
- **What you're agreeing to**: about 6 points at most, the one most likely to change the approver's mind first. Leave the section out if there's nothing to accept.
  - Each point is one idea, in at most two short sentences: the effect, then what it means in practice. Exact conditions, numbers, and exceptions stay in the file that owns them, with a pointer such as "(R5)".
  - Give consequences, not features or settings: "about 8 minutes of failures, then we give up", not "10 attempts".
  - Past 6, leave points that wouldn't change the approver's decision in their design files. Add a seventh rather than pack separate gaps into one, where the approver would miss them all.
  - A cost stated in Choices doesn't need a point too.
- **For you** holds only questions whose answer changes what the approver accepts. For smaller technical ones, pick the safe default, log it with `by: default`, and put it in the file that owns it.
- **Choices**: up to 5, hardest to undo first. The rest stay in `.context/decisions/`.
- **Numbers**: P for points, R for rules, N for build notes, which count up across files so each number is used once. After approval, never change or reuse a number; add at the end.
- **Build notes**: only what a capable coder would get wrong and the code wouldn't tell them.
- **Tables**: if a column would say the same in every row, say it once above the table instead.
- Don't link to a design file this change doesn't have.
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

- Use Mermaid for each diagram the table calls for, in place of the prose or column it shows, never beside a copy.
- Color only what changed, like a git diff. Copy these fills exactly:

  | | Color | Style |
  |---|---|---|
  | added | green | `fill:#2ea04333,stroke:#2ea043` |
  | changed | yellow | `fill:#d2992233,stroke:#d29922` |
  | removed | red | `fill:#f8514933,stroke:#f85149` |

  - Flowchart and state diagram: one `classDef` per color used, then `class <ids> added`. Mark the label of an arrow that changed between two unchanged boxes.
  - Class diagram: `style <Name> <style>` per entity. Marks show the changed properties, since Mermaid can't color a single one.
  - Sequence diagram: wrap the steps in `rect rgba(46,160,67,0.15)` for added, `rgba(210,153,34,0.15)` for changed, or `rgba(248,81,73,0.15)` for removed, and close it with `end`.
  - ER diagram: no color, since older Mermaid versions fail on it. Mark the relation's label.
- Never put a space after a mark in a label: `+pays`, not `+ pays`, which some Mermaid versions read as a list and reject.
- Draw none for the API schema: signatures and examples say it better, and the order of calls belongs to the data flow.
- Keep tables for failures, settings, validation, and columns. Sketch a screen in plain text.
- Use at most about 12 boxes or 12 messages; split a bigger diagram. Use the text's names, in plain words.
- Double-quote labels with punctuation in flowcharts and ER diagrams. In class diagrams, quote only the how-many. Leave sequence messages and state labels unquoted. Don't use `;` or `#` in any label.
- Render every diagram if a Mermaid tool is installed. Otherwise, check the syntax line by line and tell the user they weren't rendered.

## Rules

- Don't edit code. Write only under `.context/` and to the pages of published docs, unless the user names another place.
- Reuse what the codebase already has before designing anything new, and follow its conventions.
- Don't widen the scope. Anything the design needs that the scope leaves out goes to Open questions.
