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

Changes to a module release must add the new version and nonempty notes to the top of
that module's `CHANGELOG.md`. Do not alter a previously published release entry.

Run the checks required by the module and the current AVM authoring tooling before
opening a pull request.
