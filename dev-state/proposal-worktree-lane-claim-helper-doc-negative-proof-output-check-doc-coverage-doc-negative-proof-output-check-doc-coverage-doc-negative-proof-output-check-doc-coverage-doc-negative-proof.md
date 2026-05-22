# Proposal: Worktree Lane Claim Helper Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof

## Selected Slice

`worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof`

## Scope

- Add `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof.sh`, an opt-in restore-protected negative-proof helper for the newest output checker documentation in `dev-state/worktree-state.md`.
- Have the helper temporarily replace `worktree_lane_claim_helper_doc_negative_output_check_doc_coverage_doc_negative_output_check_doc_coverage_doc_negative_exit_status=1` with a drifted value, run `env/tests/test.sh`, capture the expected newest documentation assertion failure, restore the file, prove the restore with `cmp`, and rerun the normal suite after restore.
- Add normal-suite source assertions for the helper, while keeping the helper itself opt-in and outside the normal-suite runtime path.
- Update evidence, queue, completion audit, and a single next PRD for the follow-up focused output checker.

## Non-goals

- No initial commit.
- No Git branch or live worktree creation while `HEAD` is unborn.
- No real lane claim or subagent reservation.
- No global skill edits.
- Do not add the follow-up output checker in this slice; the next PRD covers that.

## Review Notes

- Self-review focus: the helper must restore `dev-state/worktree-state.md` on every exit path, the normal suite must only inspect the helper source, and the next handoff must leave exactly one pending PRD.
- Independent subagent review is skipped because this PRD forbids real lane mutation, while the lane protocol requires a real claim before spawning subagent work.
