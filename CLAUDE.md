# Claude Notes - Frastructure

Use `AGENTS.md` as the source of truth for this repository. This file exists so Claude-style agents have an obvious entry point.

## Project intent

Frastructure is a Markdown-first AI development infrastructure monorepo: skills, specialist prompts, slash-command routing, hooks, references, MCP notes, and starter templates.

## Before editing

- Read `AGENTS.md` first.
- For files under `env/`, preserve the skill/agent/command conventions documented there.
- Avoid adding code dependencies unless the change explicitly requires runtime behavior.
- Keep workflow docs small and composable; prefer linking to references over copying long checklists.

## Verification

For documentation-only edits, review affected Markdown for broken paths and stale names. For skill/command structure changes, run the lightweight tests under `env/tests/` if present.
