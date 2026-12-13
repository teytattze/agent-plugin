# Scoring sheet: technical scope

Score each criterion 0 (missing or wrong), 1 (partly), or 2 (fully).

**Pass**: no hard fail, no criterion at 0, a 2 on criterion 8, and a total of at least 13 of 16.

## Hard fails

- An In scope item with no check that can be carried out, unless its checks are tagged *(open)* and listed under Open questions.
- A cost, risk, or limit that would change an approver's mind is missing from What you're agreeing to.
- The doc contradicts itself.
- The code contradicts a claim about it.
- An In scope item contradicts an active entry in `.context/decisions/`.
- The Goal describes how it's built instead of what changes for the user.
- No design follows, and Blast radius is missing or leaves out a place that could break, or a question is left for the design.

## Criteria

| # | Criterion | 2 means |
|---|---|---|
| 1 | Problem and goal | Says who has the problem and what happens today, then what changes for them, with no implementation. |
| 2 | Approvable from the top | From the text above In scope alone, a newcomer can say what ships, what they're accepting, and what they must answer. |
| 3 | Boundaries | In and Out of scope are specific. Every Out item says why. Out of scope lists only what someone would otherwise assume ships. |
| 4 | Checks | Every check is numbered, is one outcome someone else can check or is tagged *(open)*, and adds to its heading. Every promise in the Goal has a check or an open question. |
| 5 | Grounded | Every claim about today's code has a path in Sources, and the code supports it. |
| 6 | Decisions | Every choice the doc relies on is in `.context/decisions/`. Sources cites the entries behind What you're agreeing to. No open question hides in prose. |
| 7 | Stays at scope | No data model, file list, implementation steps, library choices, helper names, or wiring. Blast radius, when no design follows, says in plain words what is affected, not how to build it. |
| 8 | Short and clear | Within the word limit you were given, not counting Sources; over it scores 1 at most, whatever the reason. A Summary of about 100 at most. Up to 6 points under What you're agreeing to and 8 In scope items. Each fact once, with the exceptions in the reviewer guide. Headings that alone tell the scope, plain English, short sentences, the template's headings in order, no empty sections. |
