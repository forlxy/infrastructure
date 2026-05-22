# Proposal: Test Script Comment Helper Structure Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Negative Proof Doc Coverage

Goal: document the newest focused output checker and add normal-suite assertions that keep its helper command, checker command, and summary fields visible without running the expected-failure helper from `env/tests/test.sh`.

Class: standard

References:
- `dev-state/prd-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-coverage.md`
- `dev-state/queue-validation.md`
- `env/tests/test.sh`
- `env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.sh`
- `env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-output-check.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from `dev-state/prd-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-coverage.md` as the single pending queue item.
2. `dev-state/queue-validation.md` documents the newest helper command.
3. `dev-state/queue-validation.md` documents the newest output checker command.
4. The documentation mentions `doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_exit_status`, `doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_expected_failure_match`, and `doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_restored_match`.
5. `env/tests/test.sh` asserts the helper, output checker, and summary fields are documented.
6. The exit-status assertion uses exact Markdown bullet matching.
7. `env/tests/test.sh` does not run mutation helpers or focused output checkers.
8. Evidence records syntax checks, focused checker verification, normal-suite pass, and queue state.
9. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `dev-state/queue-validation.md`
- `env/tests/test.sh`
- `dev-state/proposal-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-coverage.md`
- `dev-state/evidence-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-coverage.md`
- `dev-state/prd-test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Change helper or output-checker behavior.
- Run mutation helpers from `env/tests/test.sh`.
- Add a shell linter dependency.
- Change the queue table schema.
- Implement the following iteration's negative-proof PRD in this iteration.

Implementation plan:
1. Append documentation for the newest helper, output checker, and summary fields to `dev-state/queue-validation.md`.
2. Add normal-suite doc assertions in `env/tests/test.sh`, using exact Markdown bullet matching for the new exit-status field.
3. Run the focused output checker directly and the normal suite separately.
4. Record evidence, mark this queue row verified, and queue the next negative-proof PRD.

Verification:
- `bash -n env/tests/test.sh` passes.
- `bash -n env/tests/*.sh` passes.
- `bash env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-output-check.sh` passes.
- `bash env/tests/test.sh` passes.
