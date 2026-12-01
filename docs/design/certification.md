# Exact thresholds and ballot certification

| Boundary | Contract |
| --- | --- |
| Input | Closed ballot, frozen roster and last accepted votes |
| Output | Exact denominators, threshold comparison and immutable motion decision |
| API | POST /ballots/{id}/certify |
| Requirements | DW06, DW08 |
| Acceptance | DW-A03, DW-A05, DW-A06 |

```mermaid
flowchart TD
    N0["Count Y, N and abstentions once per eligible member"] --> N1
    N1["Quorum holds when C times quorum denominator is at least R times quorum numerator"] --> N2
    N2["Record both outcomes and the underlying counts"]
    N2 --> R["Return result with pinned input IDs"]
```

## Operation

1. Count Y, N and abstentions once per eligible member. Let R be roster size and C=Y+N+abstentions.

2. Quorum holds when C times quorum denominator is at least R times quorum numerator. Approval holds only if Y+N is positive and Y times approval denominator is at least (Y+N) times approval numerator.

3. Record both outcomes and the underlying counts. Certify once from CLOSED to CERTIFIED. Preserve separate reasons for unmet quorum, no decisive votes and insufficient approval.

## Failure and consistency

Threshold equality passes. Compute with exact integers and enforce bounds when storing results. Display percentages are illustrative.

The browser displays source record IDs and exact blockers. Recheck mutable preconditions in the writer transaction. Store ordered audit evidence with the change and command receipt. Retry after commit resolves the original receipt. Cancel staged work before its publication boundary.

[Acceptance plan](../acceptance-plan.md) · [API contracts](../api.md)
