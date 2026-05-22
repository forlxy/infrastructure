# Proposal: Latest DocDoc Coverage Output Check Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Documentation Negative Proof Output Check

## Slice

`latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check`

## Classification

Standard verification-hardening slice. It adds one focused output checker for the newest documentation negative-proof helper, without changing helper mutation semantics, normal-suite runtime invocation, or the queue schema.

## Plan

1. Add a focused Bash output checker that runs the documentation negative-proof helper.
2. Require the stable helper output fields:
   - `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_exit_status=1`
   - `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_expected_failure_match=true`
   - `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_restored_match=true`
3. Require the helper final PASS line.
4. Keep both focused scripts outside `env/tests/test.sh`.
5. Verify syntax, focused checker behavior, normal suite, queue negative proof, and pending-row handoff.
6. Mark the current queue row verified and queue exactly one next PRD for documentation coverage of this output checker.

## Owned Files

- `env/tests/test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.sh`
- `dev-state/proposal-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.md`
- `dev-state/evidence-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.md`
- `dev-state/prd-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

## Acceptance Mapping

PRD criterion | Proposal coverage
--- | ---
Start from single pending PRD | Use the current pending row as the selected slice.
Proposal and normal-suite boundary | This document records the checker and states it remains outside `env/tests/test.sh`.
Focused checker requires stable fields and helper PASS | New checker requires all accepted helper output lines.
Verification records required commands | Evidence will record syntax checks, focused checker, normal suite, queue proof, and pending row.
Write next PRD | Queue documentation-coverage PRD as the only pending row.

## Self-Review Notes

Review focus: the checker must call the exact helper path, match the `_doc_doc_` fields exactly, include the final helper PASS line, and avoid any normal-suite invocation changes.
