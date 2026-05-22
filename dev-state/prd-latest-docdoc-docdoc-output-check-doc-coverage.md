# PRD: Latest DocDoc Coverage Output Check Documentation Coverage

## Goal

Document the focused output checker for `env/tests/test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.sh` in `dev-state/queue-validation.md` and add normal-suite structural assertions for that documentation.

## Context

The previous iteration added a focused output checker that runs the newest documentation negative-proof helper and verifies its stable output fields plus final PASS line. The repository pattern is to follow each focused checker with documentation coverage in `queue-validation.md` and `env/tests/test.sh`, while keeping focused mutation helpers and output checkers opt-in.

This PRD uses a shorter filename because the fully expanded chain name exceeds the Windows path length available in this workspace.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A proposal describes the documentation additions and confirms focused scripts remain separate from `env/tests/test.sh` invocation.
3. `dev-state/queue-validation.md` documents the focused checker command.
4. `dev-state/queue-validation.md` documents the stable helper output fields:
   - `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_doc_exit_status=`
   - `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_doc_expected_failure_match=true`
   - `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_doc_restored_match=true`
5. `dev-state/queue-validation.md` documents the checker final PASS line:
   - `test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check: PASS output contract verified`
6. `env/tests/test.sh` asserts those documentation strings.
7. Verification records syntax, focused checker PASS, normal-suite PASS, queue negative proof PASS, and exactly one pending row for the following handoff.
8. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not run focused helpers or output checkers from `env/tests/test.sh`.
- Do not change the focused output checker contract.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`latest-docdoc-docdoc-output-check-doc-coverage`: document the newest focused output checker, add normal-suite documentation assertions, verify them, record evidence, and create the next PRD handoff.
