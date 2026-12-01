# Acceptance and independent verification

Build a separate string-splice reference by partitioning base text into untouched and replaced spans, then emit replacements in text order. Compare 300 generated small specifications including boundary ties, nested and touching spans and dependency cycles. Enumerate all small Y/N/abstention/unsubmitted count tuples independently using exact fractions. Force competing vote/edit commits with barriers. The test runner records which write wins instead of using a timed sleep.

## DW-A01

Import malformed clause trees and patches, then test a dependency cycle. Rejected operations leave the selected revision unchanged and identify the failing IDs.

Record the exact implemented check command, fixture digest, expected result, environment, observed result and saved evidence.

## DW-A02

Compare patch application with a separate string-splice checker on 300 generated small specifications. Include disjoint, nested, touching and overlapping ranges.

Record the exact implemented check command, fixture digest, expected result, environment, observed result and saved evidence.

## DW-A03

For a five-member roster with quorum 3/5 and approval 2/3, verify YES=2, NO=1, ABSTAIN=0 passes. YES=1, NO=1, ABSTAIN=1 meets quorum but fails approval. Independently enumerate all small vote counts.

Record the exact implemented check command, fixture digest, expected result, environment, observed result and saved evidence.

## DW-A04

Race a replacement vote with ballot close and race two edits to one amendment. The accepted result must match database commit order; retries cannot add votes.

Record the exact implemented check command, fixture digest, expected result, environment, observed result and saved evidence.

## DW-A05

Correct an agenda disposition after certification. The old decision remains inspectable and the correction identifies its predecessor and reason.

Record the exact implemented check command, fixture digest, expected result, environment, observed result and saved evidence.

## DW-A06

Publish a non-conflicting accepted set, then try an accepted but conflicting set. The latter remains blocked until an explicit editorial decision creates a valid successor patch.

Record the exact implemented check command, fixture digest, expected result, environment, observed result and saved evidence.

## DW-A07

Terminate before and after vote and certification commits. Recovery must expose a complete old or new state, including the matching command receipt.

Record the exact implemented check command, fixture digest, expected result, environment, observed result and saved evidence.

## DW-A08

Reconstruct a published text and ballot result independently from its package. Its text digest and decision counts must match the stored publication.

Record the exact implemented check command, fixture digest, expected result, environment, observed result and saved evidence.

Every check above remains NOT RUN for this documentation delivery. Fixtures provide hand-derived expected values. Keep generated seeds, failing inputs and actual run evidence when the implementation exists.
