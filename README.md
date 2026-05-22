# Frastructure

AI-first personal development infrastructure monorepo.

**Fra**mework + infra**structure** = **Frastructure**. This repository collects reusable agent workflows, role prompts, commands, hooks, references, and starter templates so a solo developer can bootstrap new projects with a complete AI-assisted development process.

## What is in this repo

```text
frastructure/
|-- AGENTS.md      # Canonical agent/project guidance
|-- env/           # AI development environment assets
|-- web/           # Frontend starter/template area
|-- server/        # Backend starter/template area
`-- flutter/       # Flutter starter/template area
```

`env/` is the main product surface:

- `skills/` - reusable workflow skills in `skills/<name>/SKILL.md` form.
- `agents/` - specialist role definitions such as reviewer, test engineer, security auditor.
- `commands/` - slash-command routing docs for workflows like `/auto`, `/spec`, `/plan`, `/build`, `/test`, `/review`, `/simplify`, `/ship`.
- `hooks/` - session lifecycle hooks.
- `references/` - shared quality/security/performance/accessibility checklists.
- `tests/` - lightweight structure and trigger validation.
- `mcp/` - MCP server configuration notes.
- `scripts/` - install/setup scripts.

## Current status

This is an implementation-stage infrastructure repo. `AGENTS.md` is intentionally more detailed than this README and should be treated as the canonical operating contract for agents working inside this repository.

## Working here

1. Read `AGENTS.md` before changing workflow, skill, agent, or command behavior.
2. Keep skill/agent/command files small, composable, and testable.
3. Prefer Markdown-first workflow assets over adding runtime dependencies.
4. Run the lightweight validation under `env/tests/` when changing skill/command structure.

## Documentation policy

- Update this README only when the top-level repository shape changes.
- Put detailed agent instructions in `AGENTS.md`.
- Put user-facing usage examples near the relevant skill, command, or template.
