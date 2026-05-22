# Proposal: SessionStart Progressive Disclosure

Goal: Make session startup inject a small capability index and tighten agent frontmatter validation.

Class: standard

References:
- `AGENTS.md`
- `env/hooks/session-start`
- `env/tests/test.sh`
- `dev-state/prd-session-start-progressive-disclosure.md`

Acceptance criteria:
1. SessionStart emits lightweight index rather than full `SKILL.md`.
2. Index includes skills, commands, and agents.
3. Agent `description` is validated.
4. `bash env/tests/test.sh` passes.
5. Hook JSON smoke check passes.
6. Evidence is complete.

Owned files:
- `env/hooks/session-start`
- `env/tests/test.sh`
- `dev-state/prd-session-start-progressive-disclosure.md`
- `dev-state/proposal-session-start-progressive-disclosure.md`
- `dev-state/evidence-session-start-progressive-disclosure.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- External dependencies.
- Provider-specific hook schema changes beyond current `additionalContext` payload.

Implementation plan:
1. Replace full meta-skill read with shell helpers that read frontmatter `name` and `description`.
2. Generate Markdown index for skills, commands, and agents.
3. Reuse existing JSON escape helper.
4. Add `description` assertion to agent test loop.
5. Verify hook output with a JSON parser and text checks.

Verification:
- `bash env/tests/test.sh`
- `bash env/hooks/session-start` parsed as JSON.
- Hook output contains skill/command/agent sections.
- Hook output does not include full `# Using Frastructure` body.

Risks:
- Frontmatter parsing is intentionally simple and expects one-line fields, matching repo conventions.

