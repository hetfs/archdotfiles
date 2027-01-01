<div align="center">

# Arch Dotfiles

</div>

**Repository:** [hetfs/archdotfiles](https://github.com/hetfs/archdotfiles)  
**Platform:** Arch Linux  
**Configuration manager:** chezmoi

A curated collection of Arch Linux user-level configuration files managed with chezmoi. This repository focuses on application configuration that does not have a dedicated canonical HETFS configuration repository.

## Project Principles

- Maintain one canonical configuration owner for each application.
- Separate user configuration from operating-system provisioning.
- Prefer explicit, reviewable changes over implicit machine mutations.
- Keep machine-specific state, credentials, and generated data out of version control.
- Validate configuration before applying it to a workstation.
- Avoid duplicating configurations maintained by other HETFS repositories.

## Scope

This repository owns Arch-specific user dotfiles and application configurations that have no dedicated HETFS configuration repository.

It does **not** currently provide a package installer, operating-system provisioning framework, or complete workstation bootstrap.

## Configuration Ownership

The following repositories are authoritative for their respective configurations:

| Configuration | Canonical Repository |
|---|---|
| Bash, Zsh, Fish, and Yazi on Linux | [hetfs/shell-config](https://github.com/hetfs/shell-config) |
| Yazi on Windows | [hetfs/win-config](https://github.com/hetfs/win-config) |
| Neovim | [hetfs/nvim-config](https://github.com/hetfs/nvim-config) |
| WezTerm | [hetfs/wezterm-config](https://github.com/hetfs/wezterm-config) |
| Other Arch-specific application dotfiles | [hetfs/archdotfiles](https://github.com/hetfs/archdotfiles) |

Each application must have **one canonical configuration owner**. This repository must not contain or deploy competing copies of configurations maintained by other HETFS repositories.

The ownership rules are defined in the Configuration Ownership document.

## Architecture

The repository follows a **single-owner architecture**.

Its responsibilities are limited to:

- Managing Arch-specific user-level application configuration.
- Maintaining chezmoi source files and their target mappings.
- Documenting configuration ownership and deployment requirements.
- Validating configurations before deployment.

For architectural details, see the Architecture Overview.

## Deployment

This repository uses **chezmoi** to manage configuration files in the user's home directory.

Review the Deployment Guide before applying changes.

The deployment workflow follows an **explicit review-and-apply model**:

1. Obtain the repository.
2. Review proposed changes using `chezmoi diff`.
3. Apply the reviewed configuration using `chezmoi apply`.
4. Verify the resulting files and application behavior.

The repository does **not** silently:

- Install packages.
- Change the user's login shell.
- Modify system services.
- Change system security settings.
- Provision the operating system.

Package installation and system-level configuration remain separate, explicit operations.

## Compatibility

**Arch Linux** is the initial target platform.

Compatibility requirements, supported versions, dependency assumptions, and validation expectations are documented in the Compatibility Policy.

Configurations owned by other HETFS repositories follow the compatibility policies established by their respective owners.

## Safety

Configuration changes must be reviewable before deployment.

The project prioritizes:

- Protection of existing user configuration.
- Prevention of unintended file replacement.
- Explicit handling of destructive operations.
- Exclusion of credentials and machine-specific state.
- Validation before applying configuration changes.

Additional requirements are documented in the Safety Policy.

## Current Maturity

This repository is undergoing an **architecture and production-readiness review**.

A documented workflow or policy does **not** mean that automated enforcement or clean-machine deployment testing already exists.

Runtime validation, automated tests, and continuous integration coverage will be introduced in subsequent milestones.

## Contributing

Contributions should:

- Preserve the single-owner architecture.
- Include relevant validation.
- Document new external dependencies.
- Avoid committing secrets, machine-specific state, caches, or generated files.
- Define the target path and ownership of every new application configuration.
- Include documentation updates when architecture or deployment behavior changes.
- Avoid modifying configurations owned by other HETFS repositories.

Before contributing, review the following documents:

- Architecture Overview
- Configuration Ownership
- Deployment Guide
- Compatibility Policy
- Safety Policy

## Documentation

| Document | Description |
|---|---|
| Architecture Overview | Project architecture, boundaries, and design principles |
| Configuration Ownership | Canonical configuration ownership across HETFS repositories |
| Deployment Guide | Configuration review and deployment workflow |
| Compatibility Policy | Supported platforms, versions, and compatibility validation |
| Safety Policy | Configuration safety and change protection |

## License

A project license has not yet been selected. Licensing information will be added after the repository owner makes that decision.
