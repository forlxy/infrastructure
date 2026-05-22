# Proposal: Latest DocDoc Coverage Output Check Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Documentation Negative Proof

## Slice

`latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof`

## Classification

Standard verification-hardening slice. It adds one focused documentation negative-proof helper and workflow evidence, without changing normal-suite runtime invocation, the focused output checker contract, or the queue schema.

## Plan

1. Add a focused Bash helper that backs up `dev-state/queue-validation.md`, mutates the exact `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_exit_status=` documentation bullet, runs `bash env/tests/test.sh`, captures the expected assertion failure, and restores the documentation on exit.
2. Make the helper emit stable summary fields for negative status, expected-failure match, and restore match.
3. Rerun the restored normal suite before reporting PASS.
4. Keep `env/tests/test.sh` from invoking this mutation helper.
5. Record evidence, mark the current queue row verified, and queue exactly one next PRD for an output-contract checker for this new helper.

## Owned Files

- `env/tests/test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof.sh`
- `dev-state/proposal-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof.md`
- `dev-state/evidence-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof.md`
- `dev-state/prd-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

## Acceptance Mapping

PRD criterion | Proposal coverage
--- | ---
Start from single pending PRD | Use the current pending row as the selected slice.
Proposal and restore strategy | This document records backup, mutation, expected-failure capture, restore, restored-suite check, and handoff.
Focused helper mutates exact bullet | Helper targets `- `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_exit_status=`` exactly.
Expected assertion failure captured | Helper matches the specific `env/tests/test.sh` assertion label for that bullet.
Restored normal suite passes | Helper runs `bash env/tests/test.sh` after restoring the doc.
Stable helper output fields | Helper emits status, expected-failure, and restore summary fields.
Verification and handoff | Run syntax, helper, normal suite, queue negative proof, pending-row check, and sync evidence.
Write next PRD | Queue focused output-check PRD as the only pending row.

## Self-Review Notes

Review focus: trap-based restore must run on every exit path, the broken bullet must not accidentally match another assertion, and nested `bash` calls must use Git Bash during verification because default Windows `bash.exe` currently points to unavailable WSL.
