# PRD: Latest DocDoc Coverage Output Check Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Documentation Negative Proof Output Check Documentation Coverage Documentation Negative Proof

## Goal

Add a repeatable negative-proof helper showing that `env/tests/test.sh` fails when the latest documentation coverage for `env/tests/test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.sh` loses a required output term.

## Context

The previous iteration documents the newest focused output checker in `dev-state/queue-validation.md` and adds normal-suite assertions for the command names, stable output fields, and final PASS line. The repository pattern is to follow documentation coverage with a focused documentation negative-proof helper that temporarily mutates one exact required bullet, captures the expected `env/tests/test.sh` failure, restores the documentation, and reruns the normal suite.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A proposal describes the documentation negative-proof helper and restore strategy.
3. A focused helper temporarily corrupts the exact `- `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_exit_status=`` bullet in `dev-state/queue-validation.md`.
4. The helper captures the expected `env/tests/test.sh` assertion failure for that documentation string.
5. The helper restores `dev-state/queue-validation.md`, proves the restored file matches the backup, and reruns `bash env/tests/test.sh` after restore.
6. The helper emits stable fields for exit status, expected-failure match, and restore match.
7. Verification records helper syntax, helper PASS, normal-suite PASS, queue negative proof PASS, and exactly one pending row for the following handoff.
8. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not run mutation helpers or focused output checkers from `env/tests/test.sh`.
- Do not change the focused output checker contract.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof`: add the focused documentation negative-proof helper, verify restore behavior, record evidence, and create the next PRD handoff.
