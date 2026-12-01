# Offline operation and recovery

Use installed Python and SQLite on loopback with bundled browser assets. Inventory the desktop, exact versions and available space before coding. Bind only to loopback, bind local actors to roles and apply same-origin checks for mutations. Authorise every read and write on the server. Escape imported text and route attachments through digest-based local storage.

## Storage and jobs

Enable foreign keys per SQLite connection and evaluate WAL with synchronous FULL and a bounded busy timeout on the actual filesystem. Keep one writer transaction short. Tune bounded queues and cancellation checkpoints, with at most two background workers and a 1 GiB process target.

Use a per-job staging directory and pin input revisions. The importer validates an entire batch before selecting it. Progress has counts and a phase, with a distinct incomplete limit result. At selection recheck the base. Cancelled work leaves previous selected data available.

## Publish and restart

Commit canonical package content and domain receipt. Then stage export files, verify normalised paths, byte lengths and SHA-256 and flush before atomically selecting one manifest. Process termination before selection exposes the previous complete export. Resolve interrupted command responses from the receipt. Never use a stale staging manifest as the selected output.

## Backup and restore

Create a consistent SQLite backup with its backup API and pin every referenced digest until the copy finishes. Restore to an empty directory, check database integrity and references, verify sizes and hashes and rerun the independent package check before readiness. Retain earlier immutable results; collect unreferenced staging only when no active job owns it.

## Measurement

Target 5,000 clauses, 2,000 amendments and 1,000 fictional voters. Target ballot calculation under two seconds and conflict preview under five seconds. Index clause revisions by ID, patches by base/range and current votes by ballot/member. Bound graph, range and text memory by advertised limits. Record actual machine/interpreter, input and revision digests, five runs, median, slowest run and peak RSS. The repository supplies planned checks and static expectations. Actual launch commands and evidence belong to implementation milestones.
