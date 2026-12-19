# Dependency and Plugin Policy

## Overview

This policy defines how external dependencies, application plugins, and third-party components are selected, documented, maintained, and validated in [`hetfs/archdotfiles`](https://github.com/hetfs/archdotfiles).

Dependencies must have a clear purpose, a verifiable source, and a documented compatibility expectation.

The repository must avoid unnecessary dependencies and must not duplicate dependency management owned by other HETFS repositories.

## Dependency Scope

This repository may document and manage dependencies required by the Arch-specific application configurations it owns.

Dependencies managed by other HETFS repositories remain the responsibility of their canonical owners:

| Dependency or Configuration | Canonical Repository |
| --- | --- |
| Linux shell tools, shell integrations, and Yazi dependencies | [`hetfs/shell-config`](https://github.com/hetfs/shell-config) |
| Windows Yazi dependencies | [`hetfs/pwsh-config`](https://github.com/hetfs/pwsh-config) |
| Neovim plugins and dependencies | [`hetfs/nvim-config`](https://github.com/hetfs/nvim-config) |
| WezTerm dependencies and extensions | [`hetfs/wezterm-config`](https://github.com/hetfs/wezterm-config) |
| Dependencies for other Arch-specific application configurations | [`hetfs/archdotfiles`](https://github.com/hetfs/archdotfiles) |

This repository must not install, update, or configure dependencies owned by another HETFS repository.

## Dependency Selection

Before introducing a dependency, evaluate:

- Its purpose and necessity.
- The upstream project's maintenance status.
- Its supported platforms and application versions.
- Its installation and update mechanisms.
- Its security and licensing implications.
- Available alternatives with fewer dependencies or lower maintenance costs.

Prefer actively maintained upstream projects and official distribution packages where practical.

Avoid introducing dependencies solely for convenience when the required functionality is already available through the target application or its supported interfaces.

## Dependency Documentation

Every external dependency maintained by this repository must document:

- Dependency name.
- Upstream project and official URL.
- Required version or revision.
- Purpose within the repository.
- Installation source or mechanism.
- Update mechanism.
- Relevant platform and application compatibility.
- License information.

Dependencies must not be assumed to exist because they are installed on a developer's workstation.

## Version Management

Dependency versions must be selected deliberately.

Where practical:

- Pin versions or revisions for components that affect configuration behavior.
- Document minimum supported versions.
- Record compatibility constraints.
- Review upstream changes before updating dependencies.

Avoid unreviewed references to moving branches or unversioned releases in production configurations.

A dependency update must not silently introduce breaking changes.

## Application Plugins

Application plugins must have a documented purpose and a clear ownership boundary.

Before adding a plugin, verify:

- The target application supports the plugin.
- The plugin is compatible with the documented application version.
- The upstream source is trustworthy.
- The plugin is actively maintained or has an acceptable maintenance status.
- Its installation and update process is documented.
- Its license is compatible with repository distribution.

Plugins must not be included when they are unused, duplicated, or incompatible with the target application.

## Plugin Ownership

Plugin configuration and lifecycle management must follow the canonical application owner.

This repository must not manage:

- Linux Yazi plugins owned by [`hetfs/shell-config`](https://github.com/hetfs/shell-config).
- Windows Yazi plugins owned by [`hetfs/pwsh-config`](https://github.com/hetfs/pwsh-config).
- Neovim plugins owned by [`hetfs/nvim-config`](https://github.com/hetfs/nvim-config).
- WezTerm extensions owned by [`hetfs/wezterm-config`](https://github.com/hetfs/wezterm-config).

Plugin ownership includes declarations, installation, updates, configuration, and removal.

## Third-Party Licensing

Third-party dependencies and plugins must have identifiable licensing information.

The repository must:

- Record the applicable license.
- Preserve required copyright notices and attributions.
- Include required license files when redistribution requires them.
- Review licensing changes during dependency updates.
- Avoid redistributing components with unknown or incompatible licensing terms.

A missing license declaration must not be interpreted as permission to redistribute software.

## Dependency Updates and Removal

Dependency updates must be reviewed before integration.

Review should cover:

- Release notes or upstream changes.
- Compatibility with supported application versions.
- Security advisories, where applicable.
- Configuration changes and migration requirements.
- License changes.
- Existing functionality and regression risks.

Unused, abandoned, vulnerable, or incompatible dependencies should be removed through a documented change.

Removal must not affect dependencies owned by another HETFS repository.

## Security Requirements

Dependencies must come from verifiable upstream sources or trusted distribution repositories.

The repository must not:

- Execute downloaded scripts without reviewing their source and behavior.
- Install dependencies through undocumented mechanisms.
- Embed credentials or access tokens in dependency configuration.
- Run dependency updates automatically without an explicit policy.
- Use unverified plugin sources for production configurations.

Dependency installation must not require elevated privileges unless the operation is separately documented and explicitly initiated by the user.

## Validation Requirements

Before a dependency or plugin is considered production-ready, validate:

- Its upstream source and licensing information.
- Its required version or revision.
- Its compatibility with the target application.
- Its installation and update mechanism.
- Its configuration syntax.
- Its runtime behavior in an isolated environment where practical.

Validation results should identify tested versions and known limitations.

## Policy Enforcement

This policy defines the required dependency and plugin management standard.

Automated dependency checks, license validation, version verification, and plugin compatibility tests must be implemented before dependency compliance can be described as automatically enforced.
