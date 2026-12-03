## Description

<!--
> Thank you for your contribution.
> Include a summary of the change, its context, and any dependencies.
> Link the related issues.

Fixes #123
Closes #456
-->

## Type of Change

<!--
Module pull requests must have exactly one of the `major`, `minor`, or `patch`
labels. Do not apply `no-release`. Non-module pull requests must have no release
label.
-->

1. [ ] Non-module change (for example, CI/CD or documentation)
1. [ ] Azure Verified Module update
   1. [ ] Backwards compatible bug fix
      1. [ ] Someone opened a bug report issue, and I included `Closes #<issue>` in the pull request description.
      1. [ ] I found the bug, and no one has opened an issue for it.
   1. [ ] Backwards compatible feature update
   1. [ ] Breaking change
   1. [ ] Documentation update

# Checklist

1. [ ] I confirmed there are no other open pull requests for the same change.
1. [ ] The applicable pipelines and checks pass without errors or warnings.
1. [ ] I ran all [pre-commit](https://azure.github.io/Azure-Verified-Modules/contributing/terraform/terraform-contribution-flow/#5-run-pre-commit-checks) checks.
1. [ ] A module change has exactly one `major`, `minor`, or `patch` label.
1. [ ] A non-module change has no `major`, `minor`, `patch`, or `no-release` label.
1. [ ] Any optional release notes are in the final `# Additional Release Notes` section below.

<!-- Keep the section below as the final section of the pull request body. -->

# Additional Release Notes

<!-- Optional. This text is added to release notes for a module release. Remove this comment and leave the section empty when there are no additional notes. -->
