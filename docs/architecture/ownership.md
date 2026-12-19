Configuration Ownership

Policy

Each application configuration must have one canonical configuration owner for each supported platform.

"archdotfiles" must not duplicate, shadow, or independently maintain configuration owned by a dedicated HETFS repository.

This policy prevents competing sources of truth, conflicting updates, and order-dependent deployment behavior.

Ownership Matrix

Component| Platform| Canonical Owner| Responsibility
Bash| Linux| [hetfs/shell-config](https://github.com/hetfs/shell-config)| Shell startup, functions, aliases, environment setup, and integrations
Zsh| Linux| [hetfs/shell-config](https://github.com/hetfs/shell-config)| Shell startup, functions, aliases, environment setup, and integrations
Fish| Linux| [hetfs/shell-config](https://github.com/hetfs/shell-config)| Configuration, functions, completions, abbreviations, and shell integrations
Yazi| Linux| [hetfs/shell-config](https://github.com/hetfs/shell-config)| Linux Yazi configuration and plugin management
Yazi| Windows| [hetfs/win-config](https://github.com/hetfs/win-config)| Windows Yazi configuration and platform-specific integration
Neovim| Supported platforms| [hetfs/nvim-config](https://github.com/hetfs/nvim-config)| Neovim settings, plugins, and editor behavior
WezTerm| Supported platforms| [hetfs/wezterm-config](https://github.com/hetfs/wezterm-config)| WezTerm settings, keymaps, launch behavior, and appearance
Other Arch-specific application dotfiles| Arch Linux| hetfs/archdotfiles| Application configuration without a dedicated canonical HETFS repository

What archdotfiles May Contain

- Arch-specific application settings that are not maintained elsewhere.
- Application themes and assets when their ownership and licenses are clear.
- Documentation describing integration with other HETFS repositories.
- Non-shell user configuration appropriate for chezmoi deployment.

What archdotfiles Must Not Contain

- Bash, Zsh, or Fish startup configuration, aliases, functions, completions, or prompt setup owned by "shell-config".
- Yazi configuration or plugin management owned by "shell-config" on Linux.
- Yazi configuration or plugin management owned by "win-config" on Windows.
- Neovim configuration owned by "nvim-config".
- WezTerm configuration owned by "wezterm-config".
- Copies of third-party plugin implementations when the relevant canonical repository or package manager is the declared owner.
- Machine-specific state, credentials, caches, or generated runtime data.

Ownership Transfer

When an application receives a dedicated HETFS configuration repository:

1. Declare the new repository as canonical.
2. Identify every duplicate source and generated target in "archdotfiles".
3. Review dependencies and references before removing duplicates.
4. Remove duplicate deployment in a separately reviewed change.
5. Update this ownership matrix and relevant setup documentation.
6. Validate that the canonical repository supplies the expected configuration.

A migration must not leave two repositories writing the same target path.

Integration Contract

Repositories may depend on one another operationally, but they must not assume that another repository is installed unless the dependency is documented and checked.

Integration should fail clearly when a required repository or executable is absent. It must not silently create a competing configuration.

Ownership Changes

Changes to canonical ownership require explicit architectural review. Update this document whenever a repository takes responsibility for an application or relinquishes it.
