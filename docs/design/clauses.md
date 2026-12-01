# Clause import and revision identity

| Boundary | Contract |
| --- | --- |
| Input | Clause tree, exact UTF-8 text and controlled base revision |
| Output | Validated immutable revision, diagnostics or unchanged selection |
| API | POST /imports/preview and POST /imports/commit |
| Requirements | DW01 |
| Acceptance | DW-A01 |

```mermaid
flowchart TD
    N0["Stage bounded input and assign diagnostic source locations"] --> N1
    N1["Preserve exact code points including whitespace and line endings in canonical source text"] --> N2
    N2["At import commit compare the preview base revision and input digest"]
    N2 --> R["Return result with pinned input IDs"]
```

## Operation

1. Stage bounded input and assign diagnostic source locations. Reject duplicate stable IDs, missing parents, self-parenting and parent cycles.

2. Preserve exact code points including whitespace and line endings in canonical source text. Compute a digest for each clause and the entire ordered tree. Stable IDs and display positions stay separate.

3. At import commit compare the preview base revision and input digest. Insert all new immutable revisions and publish the selected working revision in a single transaction.

## Failure and consistency

Reject the whole batch on any error. A corrected import receives a new revision and never rewrites an earlier ballot reference.

The browser displays source record IDs and exact blockers. Recheck mutable preconditions in the writer transaction. Store ordered audit evidence with the change and command receipt. Retry after commit resolves the original receipt. Cancel staged work before its publication boundary.

[Acceptance plan](../acceptance-plan.md) · [API contracts](../api.md)
