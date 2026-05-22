# Proposal: Test Script Self-Doc Comment Helper

Goal: make comment-only self-documentation checks in `env/tests/test.sh` clearer by replacing open-coded comment extraction with a tiny local helper.

Class: standard

References:
- `dev-state/prd-test-script-self-doc-comment-helper.md`
- `env/tests/test.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from `dev-state/prd-test-script-self-doc-comment-helper.md` as the single pending queue item.
2. `env/tests/test.sh` has a small local helper or equivalent clear structure for checking comments-only self-documentation.
3. The literal-backtick convention check uses that helper or structure.
4. Evidence records a syntax check and final passing real-queue test.
5. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `env/tests/test.sh`
- `dev-state/proposal-test-script-self-doc-comment-helper.md`
- `dev-state/evidence-test-script-self-doc-comment-helper.md`
- `dev-state/prd-test-script-self-doc-helper-negative-proof.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Rewrite the whole test helper library.
- Add external dependencies.
- Change the queue table schema.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Add a small local `comment_lines` helper in `env/tests/test.sh`.
2. Route the literal-backtick convention self-check through that helper.
3. Run syntax checks, normal structural validation, focused helper checks, and hook JSON smoke.
4. Create and queue the next PRD handoff.

Verification:
- `bash -n env/tests/test.sh` passes.
- `bash env/tests/test.sh` passes against the real queue.
- `bash env/tests/queue-negative-proof.sh` passes.
- `bash env/tests/queue-negative-proof-output-check.sh` passes.
- `bash env/hooks/session-start` output parses as JSON.

