# PRD: Worktree Lane Claim Helper Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof

## Goal

Add a restore-protected negative-proof helper for the newest focused output checker documentation block in `dev-state/worktree-state.md`, so missing documentation for the newest checker output contract is proven to fail the normal suite and restore cleanly.

## Context

The newest documentation coverage slice documents `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.sh` and adds normal-suite assertions for that documentation. The next iteration should prove those assertions fail for intentional documentation drift while preserving the real ledger.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. Add an opt-in restore-protected helper at `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof.sh`.
3. The helper backs up `dev-state/worktree-state.md`, mutates only the newest checker documentation field, runs `env/tests/test.sh`, captures the expected documentation assertion failure, restores the file through a trap, proves restoration with `cmp`, and reruns `env/tests/test.sh` after restore.
4. The helper emits stable summary fields for negative exit status, expected failure match, restored match, and post-restore validation.
5. `env/tests/test.sh` asserts the helper source exists and checks its restore, expected-failure, summary-output, and no-Git-mutation behavior without running the helper.
6. Verification records normal suite PASS, focused restore-protected helper PASS when run serially, queue negative proof PASS, lane-state consistency PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not claim or reserve a real lane in `dev-state/worktree-state.md`.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof`: add the restore-protected documentation negative-proof helper for the newest focused output checker documentation.
