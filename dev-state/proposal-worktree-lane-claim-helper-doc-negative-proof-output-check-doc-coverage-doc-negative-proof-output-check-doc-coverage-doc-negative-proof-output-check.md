# Proposal: Worktree Lane Claim Helper Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check

## Selected Slice

`worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check`

## Scope

- Add `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.sh`, an opt-in focused checker for the newest documentation negative-proof helper.
- Have the checker run `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof.sh`, capture its output, and fail loudly with helper output markers if the helper exits non-zero or omits required contract lines.
- Verify the helper emits the negative exit status, expected failure match, restored match, post-restore validation, and final helper PASS line.
- Add normal-suite structural assertions for the new checker source while keeping the checker itself out of the normal suite runtime path.

## Non-goals

- No initial commit.
- No Git branch or live worktree creation while `HEAD` is unborn.
- No real lane claim or subagent reservation.
- No global skill edits.
- Do not document this new output checker in `dev-state/worktree-state.md` in this slice; the follow-up PRD covers documentation coverage.

## Review Notes

- Self-review focus: the normal suite must only inspect the checker source, the checker must delegate to the restore-protected helper, and both scripts must remain free of commit, branch, worktree, and lane-claim mutations.
- Independent subagent review is skipped because this PRD forbids real lane mutation, while the lane protocol requires a real claim before spawning subagent work.
