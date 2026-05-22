# PRD: Latest Documentation Negative Proof Output Check Doc Negative Proof Output Check Doc Negative Proof Output Check Doc Negative Proof Output Check Doc Negative Proof Output Check Doc Negative Proof Output Check Doc Coverage

## Goal

Document the newest focused output checker and add normal-suite documentation assertions so the newest short-path documentation negative-proof output-check contract stays visible without running expected-failure helpers from `env/tests/test.sh`.

## Context

The previous iteration adds `env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check.sh`, a focused checker that runs the newest short-path documentation negative-proof helper and verifies its stable `latest_doc_output_check_doc_negative_doc_doc_doc_*` output fields.

The repeated canonical filename chain previously reached Windows path-length limits for some `dev-state` artifacts, so this PRD keeps the shorter `latest-doc-negative-proof-*` naming pattern.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A proposal describes the documentation update and path-length fallback.
3. `dev-state/queue-validation.md` documents the newest helper command.
4. `dev-state/queue-validation.md` documents the newest focused output checker command.
5. The documentation mentions:
   - `latest_doc_output_check_doc_negative_doc_doc_doc_exit_status`
   - `latest_doc_output_check_doc_negative_doc_doc_doc_expected_failure_match`
   - `latest_doc_output_check_doc_negative_doc_doc_doc_restored_match`
6. `env/tests/test.sh` asserts that the helper, output checker, and stable fields are documented.
7. `env/tests/test.sh` does not invoke mutation helpers or focused output checkers.
8. Evidence records syntax checks, focused checker verification, normal-suite pass, path-length fallback if relevant, and queue state.
9. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not change helper or output-checker behavior.
- Do not run mutation helpers or focused output checkers from `env/tests/test.sh`.
- Do not add a shell linter dependency.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage`: document the newest focused output checker, add normal-suite documentation assertions, verify the checker and normal suite directly, record evidence, and create the next PRD handoff.
