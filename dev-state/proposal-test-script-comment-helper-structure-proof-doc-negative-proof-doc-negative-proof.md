# Proposal: Test Script Comment Helper Structure Proof Doc Negative Proof Doc Negative Proof

Goal: prove the newest documentation assertions fail when the documentation negative-proof helper output terms drift.

Class: standard

References:
- `dev-state/prd-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof.md`
- `dev-state/queue-validation.md`
- `env/tests/test.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from `dev-state/prd-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof.md` as the single pending queue item.
2. A backup/restore negative proof temporarily changes one newly documented documentation negative-proof output term.
3. `bash env/tests/test.sh` fails for the expected new documentation assertion.
4. The real documentation file is restored after the negative proof.
5. Evidence records the negative proof failure, syntax checks, focused output checkers, and a final passing real-queue test.
6. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `dev-state/queue-validation.md`
- `dev-state/proposal-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof.md`
- `dev-state/evidence-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof.md`
- `dev-state/prd-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-script.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Change helper behavior.
- Leave `dev-state/queue-validation.md` modified by a negative proof.
- Add a shell linter dependency.
- Change the queue table schema.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Temporarily change documented `doc_negative_exit_status` in `dev-state/queue-validation.md`.
2. Run `bash env/tests/test.sh` and require the expected doc-negative-exit-status assertion failure.
3. Restore the documentation term and rerun the normal suite.
4. Run focused output checkers, syntax checks, existing queue output checker, and hook JSON smoke.
5. Create and queue the next PRD handoff.

Verification:
- Negative proof exits non-zero for `Queue validation 文档说明 comment helper proof doc negative exit status`.
- `bash env/tests/test.sh` passes after restoration.
- Focused output checkers pass after restoration.
- Existing queue negative-proof checks and hook JSON smoke still pass.

