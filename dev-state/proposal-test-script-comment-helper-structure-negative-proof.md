# Proposal: Test Script Comment Helper Structure Negative Proof

Goal: prove the helper-structure assertions in `env/tests/test.sh` fail for the intended reasons when the protected `comment_lines` definition or usage drifts.

Class: standard

References:
- `dev-state/prd-test-script-comment-helper-structure-negative-proof.md`
- `env/tests/test.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from `dev-state/prd-test-script-comment-helper-structure-negative-proof.md` as the single pending queue item.
2. A backup/restore negative proof changes the `comment_lines()` helper definition and captures the expected helper-definition assertion failure.
3. A backup/restore negative proof changes `test_script_comments="$(comment_lines "$0")"` and captures the expected helper-usage assertion failure.
4. The real `env/tests/test.sh` is restored after each proof.
5. Evidence records negative proof failures, syntax checks, and a final passing real-queue test.
6. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `env/tests/test.sh`
- `dev-state/proposal-test-script-comment-helper-structure-negative-proof.md`
- `dev-state/evidence-test-script-comment-helper-structure-negative-proof.md`
- `dev-state/prd-test-script-comment-helper-structure-proof-script.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Add a shell linter dependency.
- Leave `env/tests/test.sh` modified by a negative proof.
- Change the queue table schema.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Temporarily mutate the helper definition with an `apply_patch`, run `bash env/tests/test.sh`, capture the failing assertion, then restore the exact original definition.
2. Temporarily mutate the `test_script_comments` usage with an `apply_patch`, run `bash env/tests/test.sh`, capture the failing assertion, then restore the exact original usage.
3. Run syntax checks, the normal structural suite, the focused negative-proof output check, and hook JSON smoke.
4. Create and queue the next PRD handoff.

Verification:
- Each negative proof exits non-zero for the expected assertion.
- `bash -n env/tests/test.sh` passes after restoration.
- `bash env/tests/test.sh` passes against the real queue after restoration.
- `bash env/tests/queue-negative-proof-output-check.sh` passes.
- `bash env/hooks/session-start` output parses as JSON.

