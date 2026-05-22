# PRD: Latest DocDoc Coverage Output Check Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof

## Goal

Add a repeatable negative-proof helper that proves the newest documentation assertions for `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_exit_status=` fail when the exact documented bullet is temporarily changed.

## Context

The previous iteration documents the focused output checker for `env/tests/test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof.sh` and adds normal-suite assertions for its helper command, checker command, stable output fields, and checker PASS line. The repository pattern is to follow each documentation-coverage slice with a focused negative-proof helper that temporarily mutates the exact documented bullet, captures the expected normal-suite failure, restores `dev-state/queue-validation.md`, and confirms the restored normal suite passes.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A proposal describes the mutation helper and restore strategy.
3. A focused helper temporarily changes the exact `- `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_exit_status=`` bullet in `dev-state/queue-validation.md`.
4. The helper runs `bash env/tests/test.sh`, captures the expected failure label for that documentation assertion, restores `dev-state/queue-validation.md`, and confirms the restored file matches the backup.
5. The helper reruns `bash env/tests/test.sh` after restoration before reporting PASS.
6. `env/tests/test.sh` does not invoke the mutation helper.
7. Verification records helper PASS, normal-suite PASS after restore, queue negative proof PASS, and exactly one pending row for the following handoff.
8. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not change the documented helper/checker behavior.
- Do not run mutation helpers from `env/tests/test.sh`.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof`: add the focused documentation negative-proof helper, verify restore behavior, record evidence, and create the next PRD handoff.
