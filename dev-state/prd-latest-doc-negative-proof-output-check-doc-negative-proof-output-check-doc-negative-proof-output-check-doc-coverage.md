# PRD: Latest Documentation Negative Proof Output Check Doc Negative Proof Output Check Doc Negative Proof Output Check Doc Coverage

## Goal

Document the newest short-path documentation negative-proof helper output checker and add normal-suite documentation assertions so the checker command and output contract remain visible in `dev-state/queue-validation.md`.

## Context

The previous iteration adds `env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check.sh`, a focused checker for the short-path documentation negative-proof helper. The normal suite must not run mutation helpers or focused output checkers, but it can enforce that their commands and output contracts stay documented.

The repeated canonical filename chain previously reached Windows path-length limits for some `dev-state` artifacts, so this PRD keeps the shorter `latest-doc-negative-proof-*` naming pattern.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. `dev-state/queue-validation.md` documents the helper command:
   - `bash env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh`
3. `dev-state/queue-validation.md` documents the focused output checker command:
   - `bash env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check.sh`
4. The documentation mentions:
   - `latest_doc_output_check_doc_negative_exit_status`
   - `latest_doc_output_check_doc_negative_expected_failure_match`
   - `latest_doc_output_check_doc_negative_restored_match`
5. `env/tests/test.sh` asserts that the helper, output checker, and summary fields are documented.
6. The normal suite does not run mutation helpers or focused output checkers.
7. Evidence records syntax checks, focused checker verification, normal-suite pass, path-length fallback if relevant, and queue state.
8. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not change helper or output-checker behavior.
- Do not run mutation helpers from `env/tests/test.sh`.
- Do not add a shell linter dependency.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage`: document the newest short-path helper/output checker, add normal-suite documentation assertions, verify, record evidence, and create the next PRD handoff.
