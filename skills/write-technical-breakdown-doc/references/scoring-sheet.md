# Scoring sheet: technical breakdown

Score each criterion 0 (missing or wrong), 1 (partly), or 2 (fully).

**Pass**: no hard fail, no criterion at 0, a 2 on criterion 6, and a total of at least 13 of 16.

If the design was skipped on purpose, "the design" below means the scope and the existing pattern Changes names, and one area of a repeated edit that changes no behavior is a valid `refactor` milestone.

## Hard fails

- A milestone with nothing someone can check. A layer counts as checkable when its criteria say what its callers can now do.
- Restructuring that the design's Fit section names, folded into a `feat` or `fix` milestone instead of its own `refactor` milestone ahead of it.
- A numbered scope check that no milestone covers, with no reason under Not covered.
- A dependency cycle, or a milestone that depends on a later one.
- A milestone marked to start before another merges, when both change the same code or it can't be built and tested without the other's.
- A milestone that leaves the main branch broken, or a feature half-working for users with no flag.

## Criteria

| # | Criterion | 2 means |
|---|---|---|
| 1 | Split | Milestones follow technical layers from the inside out (usually a new feature) or domains (usually an existing one), and Order says why. Each delivers something someone can check, or is a `refactor` one that changes no behavior. |
| 2 | Coverage | Every numbered scope check is met by a criterion, and the parts of a split check add up to the whole. Not covered is empty or each item says why. |
| 3 | Shippable alone | Each milestone can merge alone and the main branch keeps working. |
| 4 | Order | Dependencies are explicit, real, and point only backward. Each milestone says when it can start, and none waits without a reason. The order is explained. |
| 5 | Size | Each milestone fits one PR under 1000 changed lines that a reviewer can read in one sitting. |
| 6 | Acceptance criteria | Each is numbered within its milestone and is one outcome someone can accept or reject without reading the code. It names its scope check or design part, promises no more than that, and states any limit the design sets. None names a test, a command, or an internal part, repeats another line, or is a detail the reader wouldn't notice. A `refactor` milestone names the behavior that must stay the same. |
| 7 | Matches the design | Changes map to parts of the design. No behavior, interface, or storage is added. |
| 8 | Conventions | Plain English, short sentences, the template's headings in order, no filler, no empty sections, readable by someone who wasn't in the interview. |
