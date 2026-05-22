# Proposal: Docs Entrypoint Readability

Goal: Fix corrupted placeholder punctuation in the top-level README and Claude entrypoint so first-read repository documentation is clear.

Class: trivial

References:
- `README.md`
- `CLAUDE.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Acceptance criteria:
1. `README.md` repository tree renders with readable branch markers.
2. `README.md` `env/` component list uses clear separators instead of corrupted placeholder characters.
3. `CLAUDE.md` title is readable.
4. A targeted scan finds no remaining `???` tree placeholders or `Notes ?` title artifact in entrypoint docs.
5. Default structure validation still passes.
6. Evidence and queue state are updated.

Owned files:
- `README.md`
- `CLAUDE.md`
- `dev-state/proposal-docs-entrypoint-readability.md`
- `dev-state/evidence-docs-entrypoint-readability.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Rewrite repository positioning or top-level information architecture.
- Add new runtime or documentation tooling.

Implementation plan:
1. Replace corrupted tree markers in `README.md` with readable ASCII branch markers.
2. Replace corrupted list separators in `README.md` with ASCII hyphens.
3. Replace the corrupted `CLAUDE.md` title separator with an ASCII hyphen.
4. Run targeted scans and the lightweight structure test.

Verification:
- `rg -n "\?\?\?|Notes \?" README.md CLAUDE.md` should find no matches.
- `bash env/tests/test.sh` should pass.

Risks:
- None identified for this docs-only readability cleanup.
