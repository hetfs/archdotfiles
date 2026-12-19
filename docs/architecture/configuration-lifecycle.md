# Configuration Lifecycle

## Overview

This document defines the lifecycle of application configurations managed by [`hetfs/archdotfiles`](https://github.com/hetfs/archdotfiles).

The lifecycle covers configuration selection, source management, review, deployment, validation, maintenance, and removal.

All configuration changes must follow the repository's ownership, compatibility, and safety policies.

## Configuration Lifecycle Stages

A configuration follows these stages:

1. Selection and ownership assessment.
2. Source preparation.
3. Configuration review.
4. Deployment planning.
5. Application.
6. Validation.
7. Maintenance or removal.

A configuration must not be considered production-ready until its requirements and validation results are documented.

## Selection and Ownership Assessment

Before adding an application configuration, determine:

- Whether the application belongs in this repository.
- Whether another HETFS repository already owns it.
- Whether the application is supported on Arch Linux.
- Whether its configuration can be managed safely through chezmoi.
- Whether its dependencies and compatibility requirements are understood.

The single-owner architecture must be respected.

| Configuration | Canonical Repository |
| --- | --- |
| Bash, Zsh, Fish, and Yazi on Linux | [`hetfs/shell-config`](https://github.com/hetfs/shell-config) |
| PowerShell and Yazi on Windows | [`hetfs/pwsh-config`](https://github.com/hetfs/pwsh-config) |
| Neovim | [`hetfs/nvim-config`](https://github.com/hetfs/nvim-config) |
| WezTerm | [`hetfs/wezterm-config`](https://github.com/hetfs/wezterm-config) |
| Other Arch-specific application dotfiles | [`hetfs/archdotfiles`](https://github.com/hetfs/archdotfiles) |

Configurations already owned by another repository must not be duplicated here.

## Source Preparation

New configuration files must follow chezmoi source naming and target mapping conventions.

Before adding a file:

- Identify its intended target path.
- Confirm that the target belongs to this repository.
- Determine whether templates or attributes are required.
- Identify required application versions and dependencies.
- Check for conflicts with existing user-owned files.
- Document any application-specific requirements.

Machine-specific state and sensitive information must not be committed.

## Configuration Review

Every proposed configuration change must be reviewed before deployment.

Review should cover:

- Configuration syntax and structure.
- Target path correctness.
- Application compatibility.
- Dependency requirements.
- File permissions and executable attributes.
- Security and privacy implications.
- Potential conflicts with existing configuration.

Changes must follow the Compatibility Policy, Dependency and Plugin Policy, and Safety Policy.

## Deployment Planning

Deployment must be explicit and reviewable.

Before applying changes:

1. Confirm that the intended source files are present.
2. Inspect the proposed target changes with `chezmoi diff`.
3. Review additions, modifications, and deletions.
4. Confirm that no externally owned or user-owned files will be overwritten.
5. Resolve unexpected differences before deployment.

The repository must not silently perform system provisioning or package management.

## Application

Apply reviewed changes using chezmoi.

Deployment must remain within the repository's declared ownership scope.

Application-specific runtime behavior must be handled by the target application rather than by unrelated deployment scripts.

Unexpected errors or changes must stop the deployment process until the cause is understood.

## Validation

After applying a configuration, verify:

- The expected files exist at their intended target paths.
- File contents match the reviewed source.
- File permissions and attributes are correct.
- The target application accepts the configuration.
- Required dependencies are available.
- Application behavior matches documented expectations.

Validation must be performed in an appropriate environment.

A successful `chezmoi apply` operation alone does not prove that an application configuration works correctly.

## Maintenance

Existing configurations must be reviewed when:

- The target application changes its configuration format.
- A dependency introduces a breaking change.
- A security issue affects a dependency.
- The supported platform changes.
- A configuration becomes unused or redundant.
- Ownership boundaries change.

Maintenance changes must update relevant documentation and validation requirements.

## Removal

Removing a configuration requires an explicit review.

Before removal:

- Identify all managed source files.
- Determine their target paths.
- Inspect the effects of the proposed removal.
- Confirm that user-owned files will not be unintentionally deleted.
- Review application dependencies and references.
- Document any required migration steps.

Configuration removal must not affect files owned by another HETFS repository.

## Production Readiness

A configuration is production-ready only when:

- Its ownership is established.
- Its target paths are documented.
- Its compatibility requirements are known.
- Its dependencies are documented.
- Its safety implications have been reviewed.
- Its deployment behavior has been validated.
- Its application behavior has been tested.
- Relevant documentation is current.

Production readiness must reflect actual validation results, not assumptions.

## Policy Enforcement

This document defines the expected configuration lifecycle.

Automated checks and deployment tests must be implemented before lifecycle compliance can be described as automatically enforced.
