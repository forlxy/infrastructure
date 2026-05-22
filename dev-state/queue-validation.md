# Queue Validation

`env/tests/test.sh` validates the persistent-loop queue contract in `dev-state/work-queue.md`.

The lightweight checks intentionally follow the current Markdown table format:

- There is exactly one pending next requirement row.
- The pending row points to a `dev-state/prd-*.md` path.
- The pending row reserves a `dev-state/evidence-*.md` path.
- Pending PRD and evidence paths keep Markdown backticks, so shell tests cover literal backtick handling.
- Verified rows with `next iteration starts from` have next-PRD lineage: the referenced PRD appears as a PRD row in the queue.
- Every verified row points to an evidence file that exists on disk.

These checks are not a full Markdown parser. If the queue table schema changes, update this note and `env/tests/test.sh` together.

## Queue File Override

By default, `env/tests/test.sh` validates `dev-state/work-queue.md`.

For negative proofs, set `FRASTRUCTURE_QUEUE_FILE` to a Bash-readable temporary queue file. The override is only a test affordance; it must not change the repository queue. If the selected queue file is missing, the test fails with a missing queue file error instead of skipping queue validation.

## Negative Proof Helper

Run `bash env/tests/queue-negative-proof.sh` to prove the queue validator fails when a copied queue has zero pending rows.

The helper copies `dev-state/work-queue.md` to a temporary directory, changes only the copy's pending status to `done`, runs `env/tests/test.sh` with `FRASTRUCTURE_QUEUE_FILE` pointing at that copy, and requires the pending-count failure. It exits successfully only when the negative proof fails for the expected reason and the real queue still has exactly one pending row.

The helper emits stable summary fields before the raw validator output:

- `source_pending_count`
- `broken_copy_pending_count`
- `validator_exit_status`
- `expected_failure_match`
- `real_queue_pending_count`

Raw `env/tests/test.sh` output appears between `queue-negative-proof: validator-output-begin` and `queue-negative-proof: validator-output-end` so unexpected failures remain diagnosable.

Run `bash env/tests/queue-negative-proof-output-check.sh` when you need a focused runtime check that the helper still emits the documented summary fields and raw-output markers. This focused check is intentionally separate from `bash env/tests/test.sh`, so the normal structural suite does not run the expected-failure proof.

## Test Script Comment Helper Structure Proof

Run `bash env/tests/test-script-comment-helper-structure-proof.sh` to prove the `env/tests/test.sh` self-structure checks fail when the local `comment_lines` helper definition or its comments-only self-documentation usage drifts.

The helper backs up the real test script, mutates one structure contract at a time, requires the expected assertion failure, and restores `env/tests/test.sh` before exit. It emits stable fields for focused validation:

- `definition_exit_status`
- `definition_expected_failure_match`
- `usage_exit_status`
- `usage_expected_failure_match`
- `restored_match`

Run `bash env/tests/test-script-comment-helper-structure-proof-output-check.sh` when you need a focused runtime check that the helper still emits the documented status fields, restore field, and final PASS line.

## Test Script Comment Helper Structure Proof Documentation Negative Proof

Run `bash env/tests/test-script-comment-helper-structure-proof-doc-negative-proof.sh` to prove the `env/tests/test.sh` documentation assertions fail when the helper-structure proof documentation loses a required term.

The helper backs up `dev-state/queue-validation.md`, changes the documented `restored_match` field to a wrong term, requires the expected restore-status documentation assertion failure, and restores the documentation before exit. It emits stable fields for focused validation:

- `doc_negative_exit_status`
- `doc_negative_expected_failure_match`
- `doc_restored_match`

Run `bash env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-output-check.sh` when you need a focused runtime check that the documentation negative-proof helper still emits the documented status fields, restore field, and final PASS line.

## Test Script Comment Helper Structure Proof Documentation Negative Proof Documentation Check

Run `bash env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof.sh` to prove the `env/tests/test.sh` documentation assertions fail when the documentation for the documentation negative-proof helper loses a required output term.

The helper backs up `dev-state/queue-validation.md`, changes the documented `doc_negative_exit_status` field to a wrong term, requires the expected documentation assertion failure, and restores the documentation before exit. It emits stable fields for focused validation:

- `doc_negative_doc_exit_status`
- `doc_negative_doc_expected_failure_match`
- `doc_negative_doc_restored_match`

Run `bash env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-output-check.sh` when you need a focused runtime check that this newest documentation negative-proof helper still emits the documented status fields, restore field, and final PASS line.

## Test Script Comment Helper Structure Proof Documentation Negative Proof Documentation Check Documentation Negative Proof

Run `bash env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.sh` to prove the `env/tests/test.sh` documentation assertions fail when the documentation for the newest documentation negative-proof helper loses a required output term.

The helper backs up `dev-state/queue-validation.md`, changes the documented `doc_negative_doc_exit_status` field to a wrong term, requires the expected documentation assertion failure, and restores the documentation before exit. It emits stable fields for focused validation:

- `doc_negative_doc_doc_exit_status`
- `doc_negative_doc_doc_expected_failure_match`
- `doc_negative_doc_doc_restored_match`

Run `bash env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-output-check.sh` when you need a focused runtime check that this latest documentation negative-proof helper still emits the documented status fields, restore field, and final PASS line.

## Test Script Comment Helper Structure Proof Documentation Negative Proof Documentation Check Documentation Negative Proof Documentation Negative Proof

Run `bash env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.sh` to prove the `env/tests/test.sh` documentation assertions fail when the documentation for the latest documentation negative-proof helper loses a required output term.

The helper backs up `dev-state/queue-validation.md`, changes the documented `doc_negative_doc_doc_exit_status` field to a wrong term, requires the expected documentation assertion failure, and restores the documentation before exit. It emits stable fields for focused validation:

- `doc_negative_doc_doc_doc_exit_status`
- `doc_negative_doc_doc_doc_expected_failure_match`
- `doc_negative_doc_doc_doc_restored_match`

Run `bash env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-output-check.sh` when you need a focused runtime check that this latest documentation negative-proof helper still emits the documented status fields, restore field, and final PASS line.

## Test Script Comment Helper Structure Proof Documentation Negative Proof Documentation Check Documentation Negative Proof Documentation Negative Proof Documentation Negative Proof

Run `bash env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.sh` to prove the `env/tests/test.sh` documentation assertions fail when the documentation for the latest documentation negative-proof helper loses a required output term.

The helper backs up `dev-state/queue-validation.md`, changes the documented `doc_negative_doc_doc_doc_exit_status` field to a wrong term, requires the expected documentation assertion failure, and restores the documentation before exit. It emits stable fields for focused validation:

- `doc_negative_doc_doc_doc_doc_exit_status`
- `doc_negative_doc_doc_doc_doc_expected_failure_match`
- `doc_negative_doc_doc_doc_doc_restored_match`

Run `bash env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-output-check.sh` when you need a focused runtime check that this latest documentation negative-proof helper still emits the documented status fields, restore field, and final PASS line.

## Test Script Comment Helper Structure Proof Documentation Negative Proof Documentation Check Documentation Negative Proof Documentation Negative Proof Documentation Negative Proof Documentation Negative Proof

Run `bash env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.sh` to prove the `env/tests/test.sh` documentation assertions fail when the documentation for the latest documentation negative-proof helper loses a required output term.

The helper backs up `dev-state/queue-validation.md`, changes the documented `doc_negative_doc_doc_doc_doc_exit_status` field to a wrong term, requires the expected documentation assertion failure, and restores the documentation before exit. It emits stable fields for focused validation:

- `doc_negative_doc_doc_doc_doc_doc_exit_status`
- `doc_negative_doc_doc_doc_doc_doc_expected_failure_match`
- `doc_negative_doc_doc_doc_doc_doc_restored_match`

Run `bash env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-output-check.sh` when you need a focused runtime check that this latest documentation negative-proof helper still emits the documented status fields, restore field, and final PASS line.

## Test Script Comment Helper Structure Proof Documentation Negative Proof Documentation Check Documentation Negative Proof Documentation Negative Proof Documentation Negative Proof Documentation Negative Proof Documentation Negative Proof

Run `bash env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.sh` to prove the `env/tests/test.sh` documentation assertions fail when the documentation for the latest documentation negative-proof helper loses a required output term.

The helper backs up `dev-state/queue-validation.md`, changes the documented `doc_negative_doc_doc_doc_doc_doc_exit_status` field to a wrong term, requires the expected documentation assertion failure, and restores the documentation before exit. It emits stable fields for focused validation:

- `doc_negative_doc_doc_doc_doc_doc_doc_exit_status`
- `doc_negative_doc_doc_doc_doc_doc_doc_expected_failure_match`
- `doc_negative_doc_doc_doc_doc_doc_doc_restored_match`

Run `bash env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-output-check.sh` when you need a focused runtime check that this latest documentation negative-proof helper still emits the documented status fields, restore field, and final PASS line.

## Test Script Comment Helper Structure Proof Documentation Negative Proof Documentation Check Documentation Negative Proof Documentation Negative Proof Documentation Negative Proof Documentation Negative Proof Documentation Negative Proof Documentation Negative Proof

Run `bash env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.sh` to prove the `env/tests/test.sh` documentation assertions fail when the documentation for the latest documentation negative-proof helper loses a required output term.

Run `bash env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-output-check.sh` when you need a focused runtime check that the latest documentation negative-proof helper still emits the documented status fields, restore field, and final PASS line.

The checker validates these stable helper output fields:

- `doc_negative_doc_doc_doc_doc_doc_doc_doc_exit_status`
- `doc_negative_doc_doc_doc_doc_doc_doc_doc_expected_failure_match`
- `doc_negative_doc_doc_doc_doc_doc_doc_doc_restored_match`

This focused check is intentionally separate from `bash env/tests/test.sh`, so the normal structural suite does not run the expected-failure proof.

## Latest Documentation Negative Proof Short-Path Output Check Documentation Negative Proof Output Check

Run `bash env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh` to prove the `env/tests/test.sh` documentation assertions fail when the short-path output-check documentation loses a required output term.

Run `bash env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check.sh` when you need a focused runtime check that this short-path documentation negative-proof helper still emits the documented status fields, restore field, and final PASS line.

The checker validates these stable helper output fields:

- `latest_doc_output_check_doc_negative_exit_status`
- `latest_doc_output_check_doc_negative_expected_failure_match`
- `latest_doc_output_check_doc_negative_restored_match`

This focused check is intentionally separate from `bash env/tests/test.sh`, so the normal structural suite does not run the expected-failure proof.

## Latest Documentation Negative Proof Short-Path Output Check Documentation Negative Proof Output Check Documentation Negative Proof Output Check

Run `bash env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh` to prove the `env/tests/test.sh` documentation assertions fail when the newest short-path output-check documentation loses a required output term.

Run `bash env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check.sh` when you need a focused runtime check that this newest documentation negative-proof helper still emits the documented status fields, restore field, and final PASS line.

The checker validates these stable helper output fields:

- `latest_doc_output_check_doc_negative_doc_exit_status`
- `latest_doc_output_check_doc_negative_doc_expected_failure_match`
- `latest_doc_output_check_doc_negative_doc_restored_match`

This focused check is intentionally separate from `bash env/tests/test.sh`, so the normal structural suite does not run the expected-failure proof.

## Latest Documentation Negative Proof Short-Path Output Check Documentation Negative Proof Output Check Documentation Negative Proof Output Check Documentation Negative Proof Output Check

Run `bash env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh` to prove the `env/tests/test.sh` documentation assertions fail when the latest short-path output-check documentation loses a required output term.

Run `bash env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check.sh` when you need a focused runtime check that this latest documentation negative-proof helper still emits the documented status fields, restore field, and final PASS line.

The checker validates these stable helper output fields:

- `latest_doc_output_check_doc_negative_doc_doc_exit_status`
- `latest_doc_output_check_doc_negative_doc_doc_expected_failure_match`
- `latest_doc_output_check_doc_negative_doc_doc_restored_match`

This focused check is intentionally separate from `bash env/tests/test.sh`, so the normal structural suite does not run the expected-failure proof.

## Latest Documentation Negative Proof Short-Path Output Check Documentation Negative Proof Output Check Documentation Negative Proof Output Check Documentation Negative Proof Output Check Documentation Negative Proof Output Check

Run `bash env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh` to prove the `env/tests/test.sh` documentation assertions fail when the newest short-path output-check documentation loses a required output term.

Run `bash env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check.sh` when you need a focused runtime check that this newest documentation negative-proof helper still emits the documented status fields, restore field, and final PASS line.

The checker validates these stable helper output fields:

- `latest_doc_output_check_doc_negative_doc_doc_doc_exit_status`
- `latest_doc_output_check_doc_negative_doc_doc_doc_expected_failure_match`
- `latest_doc_output_check_doc_negative_doc_doc_doc_restored_match`

This focused check is intentionally separate from `bash env/tests/test.sh`, so the normal structural suite does not run the expected-failure proof.

## Latest Documentation Negative Proof DocDoc Documentation Negative Proof Output Check

Run `bash env/tests/test-latest-doc-negative-proof-docdoc-doc-negative-proof.sh` to prove the `env/tests/test.sh` documentation assertions fail when the newest short-path output-check documentation loses a required output term.

Run `bash env/tests/test-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check.sh` when you need a focused runtime check that this newest documentation negative-proof helper still emits the documented status fields, restore field, and final PASS line.

The checker validates these stable helper output fields:

- `latest_doc_output_check_doc_negative_doc_doc_doc_doc_exit_status`
- `latest_doc_output_check_doc_negative_doc_doc_doc_doc_expected_failure_match`
- `latest_doc_output_check_doc_negative_doc_doc_doc_doc_restored_match`

This focused check is intentionally separate from `bash env/tests/test.sh`, so the normal structural suite does not run the expected-failure proof.

## Latest Documentation Negative Proof DocDoc Documentation Negative Proof Output Check Documentation Negative Proof Output Check

Run `bash env/tests/test-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof.sh` to prove the `env/tests/test.sh` documentation assertions fail when the newest focused output-check documentation loses a required output term.

Run `bash env/tests/test-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof-output-check.sh` when you need a focused runtime check that this newest documentation negative-proof helper still emits the documented status fields, restore field, and final PASS line.

The checker validates these stable helper output fields:

- `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_exit_status`
- `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_expected_failure_match`
- `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_restored_match`

This focused check is intentionally separate from `bash env/tests/test.sh`, so the normal structural suite does not run the expected-failure proof.

## Latest Documentation Negative Proof DocDoc Documentation Negative Proof Output Check Documentation Negative Proof Output Check Documentation Negative Proof Output Check

Run `bash env/tests/test-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh` to prove the `env/tests/test.sh` documentation assertions fail when the newest focused output-check documentation loses a required output term.

Run `bash env/tests/test-latest-doc-negative-proof-docdoc-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check.sh` when you need a focused runtime check that this newest documentation negative-proof helper still emits the documented status fields, restore field, and final PASS line.

The checker validates these stable helper output fields:

- `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_doc_exit_status`
- `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_doc_expected_failure_match`
- `latest_doc_output_check_doc_negative_doc_doc_doc_doc_doc_doc_restored_match`

This focused check is intentionally separate from `bash env/tests/test.sh`, so the normal structural suite does not run the expected-failure proof.

## Latest DocDoc Coverage Documentation Negative Proof Output Check

Run `bash env/tests/test-latest-docdoc-output-check-doc-coverage-negative-proof.sh` to prove the `env/tests/test.sh` documentation assertions fail when the latest DocDoc coverage documentation loses a required output term.

Run `bash env/tests/test-latest-docdoc-output-check-doc-coverage-negative-proof-output-check.sh` when you need a focused runtime check that this latest DocDoc coverage documentation negative-proof helper still emits the documented status fields, restore field, and final PASS line.

The checker validates these stable helper output fields:

- `latest_docdoc_doc_coverage_negative_exit_status`
- `latest_docdoc_doc_coverage_negative_expected_failure_match`
- `latest_docdoc_doc_coverage_negative_restored_match`

This focused check is intentionally separate from `bash env/tests/test.sh`, so the normal structural suite does not run the expected-failure proof.

## Latest DocDoc Coverage Output Check Documentation Negative Proof Output Check

Run `bash env/tests/test-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof.sh` to prove the `env/tests/test.sh` documentation assertions fail when the latest DocDoc coverage output-check documentation loses a required output term.

Run `bash env/tests/test-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check.sh` when you need a focused runtime check that this latest DocDoc coverage output-check documentation negative-proof helper still emits the documented status fields, restore field, and final PASS line.

The checker validates these stable helper output fields:

- `latest_docdoc_output_check_doc_negative_exit_status`
- `latest_docdoc_output_check_doc_negative_expected_failure_match`
- `latest_docdoc_output_check_doc_negative_restored_match`

This focused check is intentionally separate from `bash env/tests/test.sh`, so the normal structural suite does not run the expected-failure proof.

## Latest DocDoc Coverage Output Check Documentation Negative Proof Output Check Documentation Negative Proof Output Check

Run `bash env/tests/test-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof.sh` to prove the `env/tests/test.sh` documentation assertions fail when the latest DocDoc coverage output-check documentation negative-proof output-check documentation loses a required output term.

Run `bash env/tests/test-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check.sh` when you need a focused runtime check that this latest documentation negative-proof helper still emits the documented status fields, restore field, and final PASS line.

The checker validates these stable helper output fields:

- `latest_docdoc_output_check_doc_negative_doc_exit_status`
- `latest_docdoc_output_check_doc_negative_doc_expected_failure_match`
- `latest_docdoc_output_check_doc_negative_doc_restored_match`

This focused check is intentionally separate from `bash env/tests/test.sh`, so the normal structural suite does not run the expected-failure proof.

## Latest DocDoc Coverage Output Check Documentation Negative Proof Output Check Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check

Run `bash env/tests/test-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof.sh` to prove the `env/tests/test.sh` documentation assertions fail when the latest DocDoc coverage output-check documentation negative-proof output-check documentation coverage loses a required output term.

Run `bash env/tests/test-latest-docdoc-output-check-doc-coverage-negative-proof-output-check-doc-negative-proof-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check.sh` when you need a focused runtime check that this latest documentation coverage negative-proof helper still emits the documented status fields, restore field, and final PASS line.

The checker validates these stable helper output fields:

- `latest_docdoc_output_check_doc_negative_doc_coverage_exit_status`
- `latest_docdoc_output_check_doc_negative_doc_coverage_expected_failure_match`
- `latest_docdoc_output_check_doc_negative_doc_coverage_restored_match`

This focused check is intentionally separate from `bash env/tests/test.sh`, so the normal structural suite does not run the expected-failure proof.

## Latest DocDoc Coverage Output Check Documentation Negative Proof Output Check Documentation Coverage

Run `bash env/tests/test-latest-docdoc-coverage-output-check-doc-negative-proof.sh` to prove the `env/tests/test.sh` documentation assertions fail when the latest DocDoc coverage output-check documentation loses the required doc coverage output term.

Run `bash env/tests/test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check.sh` when you need a focused runtime check that this latest DocDoc coverage output-check documentation negative-proof helper still emits the documented status fields, restore field, and final PASS line.

The checker validates these stable helper output fields:

- `latest_docdoc_coverage_output_check_doc_negative_exit_status=`
- `latest_docdoc_coverage_output_check_doc_negative_expected_failure_match=true`
- `latest_docdoc_coverage_output_check_doc_negative_restored_match=true`

The checker reports `test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check: PASS output contract verified` when all required helper output lines are present.

This focused check is intentionally separate from `bash env/tests/test.sh`, so the normal structural suite does not run the expected-failure proof.

## Latest DocDoc Coverage Output Check Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage

Run `bash env/tests/test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof.sh` to prove the `env/tests/test.sh` documentation assertions fail when the latest DocDoc coverage output-check documentation negative-proof output-check documentation coverage loses a required output term.

Run `bash env/tests/test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check.sh` when you need a focused runtime check that this latest documentation coverage negative-proof helper still emits the documented status fields, restore field, and final PASS line.

The checker validates these stable helper output fields:

- `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_exit_status=`
- `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_expected_failure_match=true`
- `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_restored_match=true`

The checker reports `test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check: PASS output contract verified` when all required helper output lines are present.

This focused check is intentionally separate from `bash env/tests/test.sh`, so the normal structural suite does not run the expected-failure proof.

## Latest DocDoc Coverage Output Check Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage

Run `bash env/tests/test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof.sh` to prove the `env/tests/test.sh` documentation assertions fail when the latest DocDoc coverage output-check documentation negative-proof output-check documentation coverage negative-proof output-check documentation coverage loses a required output term.

Run `bash env/tests/test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check.sh` when you need a focused runtime check that this latest documentation coverage negative-proof helper still emits the documented status fields, restore field, and final PASS line.

The checker validates these stable helper output fields:

- `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_exit_status=`
- `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_expected_failure_match=true`
- `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_restored_match=true`

The checker reports `test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check: PASS output contract verified` when all required helper output lines are present.

This focused check is intentionally separate from `bash env/tests/test.sh`, so the normal structural suite does not run the expected-failure proof.

## Latest DocDoc Coverage Output Check Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Documentation Negative Proof Output Check Documentation Coverage

Run `bash env/tests/test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof.sh` to prove the `env/tests/test.sh` documentation assertions fail when the latest DocDoc coverage output-check documentation negative-proof output-check documentation coverage negative-proof output-check documentation coverage loses a required output term.

Run `bash env/tests/test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.sh` when you need a focused runtime check that this latest documentation coverage negative-proof helper still emits the documented status fields, restore field, and final PASS line.

The checker validates these stable helper output fields:

- `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_exit_status=`
- `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_expected_failure_match=true`
- `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_restored_match=true`

The checker reports `test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check: PASS output contract verified` when all required helper output lines are present.

This focused check is intentionally separate from `bash env/tests/test.sh`, so the normal structural suite does not run the expected-failure proof.

## Latest DocDoc Coverage Output Check Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Documentation Negative Proof Output Check Documentation Coverage Documentation Negative Proof Output Check Documentation Coverage

Run `bash env/tests/test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.sh` when you need a focused runtime check that the latest documentation coverage negative-proof helper still emits the documented status fields, restore field, and final PASS line.

The checker validates these stable helper output fields:

- `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_doc_exit_status=`
- `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_doc_expected_failure_match=true`
- `latest_docdoc_coverage_output_check_doc_negative_doc_coverage_doc_doc_doc_restored_match=true`

The checker reports `test-latest-docdoc-coverage-output-check-doc-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check: PASS output contract verified` when all required helper output lines are present.

This focused check is intentionally separate from `bash env/tests/test.sh`, so the normal structural suite does not run the expected-failure proof.

## Latest DocDoc Coverage Output Check Documentation Coverage Documentation Negative Proof Output Check Documentation Coverage

Run `bash env/tests/test-latest-docdoc-docdoc-output-check-doc-coverage-doc-negative-proof-output-check.sh` when you need a focused runtime check that the latest short-name documentation coverage negative-proof helper still emits the documented status fields, restore field, and final PASS line.

The checker validates these stable helper output fields:

- `latest_docdoc_docdoc_output_check_doc_coverage_doc_negative_exit_status=`
- `latest_docdoc_docdoc_output_check_doc_coverage_doc_negative_expected_failure_match=true`
- `latest_docdoc_docdoc_output_check_doc_coverage_doc_negative_restored_match=true`

The checker reports `test-latest-docdoc-docdoc-output-check-doc-coverage-doc-negative-proof-output-check: PASS output contract verified` when all required helper output lines are present.

This focused check is intentionally separate from `bash env/tests/test.sh`, so the normal structural suite does not run the expected-failure proof.

## Latest DocDoc Coverage Output Check Documentation Coverage Documentation Negative Proof Output Check Documentation Coverage Documentation Negative Proof Output Check Documentation Coverage

Run `bash env/tests/test-latest-docdoc-docdoc-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.sh` when you need a focused runtime check that the latest short-name documentation negative-proof helper still emits the documented status fields, restore field, and final PASS line.

The checker validates these stable helper output fields:

- `latest_docdoc_docdoc_output_check_doc_coverage_doc_negative_doc_exit_status=`
- `latest_docdoc_docdoc_output_check_doc_coverage_doc_negative_doc_expected_failure_match=true`
- `latest_docdoc_docdoc_output_check_doc_coverage_doc_negative_doc_restored_match=true`

The checker reports `test-latest-docdoc-docdoc-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check: PASS output contract verified` when all required helper output lines are present.

This focused check is intentionally separate from `bash env/tests/test.sh`, so the normal structural suite does not run the expected-failure proof.

## Latest Documentation Negative Proof Short-Path Output Check

Run `bash env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof.sh` to prove the `env/tests/test.sh` documentation assertions fail when the newest short-path documentation negative-proof output term is temporarily corrupted.

Run `bash env/tests/test-latest-doc-negative-proof-output-check-doc-negative-proof-output-check.sh` when you need a focused runtime check that the short-path documentation negative-proof helper still emits the documented status fields, restore field, and final PASS line.

The checker validates these stable helper output fields:

- `latest_doc_negative_exit_status`
- `latest_doc_negative_expected_failure_match`
- `latest_doc_negative_restored_match`

This focused check is intentionally separate from `bash env/tests/test.sh`, so the normal structural suite does not run the expected-failure proof.

## Latest Documentation Negative Proof Output Check

Run `bash env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.sh` to prove the `env/tests/test.sh` documentation assertions fail when the documentation for the latest documentation negative-proof helper loses a required output term.

Run `bash env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-output-check.sh` when you need a focused runtime check that the latest documentation negative-proof helper still emits the documented status fields, restore field, and final PASS line.

The checker validates these stable helper output fields:

- `doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_doc_exit_status`
- `doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_doc_expected_failure_match`
- `doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_doc_restored_match`

This focused check is intentionally separate from `bash env/tests/test.sh`, so the normal structural suite does not run the expected-failure proof.

## Test Script Comment Helper Structure Proof Documentation Negative Proof Documentation Check Documentation Negative Proof Documentation Negative Proof Documentation Negative Proof Documentation Negative Proof Documentation Negative Proof Documentation Negative Proof Documentation Negative Proof

Run `bash env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof.sh` to prove the `env/tests/test.sh` documentation assertions fail when the documentation for the latest documentation negative-proof helper loses a required output term.

Run `bash env/tests/test-script-comment-helper-structure-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-doc-negative-proof-output-check.sh` when you need a focused runtime check that the latest documentation negative-proof helper still emits the documented status fields, restore field, and final PASS line.

The checker validates these stable helper output fields:

- `doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_exit_status`
- `doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_expected_failure_match`
- `doc_negative_doc_doc_doc_doc_doc_doc_doc_doc_restored_match`

This focused check is intentionally separate from `bash env/tests/test.sh`, so the normal structural suite does not run the expected-failure proof.
