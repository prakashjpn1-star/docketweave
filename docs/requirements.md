# Product and software requirements

Several amendments can point to the same words. The chair needs the voting result, while the editor needs an exact explanation of which patches can be applied together. The fictional Deccan Exhibition Working Group in Pune is updating an original specification for modular display stands.

| Role | Work |
| --- | --- |
| Contributor | Makes a proposal against a named clause revision and reviews competing wording. |
| Editor | Imports clauses, compares amendment sets and records explicit editorial resolutions. |
| Chair | Orders motions, resolves procedural blockers and certifies the vote. |
| Ballot administrator and eligible member | The administrator prepares a roster snapshot. Each eligible member controls their own current vote. |

## Working journey

1. Import clause tree.
2. Draft exact patches.
3. Compare and order proposals.
4. Freeze roster and open ballot.
5. Close and certify.
6. Resolve editorial conflicts.
7. Publish and reconstruct.

## Domain rules

An amendment targets a clause ID, exact base text digest and half-open character range. Its patch is valid only against that base. Overlapping replacements or deletion of another amendment's target are conflicts; an automatic rebase must not choose a winner. Non-overlapping patches on one base apply in descending range order. A dependency means the prerequisite amendment must be accepted and applied first. Reject cycles before opening a ballot.

The fictional baseline voting rule uses one eligible vote per roster member and requires a nonempty roster. Quorum is cast votes including abstentions divided by eligible members, compared with a frozen rational threshold. Approval is YES divided by YES plus NO, compared with another frozen threshold. If YES plus NO is zero, the motion fails. Threshold equality counts as meeting the threshold. Fractional comparisons use integer cross-multiplication, not rounded percentages. No real parliamentary procedure is implied.

A ballot moves DRAFT, OPEN, CLOSED, CERTIFIED. A member may replace their vote while OPEN using an expected vote revision. Closing freezes the last accepted vote for each member. Server commit order resolves a close-versus-vote race. A certified motion may still be blocked from publication by an unresolved textual conflict. Acceptance of a motion and successful application of its patch are separate facts.

## Functional requirements

| ID | Required behaviour | Acceptance |
| --- | --- | --- |
| DW01 | Import clause trees with stable IDs and reject duplicate IDs, missing parents and invalid patch ranges before commit. | DW-A01 |
| DW02 | Capture proposals against immutable text revisions and detect overlap, deleted targets and dependency cycles with concrete explanations. | DW-A01, DW-A02 |
| DW03 | Compare alternative amendment sets and preview the exact resulting text without changing the selected specification. | DW-A02, DW-A06 |
| DW04 | Freeze roster, quorum and approval fractions when opening a ballot. Later roster edits must not change eligibility retrospectively. | DW-A03 |
| DW05 | Accept one current vote per eligible member, permit revision-controlled replacement and reject votes after the close transaction. | DW-A03, DW-A04 |
| DW06 | Calculate results exactly and show the vote counts and denominator behind each outcome. Separate quorum failure from insufficient approval. | DW-A03 |
| DW07 | Apply accepted amendments only when their prerequisites and target text match. Keep publication blocked while any required conflict remains. | DW-A02, DW-A06 |
| DW08 | Record agenda decisions, deferred motions and editorial resolutions without rewriting the ballot evidence. | DW-A05, DW-A06 |
| DW09 | Support concurrent editing and retry-safe voting through the common command protocol. Preserve complete decisions after process interruption. | DW-A04, DW-A07 |
| DW10 | Publish a specification package containing text, base digests, applied patch order, ballot receipts and unresolved deferred work. | DW-A06, DW-A08 |

## Environment and quality

Use a single offline Linux desktop and several independent local browser sessions. The reference is installed Python standard library, SQLite and local HTML/CSS/JavaScript. Inventory the actual toolchain before implementation. Use original fictional data only. Store UTC milliseconds and exact domain quantities with declared units. Encode wide integers as canonical decimal strings. Preserve exact versions, command receipts, audit history and immutable publications.

Target 5,000 clauses, 2,000 amendments and 1,000 fictional voters. Target ballot calculation under two seconds and conflict preview under five seconds. Index clause revisions by ID, patches by base/range and current votes by ballot/member. Bound graph, range and text memory by advertised limits. Aim for at most 1 GiB process RSS and two background workers. These are proposed thresholds. Collect five runs, median, slowest and peak RSS on the recorded desktop.

## Delivery

Build stable clauses and the independent patch checker first. Next add proposals, dependency diagnostics, roster and exact ballots. Add agenda, reviewed conflict resolution and export before competing sessions and recovery. Related working groups and cross-specification amendment bundles are later extensions.

[Source extraction](source/product-chapter.md) · [Design](high-level-design.md) · [Acceptance plan](acceptance-plan.md)
