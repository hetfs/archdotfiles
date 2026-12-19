# Validation

## Overview

This document defines the validation process for configuration changes in [`hetfs/archdotfiles`](https://github.com/hetfs/archdotfiles).

Validation confirms that managed configurations are structurally correct, compatible with their target applications, and safe to deploy.

A successful deployment does not automatically establish application compatibility.

## Validation Objectives

Every configuration change must be evaluated for:

- Source and target path correctness.
- Configuration syntax and format.
- Application compatibility.
- Dependency availability.
- File permissions and attributes.
- Deployment safety.
- Expected application behavior.

Validation must reflect the actual changes introduced by each contribution.

## Source Validation

Before deployment, inspect the repository changes.

Verify:

- New files follow chezmoi source naming conventions.
- Target paths are correct.
- Templates use supported syntax.
- File attributes are intentional.
- No sensitive or machine-specific data is included.
- No configuration owned by another HETFS repository is duplicated.

## Deployment Validation

Use chezmoi to inspect proposed changes before applying them.

```sh
chezmoi diff
```

Review all proposed additions, modifications, and deletions.

After reviewing the changes, apply the configuration:

```sh
chezmoi apply
```

Inspect the resulting target files and verify that they match the intended configuration.

Unexpected changes must be investigated before deployment continues.

## Application Validation

Validate each configuration using the target application's supported validation mechanism where available.

Validation should confirm:

- The application recognizes the configuration.
- The configuration format is valid.
- Required options and settings are supported.
- Required dependencies are available.
- No unexpected errors occur during application startup or operation.

Application-specific validation commands must be documented alongside the relevant configuration.

## Dependency Validation

Verify that required dependencies:

- Come from documented and verifiable sources.
- Meet the documented version requirements.
- Are available in the target environment.
- Are compatible with the configured application.
- Have identifiable licensing information.

Dependencies owned by other HETFS repositories must be validated by their canonical owners.

## Safety Validation

Before deployment, verify that configuration changes:

- Do not overwrite user-owned files.
- Do not affect configurations owned by other repositories.
- Do not introduce unreviewed destructive operations.
- Do not expose credentials or sensitive information.
- Do not perform unexpected system modifications.
- Remain within the repository's declared ownership scope.

Refer to the Safety Policy for the complete safety requirements.

## Isolated Environment Testing

Where practical, test configuration changes in an isolated Arch Linux environment.

Testing should use a clean user environment with the documented application versions and dependencies.

Isolated testing should verify:

- Initial configuration deployment.
- Repeated deployment behavior.
- Existing-file conflict handling.
- Configuration removal behavior.
- Application startup and runtime behavior.
- Recovery from failed deployment where applicable.

Tests must not rely on undocumented state from a developer's workstation.

## Validation Results

Validation records should identify:

- Configuration or component tested.
- Application version.
- Dependency versions.
- Test environment.
- Validation commands or procedures.
- Test results.
- Known limitations or failures.

Untested configurations must not be described as verified.

## Continuous Integration

Automated validation should be introduced incrementally.

The validation pipeline should cover:

- Markdown linting.
- Vale documentation checks.
- Shell script linting.
- Shell syntax validation.
- TOML and YAML parsing.
- chezmoi source and template validation.
- Relevant application configuration checks.
- Isolated deployment tests where practical.

Automated checks must not claim to validate runtime behavior unless they actually execute the relevant application or test procedure.

## Failure Handling

When validation fails:

1. Stop the deployment or merge process.
2. Record the failing command and error output.
3. Identify the affected configuration.
4. Determine whether the failure is caused by syntax, compatibility, dependencies, or deployment behavior.
5. Correct the issue.
6. Repeat the relevant validation checks.

A failed validation must not be ignored or reported as successful.

## Validation Standards

A configuration change is considered validated only when all applicable checks pass and known limitations are documented.

Validation requirements must be updated when application behavior, dependencies, or repository ownership changes.
