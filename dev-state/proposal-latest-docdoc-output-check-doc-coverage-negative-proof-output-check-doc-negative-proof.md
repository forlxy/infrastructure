# Proposal: Latest DocDoc Coverage Output Check Documentation Negative Proof

## Slice

`latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof`

## Classification

Standard verification-hardening slice. It adds a focused mutation helper for documentation assertion failure proof and updates workflow evidence/queue state.

## Acceptance Mapping

Requirement | Planned change | Verification
--- | --- | ---
Start from single pending PRD | Use `dev-state/prd-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof.md` as selected queue row | `rg -n "\\| pending \\" dev-state/work-queue.md`
Proposal documents mutation and restore | This file records the source bullet, broken bullet, and restore contract | Self-review
Focused helper mutates docs | Add `env/tests/test-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof.sh` | Focused helper PASS
Expected failure is matched | Helper requires the normal-suite label for `latest_docdoc_doc_coverage_negative_exit_status` to appear in failing output | Focused helper PASS
Docs restored before exit | Helper backs up and restores `dev-state/queue-validation.md` with a trap and explicit restore check | Focused helper PASS; normal suite PASS after restore
Normal suite does not run helper | Do not add helper invocation to `env/tests/test.sh` | Self-review; normal suite remains structural
Write next PRD | Create output-check PRD and leave it as the only pending queue row | Queue checks

## Mutation Contract

- Source bullet: ``- `latest_docdoc_doc_coverage_negative_exit_status` ``
- Broken bullet: ``- `latest_docdoc_doc_coverage_negative_status` ``
- Expected failing assertion label: `Queue validation 文档说明 latest DocDoc coverage negative proof exit status`
- Stable helper fields: `latest_docdoc_output_check_doc_negative_exit_status`, `latest_docdoc_output_check_doc_negative_expected_failure_match`, `latest_docdoc_output_check_doc_negative_restored_match`

## Owned Files

- `env/tests/test-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof.sh`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`
- `dev-state/prd-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check.md`
- This proposal and matching evidence file

## Review Notes

- The helper must restore `queue-validation.md` both through the normal success path and through the EXIT trap.
- The helper is intentionally not referenced by `env/tests/test.sh`; it is a focused expected-failure proof.

## Rollback

Remove the helper, proposal/evidence files, and queue/audit handoff row if verification exposes drift.
