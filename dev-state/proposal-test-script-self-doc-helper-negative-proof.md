# Proposal: Test Script Self-Doc Helper Negative Proof

Goal: re-run the missing-comment negative proof after the literal-backtick convention check was routed through the local `comment_lines` helper.

Class: standard

References:
- `dev-state/prd-test-script-self-doc-helper-negative-proof.md`
- `env/tests/test.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from `dev-state/prd-test-script-self-doc-helper-negative-proof.md` as the single pending queue item.
2. A backup/restore proof removes the literal-backtick convention comment and shows `bash env/tests/test.sh` fails for the expected self-documentation assertion.
3. The real repository `env/tests/test.sh` is restored after the proof.
4. Evidence records the expected failure signal and final passing real-queue test.
5. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `dev-state/proposal-test-script-self-doc-helper-negative-proof.md`
- `dev-state/evidence-test-script-self-doc-helper-negative-proof.md`
- `dev-state/prd-test-script-comment-helper-structure-check.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Leave `env/tests/test.sh` without the convention note.
- Add external dependencies or a full test framework.
- Change the queue table schema.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Confirm the current queue starts from this PRD.
2. Temporarily remove the literal-backtick convention comment from `env/tests/test.sh`, run `bash env/tests/test.sh`, and require the expected self-documentation assertion failure.
3. Restore `env/tests/test.sh` in a `finally` block and confirm the convention note is present.
4. Run syntax checks, normal structural validation, focused helper checks, and hook JSON smoke.
5. Create and queue the next PRD handoff.

Verification:
- Negative proof output includes non-zero exit, expected assertion failure, and restore confirmation.
- `bash -n env/tests/test.sh`, `bash env/tests/test.sh`, `bash env/tests/queue-negative-proof.sh`, and `bash env/tests/queue-negative-proof-output-check.sh` pass afterward.
- `bash env/hooks/session-start` output parses as JSON.

