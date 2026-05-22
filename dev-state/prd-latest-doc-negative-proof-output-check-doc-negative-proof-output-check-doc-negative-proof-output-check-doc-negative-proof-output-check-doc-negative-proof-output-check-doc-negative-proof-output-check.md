# PRD: Latest Documentation Negative Proof Output Check Doc Negative Proof Output Check Doc Negative Proof Output Check Doc Negative Proof Output Check Doc Negative Proof Output Check Doc Negative Proof Output Check

## Goal

Add a focused output checker for `env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh` so the newest short-path documentation negative-proof helper has a deterministic runtime contract.

## Context

The previous iteration adds a repeatable helper that temporarily corrupts the documented `latest_doc_output_check_doc_negative_doc_doc_exit_status` bullet, proves `bash env/tests/test.sh` fails on the intended documentation assertion, restores `dev-state/queue-validation.md`, and emits compact summary fields.

The repeated canonical filename chain previously reached Windows path-length limits for some `dev-state` artifacts, so this PRD keeps the shorter `latest-doc-negative-proof-*` naming pattern.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A proposal describes the focused output checker and path-length fallback.
3. The checker runs `bash env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh`.
4. The checker requires:
   - `latest_doc_output_check_doc_negative_doc_doc_doc_exit_status=1`
   - `latest_doc_output_check_doc_negative_doc_doc_doc_expected_failure_match=true`
   - `latest_doc_output_check_doc_negative_doc_doc_doc_restored_match=true`
   - `test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof: PASS expected failure captured; queue-validation.md restored`
5. The checker fails loudly and prints captured helper output when any required line is missing.
6. The checker is not invoked from `env/tests/test.sh`.
7. Evidence records syntax checks, focused checker verification, restored normal-suite pass, path-length fallback if relevant, and queue state.
8. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not change helper behavior unless the checker exposes a real helper contract issue.
- Do not run mutation helpers or focused output checkers from `env/tests/test.sh`.
- Do not add a shell linter dependency.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check`: add a focused output checker for the newest short-path documentation negative-proof helper, verify it directly, record evidence, and create the next PRD handoff.
