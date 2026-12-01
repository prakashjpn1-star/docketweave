# Proposed SQLite schema

The [schema](schema.sql) is the persistence design for DocketWeave. Run migrations transactionally and check user_version before enabling writes. Runtime semantic validations and transaction constraints are specified in the [component designs](../docs/design/README.md). Foreign keys are enabled per connection. Use signed integer timestamps and immutable version identifiers.
