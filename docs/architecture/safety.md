# Safety Policy

## Overview

This policy defines the safety requirements for [`hetfs/archdotfiles`](https://github.com/hetfs/archdotfiles).

The repository manages user-level application configuration on Arch Linux through chezmoi. Configuration changes must be explicit, reviewable, and safe to apply.

The repository must not introduce unexpected system changes, overwrite user-owned configuration, or expose sensitive information.

## Review Before Deployment

Changes must be reviewed before they are applied.

Before deployment:

- Run `chezmoi diff` to inspect proposed changes.
- Review file additions, modifications, deletions, and target paths.
- Confirm that changes affect only files owned by this repository.
- Investigate unexpected changes before proceeding.
- Apply changes only after reviewing the proposed result.

Deployment must not rely on unreviewed or implicit changes.

## Configuration Ownership

Every managed application configuration must have one canonical owner.

The repository must not overwrite or duplicate configuration managed by:

- [`hetfs/shell-config`](https://github.com/hetfs/shell-config)
- [`hetfs/pwsh-config`](https://github.com/hetfs/pwsh-config)
- [`hetfs/nvim-config`](https://github.com/hetfs/nvim-config)
- [`hetfs/wezterm-config`](https://github.com/hetfs/wezterm-config)

Files owned by other repositories or by the user must remain outside this repository's deployment scope.

## Sensitive Data

The repository must not contain:

- Passwords or authentication credentials.
- API keys, access tokens, or private keys.
- Personal certificates or authentication material.
- Machine-specific secrets or private runtime state.
- Shell history or other personal command records.
- Machine-specific Fish universal-variable state.

Sensitive values must not be embedded in templates, scripts, configuration files, or documentation.

Machine-specific values must be supplied through an appropriate local configuration mechanism rather than committed to the repository.

## Destructive Operations

Configuration files and deployment scripts must not introduce unguarded destructive operations.

The repository must not silently:

- Delete or overwrite user data.
- Run destructive filesystem commands.
- Reset Git repositories or discard uncommitted changes.
- Remove application data or caches without explicit approval.
- Install or remove system packages.
- Modify system services or security settings.
- Change the user's login shell.
- Execute privileged commands.

Destructive operations must require explicit user intent and clear documentation.

Aliases and functions must not silently replace standard commands with destructive behavior.

## File and Path Safety

Managed source files must map to their intended target paths.

Changes must be checked for:

- Unexpected target locations.
- Conflicts with existing user-owned files.
- Unsafe symbolic links or filesystem redirections.
- Incorrect ownership or executable attributes.
- Unintended file deletion or replacement.

The repository must not modify files outside its declared ownership scope.

## Scripts and Templates

Scripts and templates must have predictable behavior.

They must not:

- Execute hidden installation or provisioning workflows.
- Perform network operations without an explicit documented purpose.
- Require elevated privileges for ordinary user configuration.
- Modify unrelated files or directories.
- Change system settings without explicit approval.
- Hide errors or continue after safety-critical failures.

Any script that performs a state-changing operation must document its purpose, affected paths, and expected behavior.

## Backups and Recovery

Users should maintain independent backups of important configuration and personal data before applying significant changes.

Git history provides version control for repository content. It is not a backup of the user's complete workstation or home directory.

Before reverting a deployment:

- Inspect the proposed changes.
- Confirm which files will be restored or removed.
- Protect user modifications that are not part of the repository.
- Verify the resulting configuration after recovery.

Recovery procedures must not assume that every previous user-owned file can be reconstructed from this repository.

## Validation Requirements

Safety-related changes must be validated before deployment.

Validation should include:

- Reviewing chezmoi source-to-target mappings.
- Inspecting proposed changes with `chezmoi diff`.
- Checking scripts for unintended side effects.
- Testing file operations in an isolated environment where practical.
- Confirming that user-owned and externally managed files remain untouched.
- Reviewing error handling and failure behavior.

Automated checks must be implemented before safety validation can be described as automatically enforced.

## Incident Response

If deployment produces unexpected changes or errors:

1. Stop further deployment.
2. Record the command, error output, and affected paths.
3. Inspect the current filesystem state.
4. Identify the affected repository-managed and user-owned files.
5. Restore the affected configuration from a verified backup or known-good state.
6. Validate the recovered configuration before continuing.

Do not blindly repeat a failed deployment command.

## Policy Enforcement

This policy defines the required safety standard for repository changes and deployment.

Automated checks, isolated deployment tests, and recovery verification must be implemented before safety compliance can be described as automatically enforced.
