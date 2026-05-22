# Proposal: Worktree Lane Claim Helper Documentation Negative Proof Output Check

## Selected Slice

`worktree-lane-claim-helper-doc-negative-proof-output-check`

## Scope

- Add `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check.sh`, an opt-in runtime checker for the existing documentation negative-proof helper.
- Have the checker run `env/tests/test-worktree-lane-claim-helper-doc-negative-proof.sh` and require all stable summary fields plus the helper PASS line.
- Add normal-suite structural assertions that inspect the checker source without running it from `env/tests/test.sh`.
- Keep the real lane ledger unclaimed and unchanged outside the existing helper's restore-protected temporary documentation mutation.

## Non-goals

- No initial commit.
- No Git branch or live worktree creation while `HEAD` is unborn.
- No real lane claim or subagent reservation.
- No global skill edits.
- Do not implement the next documentation-coverage PRD in this slice.

## Review Notes

- Self-review focus: exact output-field matching, full helper transcript on checker failure, no accidental normal-suite runtime invocation, and no Git mutation commands.
- Independent subagent review is skipped because this PRD forbids real lane mutation, while the lane protocol requires a real claim before spawning subagent work.
