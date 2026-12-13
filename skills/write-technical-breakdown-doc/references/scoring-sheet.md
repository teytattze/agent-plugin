# Scoring sheet: technical breakdown

Score each criterion 0 (missing or wrong), 1 (partly), or 2 (fully).

**Pass**: no hard fail, no criterion at 0, a 2 on criterion 6, and a total of at least 13 of 16.

If the design was skipped on purpose, read "the design" below as the scope and the existing pattern Changes names. One area of a repeated edit that changes no behavior is a valid `refactor` milestone, not a layer.

## Hard fails

- A milestone that's a layer (only models, only UI, only plumbing) with nothing someone can check. A `refactor` milestone for restructuring the design's Fit section names is not a layer.
- Restructuring the design's Fit section names, folded into a `feat` or `fix` milestone instead of its own `refactor` milestone ahead of it.
- A numbered check from the scope that no milestone covers, with no reason under Not covered.
- A dependency cycle, or a milestone that depends on a later one.
- A milestone that can start before another merges, when both change the same code or it can't be built and tested without the other's.
- A milestone that leaves the main branch broken or a feature half-working for users with no flag.

## Criteria

| # | Criterion | 2 means |
|---|---|---|
| 1 | Vertical slices | Every milestone delivers a behavior someone can check end to end, or is a `refactor` milestone that changes no behavior. |
| 2 | Coverage | Every numbered scope check is met by a criterion, and the parts of a split check add up to the whole. Not covered is empty or each item says why. |
| 3 | Shippable alone | Each milestone can merge on its own and the main branch keeps working. |
| 4 | Order | Dependencies are explicit, real, and point backward only. Each milestone says when it can start, and none waits without a reason. The order is explained. |
| 5 | Size | Each milestone fits one PR a reviewer can read in one sitting. |
| 6 | Acceptance criteria | Each is numbered within its milestone and is one outcome someone can accept or reject without reading the code. It names its scope check or design part and promises no more than that, with any limit the design sets in the line. None names a test, a command, or an internal part, repeats another line, or is a detail the reader wouldn't notice. A `refactor` milestone names the behavior that must stay the same. |
| 7 | Matches the design | Changes map to parts of the design. No behavior, interface, or storage is added. |
| 8 | Conventions | Plain English, short sentences, the template's headings in order, no filler, no empty sections, readable by someone who wasn't in the interview. |
