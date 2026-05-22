# PRD: Latest DocDoc Output Check Documentation Coverage Negative Proof

## Goal

Add a repeatable negative-proof helper for the documentation assertions introduced by the previous iteration's latest DocDoc output-check documentation coverage slice.

## Context

The previous slice documents `env/tests/test-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check.sh` and adds normal-suite assertions for the `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_doc_*` fields.

The next iteration should prove those assertions fail for the intended reason when a required output term is temporarily removed or corrupted, then restore `dev-state/queue-validation.md`.

This PRD intentionally uses a shorter filename because the earlier canonical chain is close to Windows path-length limits.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A proposal describes the mutation target, expected failure label, restore path, and verification plan.
3. A focused helper temporarily corrupts the exact `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_doc_exit_status` documentation bullet in `dev-state/queue-validation.md`.
4. The helper runs `bash env/tests/test.sh`, requires the expected documentation assertion failure, and restores `dev-state/queue-validation.md` before exit.
5. The helper emits stable summary fields for exit status, expected failure match, and restore match.
6. Verification records helper PASS, normal-suite PASS after restore, queue negative proof PASS, and exactly one pending row for the following handoff.
7. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not change helper or output-checker behavior from the previous slice.
- Do not run mutation helpers from `env/tests/test.sh`.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`latest-docdoc-output-check-doc-coverage-negative-proof`: add the repeatable negative-proof helper for the latest DocDoc output-check documentation coverage assertions, verify restoration, record evidence, and create the next PRD handoff.
