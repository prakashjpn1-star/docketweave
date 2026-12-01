# Requirement traceability

The requirement and check IDs are those in the source chapter. All listed checks are planned.

| Requirement | Expected behaviour | Design | Acceptance checks |
| --- | --- | --- | --- |
| DW01 | Import clause trees with stable IDs and reject duplicate IDs, missing parents and invalid patch ranges before commit. | [Clause import and revision identity](design/clauses.md) | DW-A01 |
| DW02 | Capture proposals against immutable text revisions and detect overlap, deleted targets and dependency cycles with concrete explanations. | [Amendment spans and conflict analysis](design/patches.md) | DW-A01, DW-A02 |
| DW03 | Compare alternative amendment sets and preview the exact resulting text without changing the selected specification. | [Amendment spans and conflict analysis](design/patches.md) | DW-A02, DW-A06 |
| DW04 | Freeze roster, quorum and approval fractions when opening a ballot. Later roster edits must not change eligibility retrospectively. | [Frozen roster and vote lifecycle](design/ballots.md) | DW-A03 |
| DW05 | Accept one current vote per eligible member, permit revision-controlled replacement and reject votes after the close transaction. | [Frozen roster and vote lifecycle](design/ballots.md) | DW-A03, DW-A04 |
| DW06 | Calculate results exactly and show the vote counts and denominator behind each outcome. Separate quorum failure from insufficient approval. | [Exact thresholds and ballot certification](design/certification.md) | DW-A03 |
| DW07 | Apply accepted amendments only when their prerequisites and target text match. Keep publication blocked while any required conflict remains. | [Amendment spans and conflict analysis](design/patches.md), [Text reconstruction and package publication](design/publication.md) | DW-A02, DW-A06 |
| DW08 | Record agenda decisions, deferred motions and editorial resolutions without rewriting the ballot evidence. | [Agenda and reviewed dispositions](design/agenda.md), [Exact thresholds and ballot certification](design/certification.md) | DW-A05, DW-A06 |
| DW09 | Support concurrent editing and retry-safe voting through the common command protocol. Preserve complete decisions after process interruption. | [Frozen roster and vote lifecycle](design/ballots.md), [Text reconstruction and package publication](design/publication.md) | DW-A04, DW-A07 |
| DW10 | Publish a specification package containing text, base digests, applied patch order, ballot receipts and unresolved deferred work. | [Text reconstruction and package publication](design/publication.md) | DW-A06, DW-A08 |

The [engineering contracts](engineering-contracts.md) cover offline operation, collaboration, acceptance evidence and recovery across every component.
