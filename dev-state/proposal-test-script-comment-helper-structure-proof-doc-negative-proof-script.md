# Proposal: Test Script Comment Helper Structure Proof Doc Negative Proof Script

Goal: add a repeatable Bash helper for the helper-structure proof documentation negative proof.

Class: standard

References:
- `dev-state/prd-test-script-comment-helper-structure-proof-doc-negative-proof-script.md`
- `dev-state/queue-validation.md`
- `env/tests/test.sh`
- `env/tests/test-script-comment-helper-structure-proof-doc-negative-proof.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from `dev-state/prd-test-script-comment-helper-structure-proof-doc-negative-proof-script.md` as the single pending queue item.
2. A Bash helper under `env/tests/` temporarily changes a required helper-structure proof documentation term.
3. The helper runs `env/tests/test.sh` and requires the expected documentation assertion failure.
4. The helper restores `dev-state/queue-validation.md` before exit.
5. Evidence records helper output, syntax checks, the focused output checker, and a final passing real-queue test.
6. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `env/tests/test-script-comment-helper-structure-proof-doc-negative-proof.sh`
- `dev-state/proposal-test-script-comment-helper-structure-proof-doc-negative-proof-script.md`
- `dev-state/evidence-test-script-comment-helper-structure-proof-doc-negative-proof-script.md`
- `dev-state/prd-test-script-comment-helper-structure-proof-doc-negative-proof-output-check.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Change helper behavior.
- Leave `dev-state/queue-validation.md` modified.
- Add a shell linter dependency.
- Change the queue table schema.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Add `env/tests/test-script-comment-helper-structure-proof-doc-negative-proof.sh`.
2. Back up `dev-state/queue-validation.md`, mutate the `restored_match` bullet, run `env/tests/test.sh`, and require the restore-status documentation assertion failure.
3. Restore the documentation file via explicit restore and `trap`.
4. Run syntax checks, the new helper, focused helper output checker, normal suite, queue output checker, and hook JSON smoke.
5. Create and queue the next PRD handoff.

Verification:
- `bash -n env/tests/test-script-comment-helper-structure-proof-doc-negative-proof.sh` passes.
- `bash env/tests/test-script-comment-helper-structure-proof-doc-negative-proof.sh` passes and reports the expected failure plus `doc_restored_match=true`.
- `bash env/tests/test.sh` passes against the real queue after the helper.
- Existing focused output checks and hook JSON smoke still pass.

