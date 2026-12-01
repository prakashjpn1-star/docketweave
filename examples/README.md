# Fictional examples

These fixtures use original Indian settings and hand-derived expectations. They are static inputs and expected results. Actual acceptance runs and timing evidence belong to implementation. Use the stated scenario preconditions when arranging records.

- [pune-clause-tree](pune-clause-tree.json) · [Schema](../schemas/clause-tree.schema.json). Original specification wording with a computed SHA-256 digest.
- [green-label-amendment](green-label-amendment.json) · [Schema](../schemas/amendment.schema.json). Code points [10,14) select “blue”. The independent expected result is “Packs use green labels.”
- [pune-roster](pune-roster.json) · [Schema](../schemas/ballot-input.schema.json). Five invented eligible members. Both thresholds are met exactly by 2 YES and 1 NO.
- [exact-threshold-oracle](exact-threshold-oracle.json) · [Schema](../schemas/ballot-oracle.schema.json). Exact 3/5 turnout and 2/3 approval both pass by equality.
- [abstention-oracle](abstention-oracle.json) · [Schema](../schemas/ballot-oracle.schema.json). Three cast votes meet quorum. The one YES out of two decisive votes fails 2/3.
- [vote-retry](vote-retry.json) · [Schema](../schemas/command.schema.json). Presumes open ballot revision 2 and no previous vote from Kiran. An identical retry reuses the receipt.

See the [walkthrough](../docs/browser.md) for the normal and recovery journeys.
