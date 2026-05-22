# PRD: Latest Documentation Negative Proof DocDoc Documentation Negative Proof Output Check Documentation Negative Proof Output Check Documentation Negative Proof

## Goal

Add a repeatable negative-proof helper that proves `env/tests/test.sh` fails when the newly documented `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_exit_status` bullet is missing or corrupted in `dev-state/queue-validation.md`, while restoring the documentation afterward.

## Context

The previous iteration documented `env/tests/test-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof-output-check.sh` and added normal-suite assertions for its helper command, checker command, and stable summary fields.

The next helper should preserve the repository pattern: mutate a temporary copy of the real documentation, run `bash env/tests/test.sh`, require the expected documentation assertion failure, restore `dev-state/queue-validation.md`, and emit compact machine-checkable output fields for a later focused output checker.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A proposal describes the documentation negative proof and its restore behavior.
3. A new helper, `env/tests/test-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh`, temporarily corrupts the exact documented bullet:
   - `- \`latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_exit_status\``
4. The helper runs `bash env/tests/test.sh` against the mutated real documentation and requires the expected assertion label for the newest documented exit-status field.
5. The helper restores `dev-state/queue-validation.md` before exit and emits stable summary fields:
   - `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_doc_exit_status`
   - `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_doc_expected_failure_match`
   - `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_doc_restored_match`
6. `bash env/tests/test.sh` remains the normal structural suite and does not invoke the mutation helper.
7. Evidence records syntax checks, helper PASS, restored normal-suite PASS, and queue state.
8. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not change the documentation assertion contract except if the negative proof exposes a real mismatch.
- Do not run mutation helpers from `env/tests/test.sh`.
- Do not add a shell linter dependency.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof`: add the repeatable documentation negative-proof helper for the newest focused checker documentation, verify restoration, record evidence, and create the next PRD handoff.
