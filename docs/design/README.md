# Component designs

| Component | Requirements | Input | Output |
| --- | --- | --- | --- |
| [Clause import and revision identity](clauses.md) | DW01 | Clause tree, exact UTF-8 text and controlled base revision | Validated immutable revision, diagnostics or unchanged selection |
| [Amendment spans and conflict analysis](patches.md) | DW02, DW03, DW07 | Exact base digest, half-open code-point range, replacement text and dependencies | Validated proposal, conflict reasons or deterministic preview |
| [Agenda and reviewed dispositions](agenda.md) | DW08 | Ordered meeting items, motion IDs and editorial decisions | Audited decision or immutable successor decision |
| [Frozen roster and vote lifecycle](ballots.md) | DW04, DW05, DW09 | Draft rules, roster revision, vote selection and expected vote revision | OPEN ballot or one ordered accepted vote revision |
| [Exact thresholds and ballot certification](certification.md) | DW06, DW08 | Closed ballot, frozen roster and last accepted votes | Exact denominators, threshold comparison and immutable motion decision |
| [Text reconstruction and package publication](publication.md) | DW07, DW09, DW10 | Frozen base, certified outcomes, valid patch order and disposition IDs | Selected immutable specification package with audit provenance |

Each design links exact domain requirements to acceptance cases. See the [application architecture](../high-level-design.md) and [record model](../data-model.md).
