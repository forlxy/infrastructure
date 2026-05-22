# Proposal: Test Script Comment Helper Structure Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Coverage

Goal: document the latest documentation negative-proof helper and focused output checker, then add normal-suite assertions that keep those docs in sync.

Class: standard

References:
- `dev-state/prd-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-coverage.md`
- `dev-state/queue-validation.md`
- `env/tests/test.sh`
- `env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.sh`
- `env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-output-check.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from `dev-state/prd-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-coverage.md` as the single pending queue item.
2. `dev-state/queue-validation.md` documents the newest helper.
3. The documentation mentions `doc_negative_doc_doc_doc_doc_doc_doc_exit_status`, `doc_negative_doc_doc_doc_doc_doc_doc_expected_failure_match`, and `doc_negative_doc_doc_doc_doc_doc_doc_restored_match`.
4. The documentation mentions the newest focused output checker.
5. `env/tests/test.sh` asserts the helper, output checker, and summary fields are documented.
6. Evidence records syntax checks, focused output checkers, and a final passing real-queue test.
7. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `dev-state/queue-validation.md`
- `env/tests/test.sh`
- `dev-state/proposal-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-coverage.md`
- `dev-state/evidence-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-coverage.md`
- `dev-state/prd-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Change helper behavior.
- Run mutation helpers from `env/tests/test.sh`.
- Add a shell linter dependency.
- Change the queue table schema.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Append the newest helper/checker documentation to `dev-state/queue-validation.md`.
2. Add normal-suite doc assertions in `env/tests/test.sh`, using exact bullet matching for the exit-status field.
3. Run syntax checks, focused output checkers, and the broad normal suite.
4. Create and queue the next negative-proof PRD handoff.

Verification:
- `bash -n env/tests/test.sh` passes.
- `bash -n env/tests/*.sh` passes.
- `bash env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-output-check.sh` passes.
- `bash env/tests/test.sh` passes with the real queue.
