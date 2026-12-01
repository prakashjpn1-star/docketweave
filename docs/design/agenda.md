# Agenda and reviewed dispositions

| Boundary | Contract |
| --- | --- |
| Input | Ordered meeting items, motion IDs and editorial decisions |
| Output | Audited decision or immutable successor decision |
| API | POST /agenda/{id}/decisions |
| Requirements | DW08 |
| Acceptance | DW-A05, DW-A06 |

```mermaid
flowchart TD
    N0["Keep display order as an editable agenda field, separate from the prerequisite graph and application order"] --> N1
    N1["Store a disposition referencing its exact motion, actor, reason and predecessor when corrected"] --> N2
    N2["Record a deferred item as deferred with its reason"]
    N2 --> R["Return result with pinned input IDs"]
```

## Operation

1. Keep display order as an editable agenda field, separate from the prerequisite graph and application order.

2. Store a disposition referencing its exact motion, actor, reason and predecessor when corrected. Certified votes remain unchanged.

3. Record a deferred item as deferred with its reason. Require a new explicit successor patch against the proper base before applying an editorial resolution.

## Failure and consistency

A deferred motion can be listed in a package. An unresolved conflict affecting required selected patches still blocks it.

The browser displays source record IDs and exact blockers. Recheck mutable preconditions in the writer transaction. Store ordered audit evidence with the change and command receipt. Retry after commit resolves the original receipt. Cancel staged work before its publication boundary.

[Acceptance plan](../acceptance-plan.md) · [API contracts](../api.md)
