# Azure Verified Modules

This repository is the development source for Terraform Azure Verified Modules (AVM).

## Repository layout

Terraform modules live under `tf/`:

| Module type | Path |
|---|---|
| Resource | `tf/res/<resource-family>/<module>` |
| Pattern | `tf/ptn/<module>` |
| Utility | `tf/utl/<module>` |

Each module's publishing identity is recorded in the reviewed
[`tf/module-map.json`](tf/module-map.json).

See [CONTRIBUTING.md](CONTRIBUTING.md) for contribution guidance.
