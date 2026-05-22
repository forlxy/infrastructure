# Proposal: Test Script Comment Helper Structure Check

Goal: add lightweight self-structure assertions so `env/tests/test.sh` verifies that the local `comment_lines` helper remains defined and used for comments-only self-documentation checks.

Class: standard

References:
- `dev-state/prd-test-script-comment-helper-structure-check.md`
- `env/tests/test.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from `dev-state/prd-test-script-comment-helper-structure-check.md` as the single pending queue item.
2. `env/tests/test.sh` verifies that its `comment_lines` helper definition remains present.
3. `env/tests/test.sh` verifies that the literal-backtick convention check uses `comment_lines "$0"`.
4. Evidence records a syntax check and final passing real-queue test.
5. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `env/tests/test.sh`
- `dev-state/proposal-test-script-comment-helper-structure-check.md`
- `dev-state/evidence-test-script-comment-helper-structure-check.md`
- `dev-state/prd-test-script-comment-helper-negative-proof.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Add a shell linter dependency.
- Rewrite the test helper library.
- Change the queue table schema.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Add self-structure assertions in `env/tests/test.sh` after the `/auto` checks.
2. Filter out assertion lines before checking for the helper definition and usage so assertions cannot match themselves.
3. Run syntax checks, normal structural validation, focused helper checks, and hook JSON smoke.
4. Create and queue the next PRD handoff.

Verification:
- `bash -n env/tests/test.sh` passes.
- `bash env/tests/test.sh` passes against the real queue.
- `bash env/tests/queue-negative-proof.sh` passes.
- `bash env/tests/queue-negative-proof-output-check.sh` passes.
- `bash env/hooks/session-start` output parses as JSON.

