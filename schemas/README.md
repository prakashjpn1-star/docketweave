# JSON Schema catalogue

The version-1 files define structural requirements using JSON Schema 2020-12. Semantic cross-record checks stay in the application operation. All timestamps and large counters have canonical decimal strings. UTC instants must fit signed Int64 and supplied identifiers follow the ASCII scheme. Full publication identity is stored with the manifest and project-specific report detail.

- [command](command.schema.json) — One write intent. Path target and local session actor must match the body. The endpoint selects the payload contract.
- [receipt](receipt.schema.json) — Accepted immutable command result, audit join and monotone commit sequence.
- [error](error.schema.json) — Error envelope. Common codes include INVALID_INPUT, VERSION_CONFLICT, COMMAND_CONFLICT, BODY_LIMIT, LIMIT, PUBLICATION_BLOCKED.
- [manifest](manifest.schema.json) — Output manifest and reproducibility evidence. Runtime must reject symlinks, dot segments, duplicate paths and digest mismatches.
- [clause-tree](clause-tree.schema.json) — Exact original Unicode clause text and stable IDs. Validate forest connectivity, duplicate IDs and byte digests on import.
- [amendment](amendment.schema.json) — Patch anchored to exact base code-point coordinates. Half-open bounds, operation shape and DAG need cross-record checks.
- [ballot-input](ballot-input.schema.json) — Nonempty frozen roster and exact rational thresholds. Require 0 ≤ numerator ≤ denominator and a positive denominator.
- [vote](vote.schema.json) — Vote mutation payload. Voter identity comes from the actor bound to the local session.
- [ballot-oracle](ballot-oracle.schema.json) — Expected exact counts and threshold results. An executable vote run must provide actual frozen receipts separately.
- [publication-detail](publication-detail.schema.json) — Ordered applied patches, certified ballots, deferred work and exact source/output identities.
