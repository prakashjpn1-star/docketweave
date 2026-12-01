# Browser journeys

The fictional Deccan Exhibition Working Group in Pune is updating an original specification for modular display stands.

| Screen | Information and actions |
| --- | --- |
| Clause editor | Tree, immutable baseline digest, source diagnostics and exact selection coordinates. |
| Amendment comparison | Before/after text, dependency graph, overlap and deleted-target blockers, and competing candidate sets. |
| Agenda board | Stable motion identity, deferred work and editorial disposition history. |
| Voting desk | Frozen eligibility, current vote revision, ballot state and accepted receipt. |
| Publication review | Counts and denominators, required conflicts and precise edit-to-passage provenance. |

```mermaid
flowchart LR
    S0["Read pinned state"] --> S1["Prepare deliberate edit"] --> S2["Store pending command ID"] --> S3["Send and await accepted receipt"] --> S4["Refresh state with exact outcome"]
```

State changes are explicit, with labelled controls, visible keyboard focus and accessible record tables. Keep a pending ID across refresh. Resolve uncertain responses with the original receipt, then update the snapshot. Show a revision conflict with current values and let the user deliberately submit a fresh edit rather than overwriting another desk. Every aggregate count opens its backing records.

## Complete walkthrough

Pune editors start with “Packs use blue labels.” One motion replaces “blue” with “green”. Five fictional members are eligible and the frozen quorum and approval thresholds are 3/5 and 2/3. Two YES and one NO meet both exactly. Another accepted proposal targeting “blue” can still block publication until the editor records a reviewed resolution. Recover a lost vote response via the original command ID.

## Failure and recovery

Open two local sessions against the same staged record, accept the first edit and attempt the second with the old revision. The second desk sees a conflict and the accepted revision. Drop a response after commit, look up the original receipt and confirm one domain effect. Interrupt export while staged bytes are incomplete and reopen the previous complete manifest. Record actual observed outcomes during implementation.
