# Proposal: Worktree Lane Claim Helper Documentation Negative Proof Output Check Documentation Coverage

## Selected Slice

`worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage`

## Scope

- Document `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check.sh` in `dev-state/worktree-state.md` as an opt-in focused runtime checker.
- List the checked output fields, the helper PASS line, and the checker PASS line in operator-facing lane state documentation.
- Add normal-suite structural assertions that read the documentation and prove the checker remains documented without executing it.
- Leave the real lane ledger unclaimed; active lane count remains `0`.

## Non-goals

- No initial commit.
- No Git branch or live worktree creation while `HEAD` is unborn.
- No real lane claim or subagent reservation.
- No global skill edits.
- Do not implement the next documentation negative-proof PRD in this slice.

## Review Notes

- Self-review focus: docs/tests alignment, exact output-field documentation, opt-in wording, and no accidental focused-checker invocation from `env/tests/test.sh`.
- Independent subagent review is skipped because this PRD forbids real lane mutation, while the lane protocol requires a real claim before spawning subagent work.
