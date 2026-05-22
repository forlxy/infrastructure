# PRD: Command Skill Coverage

## Goal

Make every built-in slash command route to an existing local skill and verify that command-to-skill references cannot silently drift.

## Context

Discovery found that `env/commands/*.md` reference workflow skills such as `spec-driven-development`, `planning-and-task-breakdown`, and `shipping-and-launch`, but only `using-frastructure` exists under `env/skills/`. Several command files therefore rely on TODO fallback comments instead of first-class skills.

## Acceptance Criteria

1. Each built-in command declares its routed skill with a frontmatter `skill:` field.
2. Each declared command skill references a real `env/skills/<name>/SKILL.md`.
3. Missing workflow skills exist with valid frontmatter, trigger-focused descriptions, common rationalizations, red flags, and verification checklists.
4. Commands no longer contain TODO fallback comments for missing skills.
5. Lightweight structure validation fails when a command declares a missing skill.
6. Negative verification proves the missing-skill guard fails as intended.
7. The documented `env/mcp/` location exists with a minimal README so the repository shape matches `AGENTS.md` and README claims.
8. Evidence records verification commands, review results, traceability, residual risks, and worktree status.

## Non-goals

- Implement headless API trigger tests for every new skill.
- Add runtime scripts or package dependencies.
- Change starter template application code.

## Task Slice

`command-skill-coverage`: add missing skills, update command routers, add command reference validation, add minimal MCP README, and verify.
