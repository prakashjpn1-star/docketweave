# High-level design

Several amendments can point to the same words. The chair needs the voting result, while the editor needs an exact explanation of which patches can be applied together.

```mermaid
flowchart TB
    B["Local browser sessions"] --> A["Loopback API and application operations"]
    T["Headless acceptance adapter"] --> A
    A --> D["DocketWeave domain services"]
    D --> S[("SQLite state audit and receipts")]
    A --> J["Bounded preview and export jobs"]
    J --> D
    J --> F["Content-addressed attachments and selected manifests"]
    O["Independent reference checker"] --> F
```

Both adapters call the same application operation. The read side exposes an explicit snapshot revision. The write side serialises short SQLite transactions. A job reads a pinned snapshot outside the writer lock and compares its base before publishing. The reference checker shares the input representation only and computes the answer independently.

## Business flow

```mermaid
flowchart LR
    S0["Import clause tree"] --> S1["Draft exact patches"] --> S2["Compare and order proposals"] --> S3["Freeze roster and open ballot"] --> S4["Close and certify"] --> S5["Resolve editorial conflicts"] --> S6["Publish and reconstruct"]
```

## Components

| Component | Requirements | Input | Output |
| --- | --- | --- | --- |
| [Clause import and revision identity](design/clauses.md) | DW01 | Clause tree, exact UTF-8 text and controlled base revision | Validated immutable revision, diagnostics or unchanged selection |
| [Amendment spans and conflict analysis](design/patches.md) | DW02, DW03, DW07 | Exact base digest, half-open code-point range, replacement text and dependencies | Validated proposal, conflict reasons or deterministic preview |
| [Agenda and reviewed dispositions](design/agenda.md) | DW08 | Ordered meeting items, motion IDs and editorial decisions | Audited decision or immutable successor decision |
| [Frozen roster and vote lifecycle](design/ballots.md) | DW04, DW05, DW09 | Draft rules, roster revision, vote selection and expected vote revision | OPEN ballot or one ordered accepted vote revision |
| [Exact thresholds and ballot certification](design/certification.md) | DW06, DW08 | Closed ballot, frozen roster and last accepted votes | Exact denominators, threshold comparison and immutable motion decision |
| [Text reconstruction and package publication](design/publication.md) | DW07, DW09, DW10 | Frozen base, certified outcomes, valid patch order and disposition IDs | Selected immutable specification package with audit provenance |

## Commit protocol

```mermaid
sequenceDiagram
    actor U as Local desk
    participant C as Command service
    participant D as SQLite
    U->>C: command ID target revision and typed payload
    C->>D: BEGIN IMMEDIATE and lookup receipt
    alt Identical retry
        C-->>U: Original stored outcome
    else New command
        C->>D: Check role and current expected revision
        C->>D: Domain mutation audit and receipt then commit
        C-->>U: Record revision and commit sequence
    end
```

The command hash covers operation, authorised actor, target and canonical typed payload. A new intent uses a new command ID. An interrupted response can be resolved by receipt lookup. A stale edit gives VERSION_CONFLICT and a changed payload with the same ID gives COMMAND_CONFLICT.

## Review lifecycle

```mermaid
stateDiagram-v2
    [*] --> DRAFT
    DRAFT --> OPEN: pin nonempty roster and rules
    OPEN --> CLOSED: freeze latest accepted votes
    CLOSED --> CERTIFIED: record exact result
    CERTIFIED --> [*]
```

Target 5,000 clauses, 2,000 amendments and 1,000 fictional voters. Target ballot calculation under two seconds and conflict preview under five seconds. Index clause revisions by ID, patches by base/range and current votes by ballot/member. Bound graph, range and text memory by advertised limits.
