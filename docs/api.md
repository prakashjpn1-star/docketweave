# Loopback API and command contracts

Use JSON at /v1 with a local session actor and a correlation ID. Browser and headless operations share validations. The [contract catalogue](../schemas/README.md) describes transport shapes and domain-specific fixtures.

| Route | Response | Owner |
| --- | --- | --- |
| POST /imports/preview | Validated immutable revision, diagnostics or unchanged selection | Clause import and revision identity |
| POST /imports/commit | Validated immutable revision, diagnostics or unchanged selection | Clause import and revision identity |
| POST /amendments | Validated proposal, conflict reasons or deterministic preview | Amendment spans and conflict analysis |
| POST /comparisons | Validated proposal, conflict reasons or deterministic preview | Amendment spans and conflict analysis |
| POST /agenda/{id}/decisions | Audited decision or immutable successor decision | Agenda and reviewed dispositions |
| POST /ballots/{id}/open | OPEN ballot or one ordered accepted vote revision | Frozen roster and vote lifecycle |
| POST /ballots/{id}/votes | OPEN ballot or one ordered accepted vote revision | Frozen roster and vote lifecycle |
| POST /ballots/{id}/close | OPEN ballot or one ordered accepted vote revision | Frozen roster and vote lifecycle |
| POST /ballots/{id}/certify | Exact denominators, threshold comparison and immutable motion decision | Exact thresholds and ballot certification |
| POST /publications | Selected immutable specification package with audit provenance | Text reconstruction and package publication |
| GET /publications/{id} | Selected immutable specification package with audit provenance | Text reconstruction and package publication |

Additional read operations expose GET /commands/{command_id}, GET /jobs/{id}, GET /health and GET /ready. POST /jobs/{id}/cancel requests cancellation before publication. Read pagination pins a revision and defaults to 50 records, with a proposed maximum of 200 records per page.

## Mutations

Use the [command envelope](../schemas/command.schema.json) with the route-specific payload. Actor identity matches the local session. Body target IDs must agree with path IDs. expected_revision uses zero only for creation. Multi-record edits carry every revision they check. Command hashing excludes transport headers and includes operation, actor, target, expected revisions and payload.

1. Parse the bounded request and canonicalise typed fields.
2. Begin the writer transaction and look up the command ID within its authorised scope.
3. Return the original stored result when the canonical payload matches. Return COMMAND_CONFLICT for changed content.
4. Recheck roles, expected revisions and domain rules. Store domain changes, audit event and receipt together. A rejected command never creates a domain mutation.
5. Return the resulting revision and commit sequence. A lost response is resolved with the same command ID.

Errors include code, explanation, exact blockers and current revision where relevant. Use 400 for malformed JSON, 403 for a forbidden role, 404 for an unknown record, 409 for stale revisions or conflict, 413 for oversized input, 422 for invalid semantics and 503 for a bounded busy/admission failure. Display invalid, unknown and missing states separately.

Review/export jobs use QUEUED, RUNNING, CANCEL_REQUESTED, CANCELLED, FAILED or COMPLETE. A complete run has a pinned input digest and a complete output. LIMIT is an explicit incomplete outcome and never a successful publication.
