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

See [CONTRIBUTING.md](CONTRIBUTING.md) for contribution guidance.
