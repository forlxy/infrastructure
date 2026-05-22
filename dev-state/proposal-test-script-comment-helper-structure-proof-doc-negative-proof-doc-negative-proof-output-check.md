# Proposal: Test Script Comment Helper Structure Proof Doc Negative Proof Doc Negative Proof Output Check

Goal: add a focused runtime checker for the output contract of `env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof.sh`.

Class: standard

References:
- `dev-state/prd-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-output-check.md`
- `env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof.sh`
- `env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-output-check.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from `dev-state/prd-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-output-check.md` as the single pending queue item.
2. A focused Bash checker under `env/tests/` runs the newest documentation negative-proof helper.
3. The checker requires `doc_negative_doc_exit_status=1` and `doc_negative_doc_expected_failure_match=true`.
4. The checker requires `doc_negative_doc_restored_match=true`.
5. The checker requires the helper PASS line.
6. Evidence records checker output, syntax checks, focused output checkers, and a final passing real-queue test.
7. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-output-check.sh`
- `dev-state/proposal-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-output-check.md`
- `dev-state/evidence-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-output-check.md`
- `dev-state/prd-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-coverage.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Duplicate the full documentation negative-proof implementation inside the checker.
- Change helper behavior.
- Add a shell linter dependency.
- Change the queue table schema.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Add an output-check script mirroring the existing focused checker style.
2. Run the newest documentation negative-proof helper once and assert its stable status, restore, and PASS lines.
3. Run syntax checks, the new checker, existing focused output checkers, normal suite, queue output checker, and hook JSON smoke.
4. Create and queue the next PRD handoff.

Verification:
- `bash -n env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-output-check.sh` passes.
- `bash env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-output-check.sh` passes.
- `bash env/tests/test.sh` passes against the real queue after the checker.
- Existing focused output checks and hook JSON smoke still pass.

