# Proposal: Command Skill Coverage

Goal: Make built-in slash commands route to existing local skills and add validation against missing command skill references.

Class: standard

References:
- `AGENTS.md`
- `README.md`
- `env/commands/*.md`
- `dev-state/prd-command-skill-coverage.md`

Acceptance criteria:
1. Every command declares its routed skill with frontmatter `skill: <name>`.
2. Every declared command skill has a matching `env/skills/<name>/SKILL.md`.
3. New skills follow the documented skill structure.
4. Command TODO fallback comments are removed.
5. `env/tests/test.sh` validates command skill declarations.
6. A negative verification proves validation fails for a missing declared skill.
7. `env/mcp/` exists with minimal guidance.
8. Evidence captures verification, review, traceability, and worktree status.

Owned files:
- `env/skills/spec-driven-development/SKILL.md`
- `env/skills/planning-and-task-breakdown/SKILL.md`
- `env/skills/incremental-implementation/SKILL.md`
- `env/skills/test-driven-development/SKILL.md`
- `env/skills/code-review-and-quality/SKILL.md`
- `env/skills/code-simplification/SKILL.md`
- `env/skills/shipping-and-launch/SKILL.md`
- `env/commands/*.md`
- `env/tests/test.sh`
- `env/mcp/README.md`
- `dev-state/project-goal.md`
- `dev-state/work-queue.md`
- `dev-state/prd-command-skill-coverage.md`
- `dev-state/proposal-command-skill-coverage.md`
- `dev-state/evidence-command-skill-coverage.md`

Non-goals:
- Provider-specific automation.
- Trigger tests that consume external API quota.
- Template application code changes.

Implementation plan:
1. Create the seven missing skills with compact workflow sections and verification checklists.
2. Update each command file to declare `skill: <name>` in frontmatter and route directly to that skill in body text.
3. Add a lightweight shell validation that reads command frontmatter `skill:` fields and checks for matching skill directories.
4. Add `env/mcp/README.md`.
5. Run structure validation and grep checks.

Dependencies: bash and standard shell tools already used by `env/tests/test.sh`.

Verification:
- `bash env/tests/test.sh`
- Negative check: temporarily copy `env/commands/spec.md` to a temp command with `skill: missing-skill-for-test`, run `bash env/tests/test.sh`, assert it fails, then remove the temp file.
- `rg -n "TODO: .*skill 尚未实现|尚未实现" env/commands env/skills`
- `rg -n "^skill:" env/commands`

Review plan:
- Independent review after proposal or diff if available.
- Self-review checklist in evidence.

Rollback or containment:
- Revert the new skill directories and test addition as one slice if validation fails.
- Command files remain Markdown-only; no runtime side effects.

Risks:
- The frontmatter parser is intentionally simple and only supports one-line `skill:` fields, which matches the command format.
