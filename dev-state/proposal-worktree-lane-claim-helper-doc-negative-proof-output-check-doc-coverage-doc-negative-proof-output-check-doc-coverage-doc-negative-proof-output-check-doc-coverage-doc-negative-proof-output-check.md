# Proposal: Worktree Lane Claim Helper Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check

## Selected Slice

`worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check`

## Scope

- Add `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.sh`, an opt-in focused checker for the newest restore-protected documentation negative-proof helper.
- Have the checker run `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof.sh`, capture its output, and fail loudly with helper output markers if the helper exits non-zero or omits required contract lines.
- Verify the helper emits negative exit status, expected failure match, restored match, post-restore validation, and the final helper PASS line.
- Add normal-suite structural assertions for the checker source while keeping the checker itself out of the normal suite runtime path.
- Update evidence, queue, completion audit, and a single next PRD for documentation coverage of this checker.

## Non-goals

- No initial commit.
- No Git branch or live worktree creation while `HEAD` is unborn.
- No real lane claim or subagent reservation.
- No global skill edits.
- Do not document this new output checker in `dev-state/worktree-state.md` in this slice; the follow-up PRD covers documentation coverage.

## Review Notes

- Self-review focus: the checker must delegate to the restore-protected helper, assert exact stable output lines, print helper output on failures, and remain free of commit, branch, worktree, or lane-claim mutations.
- Independent subagent review is skipped because this PRD forbids real lane mutation, while the lane protocol requires a real claim before spawning subagent work.
