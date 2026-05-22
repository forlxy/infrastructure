# PRD: Installer Asset Installation

## Goal

Make `env/scripts/install.sh` and `env/scripts/install.ps1` perform real Frastructure asset installation instead of placeholder MCP, skills, agents, and command stages.

## Context

The repository promises one-command environment readiness, but discovery found installer stages that only print placeholder messages for MCP, skills, and agents. Commands are not installed at all.

## Acceptance Criteria

1. Bash installer copies skills, agents, commands, hooks, and MCP files to configurable user-local install locations.
2. PowerShell installer copies the same asset categories to configurable user-local install locations.
3. Installers do not require dependency installation when invoked with skip-dependency mode.
4. Installers avoid committing or copying secrets and handle an empty MCP directory gracefully.
5. Verification exercises both installers using temporary target directories.
6. Existing structure validation still passes.
7. Evidence records commands, changed files, residual risks, and worktree status.

## Non-goals

- Guarantee provider-specific global Claude Code loading semantics.
- Install or enable Codex CLI.
- Merge with or mutate existing user configuration files.

## Task Slice

`installer-asset-installation`: implement asset copying in both scripts, document environment/parameter overrides, verify with temp directories, and update evidence.

