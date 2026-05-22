# Proposal: Test Script Comment Helper Structure Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Coverage

Goal: document the latest documentation negative-proof helper and output checker, then make the normal suite assert those documentation terms stay present.

Class: standard

References:
- `dev-state/prd-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-coverage.md`
- `dev-state/queue-validation.md`
- `env/tests/test.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from `dev-state/prd-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-coverage.md` as the single pending queue item.
2. `dev-state/queue-validation.md` documents `test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.sh`.
3. The documentation mentions `doc_negative_doc_doc_doc_doc_exit_status`, `doc_negative_doc_doc_doc_doc_expected_failure_match`, and `doc_negative_doc_doc_doc_doc_restored_match`.
4. The documentation mentions `test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-output-check.sh`.
5. `env/tests/test.sh` asserts the documentation includes those helper/output-check terms.
6. Evidence records syntax checks, focused output checkers, and a final passing real-queue test.
7. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `dev-state/queue-validation.md`
- `env/tests/test.sh`
- `dev-state/proposal-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-coverage.md`
- `dev-state/evidence-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-coverage.md`
- `dev-state/prd-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Change helper behavior.
- Run mutation helpers from `env/tests/test.sh`.
- Add a shell linter dependency.
- Change the queue table schema.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Add documentation for the latest helper/checker to `dev-state/queue-validation.md`.
2. Add normal-suite assertions for the latest helper name, status fields, restore field, and output-check script.
3. Use exact backticked bullet assertions for substring-prone status fields.
4. Run syntax checks, focused output checkers, normal suite, queue output checker, and hook JSON smoke.
5. Create and queue the next PRD handoff.

Verification:
- `bash -n env/tests/test.sh` passes.
- `bash env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-output-check.sh` passes.
- `bash env/tests/test.sh` passes against the real queue.
- Existing focused output checks and hook JSON smoke still pass.
