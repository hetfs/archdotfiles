Architecture Overview

Purpose

"hetfs/archdotfiles" is the Arch Linux user-configuration layer in the HETFS workstation ecosystem. It uses chezmoi to describe and apply selected files in a user's home directory.

The repository is intentionally narrower than a workstation installer. Package installation, operating-system provisioning, shell configuration, and dedicated editor or terminal configuration belong elsewhere.

Architectural Boundaries

The architecture follows a single-owner rule: each application configuration has one canonical repository. Other repositories may document integration points, but must not deploy competing copies of the same configuration.

Concern| Owner| Responsibility
Bash, Zsh, Fish| "hetfs/shell-config" (https://github.com/hetfs/shell-config)| Shell startup, functions, aliases, prompts, and shell integrations
Neovim| "hetfs/nvim-config" (https://github.com/hetfs/nvim-config)| Neovim configuration and plugin composition
WezTerm| "hetfs/wezterm-config" (https://github.com/hetfs/wezterm-config)| WezTerm configuration
Arch-specific application dotfiles| hetfs/archdotfiles| User-level application configuration without a dedicated owner
External Yazi packages| Yazi package manager| Installation and lifecycle of third-party Yazi packages
External Fish plugins| Fisher, coordinated by shell-config| Installation and lifecycle of third-party Fish plugins

The ownership table is normative. If a configuration gains a dedicated HETFS repository, ownership must be transferred deliberately and duplicate deployment removed.

Configuration Flow

1. The user obtains the repository.
2. The user reviews chezmoi's proposed target changes.
3. The user applies the reviewed configuration.
4. Application-specific tools load their configuration at runtime.
5. Package provisioning and system-level setup remain separate, explicit operations.

No step in this flow implies that this repository installs applications or configures system services.

Deployment Model

The repository is organized as a chezmoi source state. Source names and attributes determine target paths and file behavior.

Changes to source naming, templates, scripts, or attributes must be reviewed against the resulting target paths before deployment.

The zero-byte ".chezmoi.toml.tmpl" currently has no established data contract. Do not assume that template data, machine profiles, or automatic package management are configured until they are explicitly implemented and tested.

Non-Goals

- Replacing Arch Linux package management.
- Acting as a general-purpose operating-system installer.
- Owning Bash, Zsh, or Fish configuration.
- Owning Neovim or WezTerm configuration.
- Managing secrets or machine-specific runtime state.
- Silently changing the user's login shell, services, or system security settings.

Change Requirements

Every new application configuration must have:

- An identified owner.
- A defined target path.
- A documented supported platform.
- Explicit dependency assumptions.
- A validation method.

Changes that cross repository boundaries must update the ownership documentation in all affected repositories.
