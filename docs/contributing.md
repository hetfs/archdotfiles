# Contributing

## Overview

Thank you for contributing to [`hetfs/archdotfiles`](https://github.com/hetfs/archdotfiles).

This repository maintains Arch Linux user-level application configurations through chezmoi.

Contributions should improve configuration quality, maintainability, compatibility, and deployment safety while respecting the HETFS single-owner architecture.

## Contribution Scope

Contributions should focus on Arch-specific application configurations owned by this repository.

The following configurations belong to their respective canonical repositories:

| Configuration | Canonical Repository |
| --- | --- |
| Bash, Zsh, Fish, and Yazi on Linux | [`hetfs/shell-config`](https://github.com/hetfs/shell-config) |
| PowerShell and Yazi on Windows | [`hetfs/pwsh-config`](https://github.com/hetfs/pwsh-config) |
| Neovim | [`hetfs/nvim-config`](https://github.com/hetfs/nvim-config) |
| WezTerm | [`hetfs/wezterm-config`](https://github.com/hetfs/wezterm-config) |
| Other Arch-specific application dotfiles | [`hetfs/archdotfiles`](https://github.com/hetfs/archdotfiles) |

Do not introduce duplicate configurations or take ownership of applications maintained by another HETFS repository.

## Before Contributing

Before making changes:

- Review the README and relevant architecture documentation.
- Understand the configuration ownership boundaries.
- Check existing issues and proposed changes.
- Confirm that the proposed change belongs in this repository.
- Identify affected applications, dependencies, and target paths.

Discuss significant architectural changes before implementation.

## Development Workflow

Follow this workflow when preparing a contribution.

### 1. Prepare Your Environment

Use an Arch Linux environment with the documented application versions and dependencies.

Ensure that Git and chezmoi are available.

### 2. Inspect the Repository

Review the existing source structure and configuration conventions.

Confirm that the proposed files follow chezmoi source naming and target mapping rules.

### 3. Implement the Change

Keep changes focused and avoid unrelated modifications.

New configurations must:

- Have a clear application owner.
- Use the correct target path.
- Avoid machine-specific state and sensitive information.
- Document required dependencies.
- Follow the Compatibility Policy.
- Follow the Safety Policy.

### 4. Validate the Change

Perform the applicable checks before submitting a contribution.

Validation should include:

- Configuration syntax.
- Target path correctness.
- Application compatibility.
- Dependency availability.
- File permissions and attributes.
- Deployment behavior.
- Documentation consistency.

Use the Validation guide for the expected validation process.

### 5. Review the Changes

Inspect the final changes:

```sh
git status --short
git diff --check
git diff
```

Review the complete diff and confirm that it contains only the intended changes.

### 6. Commit Your Changes

Use clear, descriptive commit messages.

Examples:

```sh
git commit -m "docs: update compatibility policy"
git commit -m "fix: correct application configuration"
git commit -m "feat: add application configuration"
```

## Documentation Contributions

Documentation changes must:

- Use clear and consistent Markdown.
- Follow the existing heading hierarchy.
- Use descriptive repository links.
- Keep internal document references as plain titles unless clickable links are requested.
- Include accurate commands and examples.
- Avoid documenting unimplemented functionality.
- Pass the configured documentation checks.

## Configuration Standards

Configuration contributions must be:

- Minimal and purposeful.
- Compatible with documented application versions.
- Consistent with existing repository conventions.
- Free from unnecessary dependencies.
- Safe to deploy and maintain.
- Clearly documented.

Do not add application plugins, scripts, or dependencies without establishing their ownership and purpose.

## Security Requirements

Never commit:

- Passwords or authentication credentials.
- API keys or access tokens.
- Private keys or certificates.
- Personal machine-specific state.
- Shell history or other private runtime data.

Review scripts and configuration changes for destructive operations and unexpected side effects.

## Pull Request Requirements

A pull request should explain:

- What changed.
- Why the change is necessary.
- Which applications or configurations are affected.
- Whether dependencies were introduced or modified.
- Which validation checks were performed.
- Any compatibility changes or known limitations.

Include relevant test results and documentation updates.

Contributions must not claim successful validation when the checks have not been performed.

## Review and Acceptance

Contributions should be reviewed for:

- Architectural ownership.
- Correctness and maintainability.
- Compatibility.
- Dependency and licensing requirements.
- Security and deployment safety.
- Documentation quality.
- Validation evidence.

Changes that violate repository ownership or safety requirements must be corrected before acceptance.

## Contribution Principles

Every contribution should strengthen the repository without expanding its scope unnecessarily.

Prefer small, reviewable changes that preserve clear ownership, predictable deployment, and long-term maintainability.
