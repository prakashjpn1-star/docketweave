# Amendment spans and conflict analysis

| Boundary | Contract |
| --- | --- |
| Input | Exact base digest, half-open code-point range, replacement text and dependencies |
| Output | Validated proposal, conflict reasons or deterministic preview |
| API | POST /amendments and POST /comparisons |
| Requirements | DW02, DW03, DW07 |
| Acceptance | DW-A01, DW-A02, DW-A06 |

```mermaid
flowchart TD
    N0["Bind every patch to its immutable clause revision and text digest"] --> N1
    N1["Sort spans within one clause and base"] --> N2
    N2["Build prerequisite edges from stable amendment IDs"] --> N3
    N3["Advance accepted amendments in stable topological order and track base coordinates mapped to the current text"]
    N3 --> R["Return result with pinned input IDs"]
```

## Operation

1. Bind every patch to its immutable clause revision and text digest. Convert browser UTF-16 offsets to Unicode code-point indexes. INSERT requires start=end and nonempty text. DELETE requires a nonempty range and empty replacement.

2. Sort spans within one clause and base. Nonempty ranges conflict when they intersect. Insertion into the interior of a replaced or deleted span conflicts. Two inserts at the same point require an explicit ordering decision. An insertion at a span boundary is allowed with the declared tie order.

3. Build prerequisite edges from stable amendment IDs. Reject unknown IDs or cycles with a closed witness path. The candidate set may omit drafts, but every applied dependency must be an accepted selected amendment or a pinned prior applied disposition.

4. Advance accepted amendments in stable topological order and track base coordinates mapped to the current text. For independent compatible patches on the same base, prove equivalence to descending original range order and batch them. At the same start, apply the nonempty operation first so a boundary insertion remains before the edited span. Never guess a rebase.

## Failure and consistency

A closed vote can accept two conflicting patches. Preserve both voting outcomes and block publication until a reviewed successor resolves the conflict.

The browser displays source record IDs and exact blockers. Recheck mutable preconditions in the writer transaction. Store ordered audit evidence with the change and command receipt. Retry after commit resolves the original receipt. Cancel staged work before its publication boundary.

[Acceptance plan](../acceptance-plan.md) · [API contracts](../api.md)
