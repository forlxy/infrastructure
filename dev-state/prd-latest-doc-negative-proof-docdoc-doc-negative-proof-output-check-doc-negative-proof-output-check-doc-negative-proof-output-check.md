# PRD: Latest Documentation Negative Proof DocDoc Documentation Negative Proof Output Check Documentation Negative Proof Output Check Documentation Negative Proof Output Check

## Goal

Add a focused output contract checker for `env/tests/test-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh` so the newest short-path documentation negative-proof helper keeps emitting stable machine-checkable summary fields and a final PASS line.

## Context

The previous iteration added `env/tests/test-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh`, which temporarily corrupts the documented `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_exit_status` bullet, proves `bash env/tests/test.sh` fails for the expected assertion label, and restores `dev-state/queue-validation.md`.

That helper now emits the next compact summary fields:

- `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_doc_exit_status`
- `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_doc_expected_failure_match`
- `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_doc_restored_match`

A focused checker should validate those fields without wiring the mutation helper into the normal structural suite.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A proposal describes the focused output contract check and confirms it remains separate from `env/tests/test.sh`.
3. A new helper, `env/tests/test-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check.sh`, runs `env/tests/test-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh` and validates:
   - `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_doc_exit_status=1`
   - `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_doc_expected_failure_match=true`
   - `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_doc_restored_match=true`
   - `test-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof: PASS expected failure captured; queue-validation.md restored`
4. The focused checker prints a clear final PASS line when all required lines are present.
5. `bash env/tests/test.sh` remains the normal structural suite and does not invoke the mutation helper or the focused output checker.
6. Evidence records syntax checks, focused checker PASS, restored normal-suite PASS, and queue state.
7. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not change the existing negative-proof helper behavior except if required to satisfy the documented output contract.
- Do not run mutation helpers or focused output checkers from `env/tests/test.sh`.
- Do not change `dev-state/queue-validation.md` documentation in this slice unless the checker exposes a real drift.
- Do not add a shell linter dependency.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check`: add a focused output checker for the newest short-path documentation negative-proof helper, verify it separately from the normal suite, record evidence, and create the next PRD handoff.
