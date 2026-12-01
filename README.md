# DocketWeave

Several amendments can point to the same words. The chair needs the voting result, while the editor needs an exact explanation of which patches can be applied together.

The fictional Deccan Exhibition Working Group in Pune is updating an original specification for modular display stands.

```mermaid
flowchart LR
    S0["Import clause tree"] --> S1["Draft exact patches"] --> S2["Compare and order proposals"] --> S3["Freeze roster and open ballot"] --> S4["Close and certify"] --> S5["Resolve editorial conflicts"] --> S6["Publish and reconstruct"]
```

This repository contains the product and engineering design, example inputs and expected outputs. Application implementation and measured acceptance evidence are future milestones.

- [Requirements](docs/requirements.md), [high-level design](docs/high-level-design.md) and [component designs](docs/design/README.md)
- [Data model](docs/data-model.md), [SQLite schema](database/schema.sql), [API](docs/api.md), [schemas](schemas/README.md) and [examples](examples/README.md)
- [Browser walkthrough](docs/browser.md), [acceptance plan](docs/acceptance-plan.md) and [operations](docs/operations.md)

MIT [licence](LICENSE).

See [requirement traceability](docs/traceability.md), [acceptance evidence status](docs/acceptance-report.md), [offline contracts](docs/engineering-contracts.md) and the [source archive](docs/source/README.md). The [MIT licence](LICENSE) covers the repository material.
