# Troubleshooting

## Overview

This document provides troubleshooting procedures for common issues encountered when managing [`hetfs/archdotfiles`](https://github.com/hetfs/archdotfiles) with chezmoi on Arch Linux.

Troubleshooting must begin with diagnosis and inspection. Avoid destructive commands or repeated deployment attempts without understanding the underlying problem.

## General Troubleshooting Procedure

When a configuration problem occurs:

1. Identify the affected application or configuration.
2. Record the error message and relevant command output.
3. Inspect the repository state.
4. Inspect the chezmoi source and target paths.
5. Review recent configuration changes.
6. Identify the cause before modifying files.
7. Apply a correction and validate the result.

Do not assume that every configuration problem originates from chezmoi.

## chezmoi Issues

### Configuration Is Not Applied

Check whether chezmoi recognizes the source files:

```sh
chezmoi managed
```

Inspect the proposed changes:

```sh
chezmoi diff
```

Check the source state:

```sh
chezmoi status
```

Confirm that the intended files are managed and that their target paths are correct.

### Unexpected Changes Appear

Do not apply unexpected changes immediately.

Inspect the differences:

```sh
chezmoi diff
```

Check the affected target paths and determine whether the changes originate from the repository or local modifications.

Resolve ownership conflicts before deployment.

### Template Errors

When a template fails:

- Inspect the affected template.
- Check template syntax.
- Verify referenced data and variables.
- Confirm that required template functions are supported by the installed chezmoi version.
- Review the error output.

Do not replace template values with machine-specific assumptions.

## Application Configuration Issues

### Application Rejects a Configuration

Check:

- Configuration syntax.
- File location.
- Application version.
- Supported configuration options.
- Required dependencies.
- Application-specific error messages.

Use the application's documented validation mechanism where available.

### Configuration Is Not Loaded

Confirm that:

- The file exists at the expected target path.
- The application uses that configuration location.
- File permissions allow the application to read it.
- The application has been restarted or reloaded when required.
- No conflicting configuration overrides the expected settings.

### Application Behavior Changes Unexpectedly

Compare the current configuration with the last known working version.

Inspect recent changes and dependency updates.

Revert only the affected configuration after reviewing the proposed changes.

## Dependency Issues

### Required Dependency Is Missing

Check the documented dependency requirements.

Verify whether the dependency is installed and whether its executable is available in the current environment.

Do not assume that a dependency is missing from the repository simply because it is unavailable on the current machine.

Dependencies owned by another HETFS repository must be investigated through their canonical owner.

### Dependency Version Is Incompatible

Check the installed application and dependency versions.

Compare them with the documented compatibility requirements.

Review upstream release notes and migration guidance before changing versions.

## Permission and Filesystem Issues

### Permission Denied

Inspect the affected file or directory:

```sh
ls -ld /path/to/target
```

Check ownership and permissions before making changes.

Do not use recursive permission changes or elevated privileges as a default troubleshooting measure.

### Target Path Is Unexpected

Inspect the chezmoi source-to-target mapping.

Confirm that the source naming and attributes produce the intended destination.

Do not manually move or delete managed files until the resulting deployment behavior is understood.

## Recovery

If deployment produces an unexpected result:

1. Stop further deployment.
2. Capture the error output.
3. Inspect the affected files.
4. Identify user-owned changes that must be preserved.
5. Review the proposed recovery changes.
6. Restore from a verified backup or known-good configuration.
7. Validate the recovered application configuration.

Do not blindly rerun deployment or cleanup commands.

## Reporting Issues

A useful troubleshooting report should include:

- Affected application or configuration.
- Operating system and version.
- Application and chezmoi versions.
- Command that produced the error.
- Relevant error output.
- Expected behavior.
- Actual behavior.
- Recent changes that may have introduced the problem.

Remove passwords, tokens, private keys, and other sensitive information before sharing logs or diagnostic output.

## Escalation

If an issue involves a configuration owned by another HETFS repository, report it to the canonical owner:

| Configuration | Canonical Repository |
| --- | --- |
| Linux shell configurations and Yazi | [`hetfs/shell-config`](https://github.com/hetfs/shell-config) |
| Windows PowerShell and Yazi | [`hetfs/pwsh-config`](https://github.com/hetfs/pwsh-config) |
| Neovim | [`hetfs/nvim-config`](https://github.com/hetfs/nvim-config) |
| WezTerm | [`hetfs/wezterm-config`](https://github.com/hetfs/wezterm-config) |

Issues involving other Arch-specific application configurations belong to [`hetfs/archdotfiles`](https://github.com/hetfs/archdotfiles).

## Troubleshooting Standards

Troubleshooting must preserve user data, respect repository ownership, and avoid unnecessary system changes.

Every corrective change must be reviewed and validated before it is considered complete.
