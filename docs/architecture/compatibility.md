# Compatibility Policy

## Overview

This policy defines the compatibility requirements for [`hetfs/archdotfiles`](https://github.com/hetfs/archdotfiles).

The repository targets Arch Linux and manages user-level application configuration through chezmoi.

Compatibility must be documented and validated before a configuration is considered production-ready.

## Supported Platform

Arch Linux is the initial supported platform.

Other Linux distributions, Windows, and macOS are outside this repository's current support scope.

Platform compatibility must not be assumed without implementation and validation.

## Configuration Ownership

Compatibility responsibilities follow the HETFS single-owner architecture.

| Configuration | Canonical Repository |
| --- | --- |
| Bash, Zsh, Fish, and Yazi on Linux | [`hetfs/shell-config`](https://github.com/hetfs/shell-config) |
| Yazi on Windows | [`hetfs/win-config`](https://github.com/hetfs/win-config) |
| Neovim | [`hetfs/nvim-config`](https://github.com/hetfs/nvim-config) |
| WezTerm | [`hetfs/wezterm-config`](https://github.com/hetfs/wezterm-config) |
| Other Arch-specific application dotfiles | [`hetfs/archdotfiles`](https://github.com/hetfs/archdotfiles) |

This repository must not define competing compatibility requirements for configurations owned by other HETFS repositories.

Each canonical repository is responsible for documenting and validating its own application compatibility.

## Version Requirements

Every application configuration maintained by this repository must document relevant version requirements.

Compatibility requirements should identify:

- Minimum supported application version, where applicable.
- Configuration file format and schema requirements.
- Required executables and external dependencies.
- Features that depend on specific application versions.
- Known incompatibilities and limitations.

Avoid relying on undocumented behavior or unstable interfaces when a supported alternative exists.

## Dependency Compatibility

External dependencies must have documented compatibility expectations.

Each dependency should identify:

- Name and upstream project.
- Source or official project URL.
- Required version or revision.
- Purpose within the configuration.
- Update mechanism.
- License information.

Dependencies must not be assumed to exist simply because they are available on a developer's workstation.

## chezmoi Compatibility

The repository uses chezmoi as its configuration management tool.

Changes involving source naming, templates, attributes, scripts, or target mappings must be validated against the supported chezmoi behavior.

The repository must document any minimum chezmoi version required by its implemented features.

## Validation Requirements

Before a configuration is considered compatible, validate:

- Application configuration syntax.
- Required configuration schema or format.
- Required executables and dependencies.
- Target paths and filesystem assumptions.
- Compatibility with documented application versions.
- Behavior in an isolated test environment where practical.

Validation results should identify the tested application versions and any known limitations.

## Compatibility Changes

Changes that introduce new dependencies, configuration formats, or application requirements must update the relevant documentation.

Breaking compatibility changes must be documented before deployment.

Configurations must not be silently presented as compatible with untested platforms or application versions.

## Policy Enforcement

This policy defines the required compatibility standard.

Automated validation, version checks, and clean-environment deployment tests must be implemented before compatibility can be described as automatically enforced.
