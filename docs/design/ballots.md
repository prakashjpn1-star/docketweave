# Frozen roster and vote lifecycle

| Boundary | Contract |
| --- | --- |
| Input | Draft rules, roster revision, vote selection and expected vote revision |
| Output | OPEN ballot or one ordered accepted vote revision |
| API | POST /ballots/{id}/open, POST /ballots/{id}/votes and POST /ballots/{id}/close |
| Requirements | DW04, DW05, DW09 |
| Acceptance | DW-A03, DW-A04, DW-A07 |

```mermaid
flowchart TD
    N0["Open DRAFT in a write transaction after validating dependencies, at least one eligible member and rational thresholds in [0,1]"] --> N1
    N1["While OPEN allow an eligible member to submit one vote or replace their current vote with the expected vote revision"] --> N2
    N2["Close under the same writer lock"]
    N2 --> R["Return result with pinned input IDs"]
```

## Operation

1. Open DRAFT in a write transaction after validating dependencies, at least one eligible member and rational thresholds in [0,1]. Copy eligible IDs and threshold numerators/denominators into immutable ballot inputs.

2. While OPEN allow an eligible member to submit one vote or replace their current vote with the expected vote revision. Retain the old vote versions and audit evidence. A fresh vote has expected revision zero.

3. Close under the same writer lock. Freeze the last accepted vote per voter and its recorded sequence. A vote committed before close is included. A later vote is rejected. Retry a committed command by its receipt.

## Failure and consistency

Calculate results from frozen vote evidence only. Roster updates, display roles and editor actions cannot alter eligibility or closed votes.

The browser displays source record IDs and exact blockers. Recheck mutable preconditions in the writer transaction. Store ordered audit evidence with the change and command receipt. Retry after commit resolves the original receipt. Cancel staged work before its publication boundary.

[Acceptance plan](../acceptance-plan.md) · [API contracts](../api.md)
