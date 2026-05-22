# Proposal: Latest DocDoc Coverage Output Check Documentation Coverage Documentation Negative Proof Output Check Documentation Coverage Documentation Negative Proof

## Slice

`latest-docdoc-docdoc-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof`

## Classification

Standard verification-hardening slice. It adds an opt-in documentation negative-proof helper for the newest short-name focused output checker documentation and keeps mutation helpers outside the normal structural suite.

## Plan

1. Add `env/tests/test-latest-docdoc-docdoc-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof.sh`.
2. Make the helper back up `dev-state/queue-validation.md`, temporarily replace the exact bullet:
   - `- `latest_docdoc_docdoc_output_check_doc_coverage_doc_negative_exit_status=``
3. Run `env/tests/test.sh` during the temporary mutation and require the assertion label for that documentation field.
4. Restore `dev-state/queue-validation.md`, prove it matches the backup, and rerun `env/tests/test.sh` after restore.
5. Emit stable helper fields:
   - `latest_docdoc_docdoc_output_check_doc_coverage_doc_negative_doc_exit_status`
   - `latest_docdoc_docdoc_output_check_doc_coverage_doc_negative_doc_expected_failure_match`
   - `latest_docdoc_docdoc_output_check_doc_coverage_doc_negative_doc_restored_match`
6. Verify helper syntax, helper PASS, normal-suite PASS, queue negative proof PASS, and single pending handoff.
7. Queue the next PRD for a focused output checker without implementing it in this iteration.

## Owned Files

- `env/tests/test-latest-docdoc-docdoc-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof.sh`
- `dev-state/proposal-latest-docdoc-docdoc-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof.md`
- `dev-state/evidence-latest-docdoc-docdoc-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof.md`
- `dev-state/prd-latest-docdoc-docdoc-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

## Acceptance Mapping

PRD criterion | Proposal coverage
--- | ---
Start from this PRD as single pending row | Current queue pending row is selected.
Proposal describes helper and restore | This proposal names the exact mutation and restore checks.
Helper corrupts exact bullet | Planned source and broken bullets are exact full-line replacements.
Helper captures expected failure | Planned label matches `env/tests/test.sh` assertion text.
Helper restores and reruns normal suite | Planned restore compare and post-restore `test.sh` run.
Stable fields emitted | Planned short-name `_doc_` fields are listed.
Verification and handoff recorded | Evidence and queue updates will record commands and next PRD.

## Self-Review Notes

Review focus: source bullet must include the trailing `=`, grep/awk fixed-string matching must use `--` where needed, and the helper must not be invoked from `env/tests/test.sh`.
