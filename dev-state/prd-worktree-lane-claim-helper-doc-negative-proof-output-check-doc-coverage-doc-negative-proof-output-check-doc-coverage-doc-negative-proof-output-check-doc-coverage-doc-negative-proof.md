# PRD: Worktree Lane Claim Helper Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof

## Goal

Add a restore-protected negative-proof helper for the newest focused output checker documentation added to `dev-state/worktree-state.md`, so future drift in its normal-suite documentation assertions is caught deterministically and the real documentation is restored after the proof.

## Context

The previous iteration documents `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.sh` and adds normal-suite assertions for the opt-in command, checked helper output fields, helper PASS line, checker PASS line, and separation from `env/tests/test.sh`. A focused negative-proof helper should now prove those assertions fail when the documented output contract drifts.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. Add an opt-in helper at `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof.sh`.
3. The helper temporarily mutates `dev-state/worktree-state.md` to replace `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_exit_status=1` with a drifted value, runs `env/tests/test.sh`, and captures the expected failure for the newest documentation assertion.
4. The helper restores `dev-state/worktree-state.md` from a backup, proves the restored file matches with `cmp`, and reruns `env/tests/test.sh` after restore.
5. The helper emits stable summary lines for negative exit status, expected failure match, restored match, and post-restore validation.
6. `env/tests/test.sh` asserts the helper exists, targets `dev-state/worktree-state.md`, mutates only the intended documentation field, restores the file, reruns the normal suite after restore, and does not create commits, branches, live Git worktrees, or real lane claims.
7. Verification records normal suite PASS, focused negative-proof helper PASS, queue negative proof PASS, lane-state consistency PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not claim or reserve a real lane in `dev-state/worktree-state.md`.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof`: add the restore-protected documentation negative-proof helper for the newest output checker documentation.
