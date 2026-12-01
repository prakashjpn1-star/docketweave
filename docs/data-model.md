# Records and persistence

Core records are clause revision, amendment, target span, dependency edge, agenda item, roster snapshot, ballot rule, cast vote, disposition and publication package. Text and ballots have independent revisions. A person may have several local roles, but voting eligibility comes from the frozen roster. Published ballots and decisions are immutable. Fixing an error creates a successor decision with an explicit relationship to the original.

```mermaid
erDiagram
    SPEC_REVISION ||--o{ CLAUSE : contains
    CLAUSE ||--o{ AMENDMENT : targets
    AMENDMENT ||--o{ DEPENDENCY : requires
    BALLOT ||--o{ ROSTER_MEMBER : freezes
    BALLOT ||--o{ VOTE_VERSION : receives
    AMENDMENT ||--o{ DISPOSITION : records
    PUBLICATION ||--o{ APPLIED_PATCH : contains
```

The [SQLite structure](../database/schema.sql) models stable logical identity separately from immutable version identities. The command service enforces valid transitions and semantic, graph and aggregate constraints under the writer transaction. DDL uniqueness and foreign keys provide final protection for identity integrity.

Use a monotone commit sequence and store UTC instants as signed 64-bit milliseconds. Send wide integers as exact decimal strings. Canonical JSON uses UTF-8, sorted object keys, retained semantic array order and no insignificant whitespace. Digest actual source and artifact bytes with SHA-256. Keep attachments by verified digest and pin files referenced by a report or backup.

Each selected publication records its complete input identities and rules. A correction appends its predecessor link and creates a separate new review. Export bytes and the SQLite domain commit have separate boundaries. A complete domain publication creates a pending artifact selection that can be regenerated without another domain effect.
