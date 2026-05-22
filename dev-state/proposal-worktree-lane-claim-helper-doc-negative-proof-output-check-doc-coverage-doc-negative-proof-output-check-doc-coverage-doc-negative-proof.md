# Proposal: Worktree Lane Claim Helper Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof

## Selected Slice

`worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof`

## Scope

- Add `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof.sh`, an opt-in restore-protected helper that temporarily mutates `dev-state/worktree-state.md`.
- Corrupt the newest output checker documentation field `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_exit_status=1`.
- Capture the expected normal-suite `[FAIL]` for `Worktree state 记录 doc coverage negative proof output checker negative exit status 字段`.
- Restore `dev-state/worktree-state.md` with `cmp` proof and rerun the normal suite after restoration.
- Add normal-suite structural assertions for the helper source so its mutation target, output fields, restore check, post-restore validation, and no-mutation guarantees remain visible.

## Non-goals

- No initial commit.
- No Git branch or live worktree creation while `HEAD` is unborn.
- No real lane claim or subagent reservation.
- No global skill edits.
- Do not implement the follow-up output-check PRD in this slice.

## Review Notes

- Self-review focus: the helper must restore the real documentation even on failure, must match the intended normal-suite assertion label, and must not create commits, branches, worktrees, or real lane claims.
- Independent subagent review is skipped because this PRD forbids real lane mutation, while the lane protocol requires a real claim before spawning subagent work.
