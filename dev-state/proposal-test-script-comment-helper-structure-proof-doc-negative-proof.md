# Proposal: Test Script Comment Helper Structure Proof Doc Negative Proof

Goal: prove the new documentation assertions in `env/tests/test.sh` fail when helper-structure proof documentation loses a required term.

Class: standard

References:
- `dev-state/prd-test-script-comment-helper-structure-proof-doc-negative-proof.md`
- `dev-state/queue-validation.md`
- `env/tests/test.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from `dev-state/prd-test-script-comment-helper-structure-proof-doc-negative-proof.md` as the single pending queue item.
2. A backup/restore negative proof temporarily removes or changes one documented helper-structure proof term and captures the expected documentation assertion failure.
3. The real documentation file is restored after the negative proof.
4. Evidence records the negative proof failure, syntax checks, the focused output checker, and a final passing real-queue test.
5. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `dev-state/queue-validation.md`
- `dev-state/proposal-test-script-comment-helper-structure-proof-doc-negative-proof.md`
- `dev-state/evidence-test-script-comment-helper-structure-proof-doc-negative-proof.md`
- `dev-state/prd-test-script-comment-helper-structure-proof-doc-negative-proof-script.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Change helper behavior.
- Leave `dev-state/queue-validation.md` modified by a negative proof.
- Add a shell linter dependency.
- Change the queue table schema.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Temporarily change the documented `restored_match` term in `dev-state/queue-validation.md`.
2. Run `bash env/tests/test.sh` and require the expected restore-status documentation assertion failure.
3. Restore the documentation term and rerun the normal suite.
4. Run focused helper output checker, syntax checks, existing queue output checker, and hook JSON smoke.
5. Create and queue the next PRD handoff.

Verification:
- Negative proof exits non-zero for `Queue validation 文档说明 comment helper proof restore status`.
- `bash env/tests/test.sh` passes after restoration.
- `bash env/tests/test-script-comment-helper-structure-proof-output-check.sh` passes.
- Existing queue negative-proof checks and hook JSON smoke still pass.

