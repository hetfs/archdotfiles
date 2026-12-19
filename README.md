HETFS Arch Dotfiles

Repository: "hetfs/archdotfiles" (https://github.com/hetfs/archdotfiles)
Platform: Arch Linux
Configuration manager: "chezmoi" (https://www.chezmoi.io/)

A curated collection of Arch Linux user-level configuration files managed with chezmoi. The repository focuses on application configuration that is not maintained by another canonical HETFS configuration repository.

Project Principles

- Keep one canonical configuration owner for each application.
- Separate user configuration from operating-system provisioning.
- Prefer explicit, reviewable changes over implicit machine mutations.
- Keep machine-specific state, credentials, and generated data out of version control.
- Validate configuration before applying it to a workstation.

Scope

This repository owns Arch-specific user dotfiles and application configuration that has no dedicated HETFS repository.

It does not currently provide a package installer, system provisioning framework, or a complete workstation bootstrap.

The following repositories are authoritative for their respective configurations:

Configuration| Canonical Repository
Bash, Zsh, and Fish| "hetfs/shell-config" (https://github.com/hetfs/shell-config)
Neovim| "hetfs/nvim-config" (https://github.com/hetfs/nvim-config)
WezTerm| "hetfs/wezterm-config" (https://github.com/hetfs/wezterm-config)
Other Arch-specific application dotfiles| hetfs/archdotfiles

See "Architecture Overview" (docs/architecture/overview.md) and "Configuration Ownership" (docs/architecture/ownership.md).

Deployment

This repository uses chezmoi to manage files in the user's home directory.

Review the "Deployment Guide" (docs/operations/deployment.md) before applying changes.

The repository does not silently install packages, change the login shell, modify system services, or provision the operating system.

Support Policy

Arch Linux is the initial target platform.

Compatibility requirements are documented in the "Compatibility Policy" (docs/policies/compatibility.md). Safety expectations are defined in the "Safety Policy" (docs/policies/safety.md).

Current Maturity

This repository is undergoing an architecture and production-readiness review.

A documented workflow or policy does not mean that automated enforcement or clean-machine deployment testing already exists. Runtime validation and CI coverage will be introduced in subsequent milestones.

Contributing

Changes should:

- Preserve the single-owner rule.
- Include relevant validation.
- Document new external dependencies.
- Avoid committing secrets, local state, caches, or generated files.
- Include documentation updates when architecture or deployment behavior changes.
