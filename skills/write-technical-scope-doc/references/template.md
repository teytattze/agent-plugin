# Scope: <what will be different, in plain words>

plan: `<slug>` · status: draft | approved · updated: <YYYY-MM-DD>

## Summary

**Problem.** <who has it and what happens today, 1–2 short sentences>

**Goal.** <what changes for them; what, not how; 1 sentence>

**What ships.** <the change in 1–2 sentences, defining only the terms the rest of the doc needs; leave out if the Goal says it>

## What you're agreeing to

1. **<A cost, risk, gap, or limit the approver might object to, as a full sentence.>** <What it means in practice, 1 sentence.>

## Open questions

For you:

- <a question the approver must settle>

For the design doc:

- <a question the design will settle; leave out when no design follows>

## In scope

Each numbered line is a Done when check. <What each tag used below means, e.g. *(by hand)*: checked manually, result in the PR description. *(unit)*: a committed unit test. *(open)*: no method agreed yet. No tag: read it in the PR.>

### 1. <A behavior this change delivers, as a short sentence>

<a rule or limit the checks don't show, 1–2 sentences, if any>

- **1.1** <one outcome someone else can check> *(<tag>)*

## Out of scope

- **<A thing someone would otherwise assume ships>**: <why, or what to do instead, in a few words>

## Blast radius

<only when no design follows>

| What's affected | What happens to it |
|---|---|
| <something that reads, writes, stores, sends, or shows what changes, in plain words> | <changes how, or why it keeps working; the number of the check that shows it, if it could break> |

## Constraints

- <a deadline, compatibility, performance, or policy limit specific to this change (not a standing repo rule), or a part of a split that has to merge first; leave out if none>

## Sources

- Decisions: [product](../../decisions/product.md), [technical](../../decisions/technical.md)
- Point <n>: product | technical, "<the entry's heading in `.context/decisions/`>"
- <a claim above about today's code>: `path:line`
