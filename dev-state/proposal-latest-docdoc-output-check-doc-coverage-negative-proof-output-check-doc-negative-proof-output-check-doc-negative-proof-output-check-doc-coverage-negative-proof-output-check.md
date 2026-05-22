# Proposal: Latest DocDoc Coverage Output Check Documentation Negative Proof Output Check Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check

## Slice

`latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check`

## Classification

Standard verification-hardening slice. It adds one focused output-contract checker for an existing focused mutation helper; it does not alter helper mutation behavior or the normal structural suite.

## Plan

1. Add a focused Bash output checker that runs `env/tests/test-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof.sh`.
2. Assert the helper output includes `latest_docdoc_output_check_doc_negative_doc_coverage_exit_status=1`, `latest_docdoc_output_check_doc_negative_doc_coverage_expected_failure_match=true`, `latest_docdoc_output_check_doc_negative_doc_coverage_restored_match=true`, and the helper PASS line.
3. Keep the helper and checker separate from `env/tests/test.sh`; normal suite wiring is a non-goal.
4. Record evidence, mark the current queue row verified, and queue exactly one next PRD for documentation coverage of the new checker.

## Owned Files

- `env/tests/test-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check.sh`
- `dev-state/proposal-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check.md`
- `dev-state/evidence-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check.md`
- `dev-state/prd-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

## Acceptance Mapping

PRD criterion | Proposal coverage
--- | ---
Start from single pending PRD | Use the current pending row as the selected slice.
Proposal describes checker and separation | This document records checker scope and normal-suite non-wiring.
Focused checker asserts helper contract | New checker requires the three stable fields and helper PASS line.
`bash -n` passes for checker and helper | Syntax verification planned for both scripts.
Normal suite does not invoke focused scripts | No `env/tests/test.sh` change is planned; absence check planned.
Verification and handoff | Run focused checker, normal suite, queue negative proof, and pending-row check.
Write next PRD | Queue documentation coverage for the new checker as the only pending row.

## Self-Review Notes

Review focus: exact expected output strings, useful failure diagnostics that print helper output, no changes to helper mutation semantics, and no normal-suite invocation of focused scripts.
