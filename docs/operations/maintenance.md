# Maintenance

## Overview

This document defines the maintenance requirements for [`hetfs/archdotfiles`](https://github.com/hetfs/archdotfiles).

Maintenance keeps application configurations reliable, compatible, secure, and consistent with the HETFS repository ownership architecture.

All maintenance activities must follow the Compatibility Policy, Dependency and Plugin Policy, and Safety Policy.

## Maintenance Responsibilities

Maintenance covers:

- Application configuration updates.
- Dependency and plugin reviews.
- Compatibility verification.
- Security and licensing reviews.
- Documentation updates.
- Removal of obsolete configurations.
- Validation of deployment behavior.

Changes must remain within this repository's declared ownership scope.

## Configuration Reviews

Review maintained configurations periodically and whenever significant upstream changes occur.

A configuration review should examine:

- Whether the application is still actively used.
- Whether its configuration format has changed.
- Whether documented options remain supported.
- Whether dependencies are still required.
- Whether target paths and file attributes remain correct.
- Whether the configuration duplicates functionality owned elsewhere.
- Whether security or licensing concerns have emerged.

Unused or obsolete configuration should be removed through a reviewed change.

## Application Updates

Application updates may introduce configuration changes or remove previously supported options.

Before adapting a configuration:

1. Identify the current and target application versions.
2. Review upstream release notes and migration guidance.
3. Identify affected configuration options.
4. Update the configuration where necessary.
5. Validate syntax and application behavior.
6. Update compatibility documentation.

Do not assume that an application update preserves compatibility with existing configuration files.

## Dependency Maintenance

Dependencies must be reviewed before updating, replacing, or removing them.

Review should cover:

- Upstream maintenance status.
- Available releases and security fixes.
- Compatibility with supported application versions.
- Installation and update mechanisms.
- Licensing and attribution requirements.
- Whether the dependency remains necessary.

Dependencies and plugins owned by other HETFS repositories must be maintained by their canonical owners.

| Configuration | Canonical Repository |
| --- | --- |
| Linux shell tools, integrations, and Yazi | [`hetfs/shell-config`](https://github.com/hetfs/shell-config) |
| Windows PowerShell and Yazi | [`hetfs/pwsh-config`](https://github.com/hetfs/pwsh-config) |
| Neovim and its plugins | [`hetfs/nvim-config`](https://github.com/hetfs/nvim-config) |
| WezTerm and its extensions | [`hetfs/wezterm-config`](https://github.com/hetfs/wezterm-config) |

## Security Maintenance

Review maintained configurations and dependencies for security risks.

Security maintenance should include:

- Reviewing upstream security advisories.
- Removing exposed credentials or sensitive information.
- Reviewing scripts for unexpected behavior.
- Checking third-party sources and licensing.
- Removing untrusted or unnecessary dependencies.
- Correcting unsafe configuration defaults.

Security-related changes must follow the Safety Policy.

## Documentation Maintenance

Documentation must remain consistent with the implemented configuration.

Update relevant documentation whenever a change affects:

- Supported platforms.
- Application versions.
- Configuration ownership.
- Target paths.
- Dependencies.
- Installation or deployment procedures.
- Validation requirements.
- Known limitations.

Do not document planned behavior as implemented functionality.

## Removing Obsolete Configurations

Before removing a configuration:

1. Confirm that it is no longer required.
2. Identify references and dependencies.
3. Check whether another repository owns the functionality.
4. Inspect the affected chezmoi target paths.
5. Review the proposed removal.
6. Document migration requirements where applicable.
7. Validate the resulting configuration.

Removal must not delete or overwrite user-owned files or configurations managed by another HETFS repository.

## Maintenance Changes

Maintenance changes should be focused and reviewable.

Each change should:

- Explain its purpose.
- Identify affected applications and files.
- Document compatibility implications.
- Include relevant validation results.
- Update affected documentation.
- Avoid unrelated modifications.

Breaking changes must be documented before deployment.

## Maintenance Records

Significant maintenance changes should be recorded through Git history and relevant project documentation.

Records should identify:

- The affected configuration.
- The reason for the change.
- Relevant application or dependency versions.
- Compatibility implications.
- Validation performed.
- Known limitations.

## Maintenance Standards

A maintained configuration must have a clear owner, documented requirements, and a verifiable validation process.

Maintenance must preserve the repository's scope, avoid duplicated ownership, and keep deployment behavior predictable.
