# Acceptance evidence

This is the design baseline. Each check is scheduled for the application implementation stage. Store the actual command, input/build digests, seed, expected result, observed result and evidence path when a check is run. Use the [evidence schema](../schemas/shared/acceptance-evidence.schema.json).

| Check | Required result | Status | Observed evidence |
| --- | --- | --- | --- |
| DW-A01 | Import malformed clause trees and patches, then test a dependency cycle. Rejected operations leave the selected revision unchanged and identify the failing IDs. | NOT RUN | Pending implementation |
| DW-A02 | Compare patch application with a separate string-splice checker on 300 generated small specifications. Include disjoint, nested, touching and overlapping ranges. | NOT RUN | Pending implementation |
| DW-A03 | For a five-member roster with quorum 3/5 and approval 2/3, verify YES=2, NO=1, ABSTAIN=0 passes. YES=1, NO=1, ABSTAIN=1 meets quorum but fails approval. Independently enumerate all small vote counts. | NOT RUN | Pending implementation |
| DW-A04 | Race a replacement vote with ballot close and race two edits to one amendment. The accepted result must match database commit order; retries cannot add votes. | NOT RUN | Pending implementation |
| DW-A05 | Correct an agenda disposition after certification. The old decision remains inspectable and the correction identifies its predecessor and reason. | NOT RUN | Pending implementation |
| DW-A06 | Publish a non-conflicting accepted set, then try an accepted but conflicting set. The latter remains blocked until an explicit editorial decision creates a valid successor patch. | NOT RUN | Pending implementation |
| DW-A07 | Terminate before and after vote and certification commits. Recovery must expose a complete old or new state, including the matching command receipt. | NOT RUN | Pending implementation |
| DW-A08 | Reconstruct a published text and ballot result independently from its package. Its text digest and decision counts must match the stored publication. | NOT RUN | Pending implementation |

For performance, record the actual desktop, interpreter, fixture size and shape, configured limits, five runs, the median, slowest result and peak RSS. Preserve failures and interrupted runs with their status. Commands and evidence remain pending until the runtime and independent checker exist.
