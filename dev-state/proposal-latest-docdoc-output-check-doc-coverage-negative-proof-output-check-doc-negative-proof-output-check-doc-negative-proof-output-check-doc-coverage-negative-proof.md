# Proposal: Latest DocDoc Coverage Output Check Documentation Negative Proof Output Check Documentation Negative Proof Output Check Documentation Coverage Negative Proof

## Slice

`latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof`

## Classification

Standard verification-hardening slice. It adds one focused mutation helper and workflow evidence, without changing normal-suite behavior or queue schema.

## Plan

1. Add a focused Bash helper that backs up `dev-state/queue-validation.md`, mutates the exact `latest_docdoc_output_check_doc_negative_doc_exit_status` documentation bullet, runs `bash env/tests/test.sh`, captures the expected assertion failure, and restores the documentation on exit.
2. Make the helper emit stable summary fields for negative status, expected-failure match, and restore match, then run the restored normal suite before reporting PASS.
3. Keep `env/tests/test.sh` from invoking this mutation helper; the normal suite remains structural and documentation-only for focused helper contracts.
4. Record evidence, mark the current queue row verified, and queue exactly one next PRD for an output-contract checker for this new helper.

## Owned Files

- `env/tests/test-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof.sh`
- `dev-state/proposal-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof.md`
- `dev-state/evidence-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof.md`
- `dev-state/prd-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

## Acceptance Mapping

PRD criterion | Proposal coverage
--- | ---
Start from single pending PRD | Use the current pending row as the selected slice.
Proposal and restore strategy | This document records backup, mutation, expected-failure capture, restore, and restored-suite check.
Focused helper mutates exact bullet | Helper targets `- `latest_docdoc_output_check_doc_negative_doc_exit_status`` exactly.
Restored normal suite passes | Helper runs `bash env/tests/test.sh` after restoring the doc.
Helper not invoked by normal suite | No `env/tests/test.sh` changes are planned.
Verification and handoff | Run syntax, helper, normal suite, queue negative proof, pending-row check, and sync evidence.
Write next PRD | Queue focused output-check PRD as the only pending row.

## Self-Review Notes

Review focus: trap-based restore must run on every exit path, the expected-failure label must match the normal-suite assertion for the exact field, and the helper must remain outside `env/tests/test.sh`.
