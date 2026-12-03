# Azure Verified Modules

This repository is the development source for Terraform Azure Verified Modules (AVM).

## Repository layout

Terraform modules live under `tf/`:

| Module type | Path |
|---|---|
| Resource | `tf/res/<resource-family>/<module>` |
| Pattern | `tf/ptn/<module>` |
| Utility | `tf/utl/<module>` |

Each module's publishing identity is recorded in the module root's `metadata.json`.
The module path is the directory containing that file, and the Registry provider is
explicit in its `registryAddress`.

## Migration and release authority

Module migration is performed in reviewed, agent-led batches. Once a module's valid
`metadata.json` is present on `main`, Tools treats that module as cut over; there is no
separate migration-mode setting or repository-sync pre-step.

Release intent comes from the release label on each merged module pull request. Releases
are selected and tagged only by a manual workflow running from `main`.

Publishing-repository policy projection and repository-sync behavior are owned by
`Azure/azure-verified-modules-tools`. The policy files at this repository root apply to
`Azure/avm` itself and are not a publishing overlay source.

See [CONTRIBUTING.md](CONTRIBUTING.md) for contribution guidance.
