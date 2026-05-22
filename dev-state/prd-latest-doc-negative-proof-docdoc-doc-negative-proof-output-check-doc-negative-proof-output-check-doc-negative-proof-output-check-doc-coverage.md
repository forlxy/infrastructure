# PRD: Latest Documentation Negative Proof DocDoc Documentation Negative Proof Output Check Documentation Negative Proof Output Check Documentation Negative Proof Output Check Documentation Coverage

## Goal

Document the newest focused output checker, `env/tests/test-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check.sh`, and add normal-suite documentation assertions so its helper command, checker command, and stable `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_doc_*` fields remain visible.

## Context

The previous iteration added a focused output contract checker for `env/tests/test-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh`. That checker validates the helper's compact output fields and final PASS line while remaining separate from `env/tests/test.sh`.

The repository pattern is to document each focused checker in `dev-state/queue-validation.md` and add structural assertions in `env/tests/test.sh`, without causing the normal suite to execute mutation helpers or focused output checkers.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A proposal describes the documentation update and confirms focused checks remain separate from `env/tests/test.sh`.
3. `dev-state/queue-validation.md` documents:
   - `bash env/tests/test-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh`
   - `bash env/tests/test-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check.sh`
   - `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_doc_exit_status`
   - `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_doc_expected_failure_match`
   - `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_doc_restored_match`
4. `env/tests/test.sh` asserts the helper command, focused checker command, and three stable fields are documented.
5. `env/tests/test.sh` does not invoke the mutation helper or focused output checker.
6. Evidence records syntax checks, focused checker PASS, normal-suite PASS, path-length fallback if relevant, and queue state.
7. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not change helper or output-checker behavior.
- Do not run mutation helpers or focused output checkers from `env/tests/test.sh`.
- Do not add a shell linter dependency.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage`: document the newest short-path helper/output checker and add normal-suite doc assertions, verify separately, record evidence, and create the next PRD handoff.
