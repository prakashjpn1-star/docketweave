# Text reconstruction and package publication

| Boundary | Contract |
| --- | --- |
| Input | Frozen base, certified outcomes, valid patch order and disposition IDs |
| Output | Selected immutable specification package with audit provenance |
| API | POST /publications and GET /publications/{id} |
| Requirements | DW07, DW09, DW10 |
| Acceptance | DW-A02, DW-A06, DW-A04, DW-A07, DW-A08 |

```mermaid
flowchart TD
    N0["Pin base digest, candidate decisions, editor revision and actual patch order"] --> N1
    N1["Immediately before publication recheck every pinned input, certification, prerequisite and conflict"] --> N2
    N2["Stage and verify export text, ballot receipts, applied order and deferred work"] --> N3
    N3["Rebuild independently from the source clause text using an elementary string-splice checker and independently enumerate small vote populations to verify counts and decisions"]
    N3 --> R["Return result with pinned input IDs"]
```

## Operation

1. Pin base digest, candidate decisions, editor revision and actual patch order. Build preview bytes outside the writer lock and record complete output digests.

2. Immediately before publication recheck every pinned input, certification, prerequisite and conflict. Store package payload plus the accepted domain receipt atomically.

3. Stage and verify export text, ballot receipts, applied order and deferred work. Select the package manifest atomically and retain the previous complete export on interruption.

4. Rebuild independently from the source clause text using an elementary string-splice checker and independently enumerate small vote populations to verify counts and decisions.

## Failure and consistency

An accepted motion can be unapplied. Encode text publication and motion acceptance as distinct fields and preserve every reason.

The browser displays source record IDs and exact blockers. Recheck mutable preconditions in the writer transaction. Store ordered audit evidence with the change and command receipt. Retry after commit resolves the original receipt. Cancel staged work before its publication boundary.

[Acceptance plan](../acceptance-plan.md) · [API contracts](../api.md)
