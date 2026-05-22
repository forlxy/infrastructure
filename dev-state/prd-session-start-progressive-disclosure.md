# PRD: SessionStart Progressive Disclosure

## Goal

Align session startup context and structure validation with Frastructure's progressive-disclosure contract.

## Context

Completion review found that `AGENTS.md` says startup should inject only skill names and descriptions, but `env/hooks/session-start` injects the full `using-frastructure` skill body. It also found that agent files are documented as requiring `name` and `description`, while `env/tests/test.sh` only checks `name`.

## Acceptance Criteria

1. `env/hooks/session-start` injects a lightweight skill index instead of full skill bodies.
2. The startup index includes available skills, commands, and agents with descriptions where practical.
3. Structure validation checks agent `description` frontmatter as well as `name`.
4. Existing structure validation passes.
5. Hook output remains valid JSON.
6. Evidence records verification, changed files, residual risks, and worktree status.

## Non-goals

- Implement dynamic skill loading inside the hook.
- Change hook registration format.
- Add external runtime dependencies.

