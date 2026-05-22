# PRD: Latest DocDoc Coverage Output Check Documentation Negative Proof Output Check Documentation Negative Proof Output Check Documentation Coverage Negative Proof

## Goal

Add a repeatable negative-proof helper that proves `env/tests/test.sh` fails when the documentation for `latest_docdoc_output_check_doc_negative_doc_exit_status` is temporarily removed from `dev-state/queue-validation.md`, then restores the documentation.

## Context

The previous iteration documents `env/tests/test-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check.sh` and adds normal-suite assertions for its command names and stable output fields. The next hardening step should prove those new documentation assertions fail for the intended drift and restore the file afterward.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A proposal describes the negative-proof helper and restore strategy.
3. A focused helper temporarily removes or corrupts the exact `latest_docdoc_output_check_doc_negative_doc_exit_status` documentation bullet, runs `bash env/tests/test.sh`, captures the expected failure, and restores `dev-state/queue-validation.md`.
4. The helper verifies the restored normal suite passes after mutation cleanup.
5. The helper is not invoked from `env/tests/test.sh`.
6. Verification records helper PASS, normal-suite PASS, queue negative proof PASS, and exactly one pending row for the following handoff.
7. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not change the documented focused checker behavior.
- Do not run the mutation helper from the normal structural suite.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof`: add the repeatable documentation negative-proof helper, verify restore behavior, record evidence, and create the next PRD handoff.
