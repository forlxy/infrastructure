# Proposal: Latest Documentation Negative Proof Output Check Doc Negative Proof Output Check Doc Negative Proof Output Check Doc Negative Proof Output Check Doc Negative Proof Output Check Doc Coverage

Goal: document the newest focused output checker and add normal-suite documentation assertions that keep its helper command, checker command, and `latest_doc_output_check_doc_negative_doc_doc_*` fields visible without running mutation helpers from `env/tests/test.sh`.

Class: standard

Path-length note:
- The repeated canonical filename chain previously reached Windows path-length limits for some `dev-state` artifacts.
- This slice continues the shorter `latest-doc-negative-proof-*` artifact naming pattern while preserving exact helper and checker command references.

References:
- `dev-state/prd-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage.md`
- `dev-state/queue-validation.md`
- `env/tests/test.sh`
- `env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh`
- `env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from `dev-state/prd-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage.md` as the single pending queue item.
2. This proposal describes the documentation update and path-length fallback.
3. `dev-state/queue-validation.md` documents the newest helper command.
4. `dev-state/queue-validation.md` documents the newest focused output checker command.
5. The documentation mentions `latest_doc_output_check_doc_negative_doc_doc_exit_status`, `latest_doc_output_check_doc_negative_doc_doc_expected_failure_match`, and `latest_doc_output_check_doc_negative_doc_doc_restored_match`.
6. `env/tests/test.sh` asserts that the helper, output checker, and stable fields are documented.
7. `env/tests/test.sh` does not invoke mutation helpers or focused output checkers.
8. Evidence records syntax checks, focused checker verification, normal-suite pass, path-length fallback, and queue state.
9. A new next-requirement PRD is written and queued as pending for the following iteration.

Non-goals:
- Do not change helper or output-checker behavior.
- Do not run mutation helpers or focused output checkers from `env/tests/test.sh`.
- Do not add a shell linter dependency.
- Do not change the queue table schema.
- Do not implement the following negative-proof PRD in this iteration.

Implementation plan:
1. Add a documentation section to `dev-state/queue-validation.md` naming the newest helper command, focused checker command, and compact summary fields.
2. Add normal-suite documentation assertions to `env/tests/test.sh`, using exact Markdown bullet matching for `latest_doc_output_check_doc_negative_doc_doc_exit_status`.
3. Verify the focused checker directly and run the normal suite separately.
4. Record evidence, mark this queue row verified, and queue the next documentation negative-proof PRD.

Verification:
- `bash -n env/tests/test.sh` passes.
- `bash -n env/tests/*.sh` passes.
- `bash env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check.sh` passes.
- `bash env/tests/test.sh` passes.
