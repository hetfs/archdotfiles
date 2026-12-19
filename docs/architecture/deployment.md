# Deployment

## Overview

"archdotfiles" is a chezmoi source repository for Arch Linux user-level configuration. Deployment must be explicit and reviewable. It is not a system installer.

## Prerequisites

- Arch Linux.
- Git.
- chezmoi.
- A user account with a writable home directory.

Application packages and their system dependencies are provisioned separately. This repository does not guarantee that configured applications are installed.

## Review-First Workflow

Use chezmoi's review mode before applying any change:

```sh
chezmoi diff
```

Inspect the proposed changes and confirm that target paths belong to this repository.

Apply only after reviewing the changes:

```sh
chezmoi apply
```

For a new checkout, consult the official chezmoi documentation for the supported initialization workflow. Review the source repository before applying it.

A one-line initialization command is not a substitute for inspecting the proposed changes.

## Configuration Ownership Checks

Before deployment, confirm that the proposed files do not conflict with these canonical repositories:

| Configuration | Canonical Repository |
| --- | --- |
| Bash, Zsh, and Fish | [`hetfs/shell-config`](https://github.com/hetfs/shell-config) |
| Linux Yazi | [`hetfs/shell-config`](https://github.com/hetfs/shell-config) |
| Windows Yazi | [`hetfs/win-config`](https://github.com/hetfs/win-config) |
| Neovim | [`hetfs/nvim-config`](https://github.com/hetfs/nvim-config) |
| WezTerm | [`hetfs/wezterm-config`](https://github.com/hetfs/wezterm-config) |

Do not apply this repository if it would overwrite files managed by those repositories.

## Operational Requirements

The deployment contract requires:

- Showing proposed changes before applying them.
- Avoiding unnecessary rewrites of unchanged target files.
- Leaving user-owned files outside this repository's ownership untouched.
- Keeping credentials and machine-specific state out of the source repository.
- Avoiding implicit package installation and system service modification.

These are policy requirements. Automated checks and runtime tests must verify them before they can be described as enforced guarantees.

## Rollback

Use chezmoi's source history and version control to identify the previous desired state.

Review the reverse diff before applying a rollback.

Back up important user data independently. A dotfiles repository is not a backup system.

## Troubleshooting

- If a target path is already managed by another HETFS repository, stop and resolve ownership before applying.
- If a template requires missing data, do not invent values or apply a guessed configuration.
- If an application is unavailable, install it through a separately documented package-management workflow.
- If the proposed diff includes unexpected system or home-directory changes, stop and inspect the source mapping.

## References

- [chezmoi documentation](https://www.chezmoi.io/)
- [chezmoi quick start](https://www.chezmoi.io/quick-start/)
