# PRD: Worktree Lane Claim Helper Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof

## Goal

Add a restore-protected documentation negative-proof helper for the newest focused output checker documentation in `dev-state/worktree-state.md`, so future changes cannot silently remove the normal-suite assertions that document its required output fields and opt-in contract.

## Context

The previous iteration documented `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.sh` and added normal-suite assertions for that documentation. A follow-up negative-proof helper should temporarily remove or corrupt one required documented field, prove the normal suite fails on the intended assertion, restore the documentation, and rerun validation.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A focused helper under `env/tests/` temporarily mutates only `dev-state/worktree-state.md`.
3. The helper corrupts the documented `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_exit_status=1` field for the newest output checker documentation.
4. The helper captures the expected normal-suite failure for `Worktree state 记录 doc coverage negative proof output checker negative exit status 字段`.
5. The helper restores `dev-state/worktree-state.md` with `cmp` proof and reruns `env/tests/test.sh` after restore.
6. The helper reports stable summary fields for negative exit status, expected failure match, restored match, post-restore validation, and a final PASS line.
7. The helper remains opt-in and is not run by the normal suite.
8. The helper does not create commits, branches, live Git worktrees, or real lane claims.
9. Verification records syntax PASS, focused helper PASS, normal suite PASS, queue negative proof PASS, lane-state consistency PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not claim or reserve a real lane in `dev-state/worktree-state.md`.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof`: add a restore-protected negative-proof helper for the newest output checker documentation assertions.
