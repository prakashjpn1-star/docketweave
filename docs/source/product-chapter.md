# DocketWeave source chapter

## Purpose and intended users

DocketWeave is a working space for a fictional standards committee that needs to discuss, amend and approve a shared specification. It is for editors, meeting chairs, contributors and ballot administrators. People can propose changes to exact passages, compare competing amendments, organise a meeting agenda and publish the text that was actually approved. The interesting part is preserving the connection between the discussion, the voting decision and the final wording when several changes affect the same passage.

## Complete workflow and core records

An editor imports an original specification containing stable clause IDs. Contributors propose replacements, insertions or deletions against a specific revision. The chair organises amendment dependencies and puts a validated motion to a ballot. After the ballot closes, the editor applies the accepted changes in the approved order, resolves conflicts and publishes a new specification with a decision history.

Core records are clause revision, amendment, target span, dependency edge, agenda item, roster snapshot, ballot rule, cast vote, disposition and publication package. Text and ballots have independent revisions. A person may have several local roles, but voting eligibility comes from the frozen roster. Published ballots and decisions are immutable. Fixing an error creates a successor decision with an explicit relationship to the original.

## Exact domain contracts

An amendment targets a clause ID, exact base text digest and half-open character range. Its patch is valid only against that base. Overlapping replacements or deletion of another amendment's target are conflicts; an automatic rebase must not choose a winner. Non-overlapping patches on one base apply in descending range order. A dependency means the prerequisite amendment must be accepted and applied first. Reject cycles before opening a ballot.

The fictional baseline voting rule uses one eligible vote per roster member and requires a nonempty roster. Quorum is cast votes including abstentions divided by eligible members, compared with a frozen rational threshold. Approval is YES divided by YES plus NO, compared with another frozen threshold. If YES plus NO is zero, the motion fails. Threshold equality counts as meeting the threshold. Fractional comparisons use integer cross-multiplication, not rounded percentages. No real parliamentary procedure is implied.

A ballot moves DRAFT, OPEN, CLOSED, CERTIFIED. A member may replace their vote while OPEN using an expected vote revision. Closing freezes the last accepted vote for each member. Server commit order resolves a close-versus-vote race. A certified motion may still be blocked from publication by an unresolved textual conflict. Acceptance of a motion and successful application of its patch are separate facts.

## Mandatory functional requirements

- DW01 Import clause trees with stable IDs and reject duplicate IDs, missing parents and invalid patch ranges before commit. (A01)

- DW02 Capture proposals against immutable text revisions and detect overlap, deleted targets and dependency cycles with concrete explanations. (A01, A02)

- DW03 Compare alternative amendment sets and preview the exact resulting text without changing the selected specification. (A02, A06)

- DW04 Freeze roster, quorum and approval fractions when opening a ballot. Later roster edits must not change eligibility retrospectively. (A03)

- DW05 Accept one current vote per eligible member, permit revision-controlled replacement and reject votes after the close transaction. (A03, A04)

- DW06 Calculate results exactly and show the vote counts and denominator behind each outcome. Separate quorum failure from insufficient approval. (A03)

- DW07 Apply accepted amendments only when their prerequisites and target text match. Keep publication blocked while any required conflict remains. (A02, A06)

- DW08 Record agenda decisions, deferred motions and editorial resolutions without rewriting the ballot evidence. (A05, A06)

- DW09 Support concurrent editing and retry-safe voting through the common command protocol. Preserve complete decisions after process interruption. (A04, A07)

- DW10 Publish a specification package containing text, base digests, applied patch order, ballot receipts and unresolved deferred work. (A06, A08)

## Browser experience

Provide the clause editor, side-by-side amendment comparison, dependency view, agenda board, member voting desk and publication review. Selecting a final passage should show the decisions that produced it. A chair must see both voting blockers and text conflicts. Ballot administrators cannot silently modify a closed vote through the editor screen.

## Acceptance cases

- DW-A01 Import malformed clause trees and patches, then test a dependency cycle. Rejected operations leave the selected revision unchanged and identify the failing IDs.

- DW-A02 Compare patch application with a separate string-splice checker on 300 generated small specifications. Include disjoint, nested, touching and overlapping ranges.

- DW-A03 For a five-member roster with quorum 3/5 and approval 2/3, verify YES=2, NO=1, ABSTAIN=0 passes. YES=1, NO=1, ABSTAIN=1 meets quorum but fails approval. Independently enumerate all small vote counts.

- DW-A04 Race a replacement vote with ballot close and race two edits to one amendment. The accepted result must match database commit order; retries cannot add votes.

- DW-A05 Correct an agenda disposition after certification. The old decision remains inspectable and the correction identifies its predecessor and reason.

- DW-A06 Publish a non-conflicting accepted set, then try an accepted but conflicting set. The latter remains blocked until an explicit editorial decision creates a valid successor patch.

- DW-A07 Terminate before and after vote and certification commits. Recovery must expose a complete old or new state, including the matching command receipt.

- DW-A08 Reconstruct a published text and ballot result independently from its package. Its text digest and decision counts must match the stored publication.

## Delivery milestones and growth

First build stable clauses and the independent patch checker. Then deliver proposal comparison, dependencies, roster snapshots and exact ballots. Complete agenda handling, editorial conflict resolution and publication before testing competing sessions and recovery. Target a 5,000-clause specification, 2,000 amendments and 1,000 fictional members, with result calculation below two seconds and conflict preview below five seconds. Optional growth includes related working groups and cross-specification amendment bundles with explicit publication dependencies.
