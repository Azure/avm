# Contributing

This project welcomes contributions and suggestions. Most contributions require you to
agree to a Contributor License Agreement (CLA) declaring that you have the right to,
and actually do, grant us the rights to use your contribution. For details, visit
https://cla.microsoft.com.

When you submit a pull request, a CLA-bot will automatically determine whether you need
to provide a CLA and decorate the PR appropriately. Simply follow the instructions
provided by the bot. You will only need to do this once across all repositories using
our CLA.

This project has adopted the [Microsoft Open Source Code of Conduct](https://opensource.microsoft.com/codeofconduct/).
For more information see the [Code of Conduct FAQ](https://opensource.microsoft.com/codeofconduct/faq/)
or contact [opencode@microsoft.com](mailto:opencode@microsoft.com) with any additional questions or comments.

## Terraform module changes

Terraform source, examples, tests, and module documentation belong under one of these
module roots:

| Module type | Path |
|---|---|
| Resource | `tf/res/<resource-family>/<module>` |
| Pattern | `tf/ptn/<module>` |
| Utility | `tf/utl/<module>` |

Keep a module's publishing identity in its root `metadata.json`; the module path is the
directory containing that file. Set the Registry provider explicitly in
`registryAddress`. Publishing repositories are endpoints for released content and are
not the primary location for development.

Run the checks required by the module and the current AVM authoring tooling before
opening a pull request.

## Pull request release labels

Releases are created only by a manually triggered workflow running from `main`. Merge
alone does not release a module.

1. A pull request that changes one or more Terraform modules must have exactly one
   `major`, `minor`, or `patch` label.
1. Do not use a `no-release` label for a module pull request.
1. A pull request that changes no module must have no `major`, `minor`, `patch`, or
   `no-release` label.
1. A module does not need a `version.json`, `CHANGELOG.md`, or source-controlled
   `.release-notes` file to request a release.

Put any optional additional release notes in the final `# Additional Release Notes`
section of the pull request body. That section is copied into the release; do not add
separate release-note files to the repository.

## Pull request checks and test credentials

Monorepo PR checks select every changed module and preserve the standalone Terraform
module validation, lint, unit, integration, and optional end-to-end test behavior.
Initialization failures must fail the stable aggregate check named
`Terraform monorepo PR check`.

Azure test jobs use a protected environment scoped to the individual module and
OpenID Connect federation. The reusable workflow receives the environment name from
trusted Tools configuration; this repository does not contain credentials or a
repository-wide environment fallback. Environment bindings and the aggregate required
check are applied later, after the reusable workflows are available and reviewed.
