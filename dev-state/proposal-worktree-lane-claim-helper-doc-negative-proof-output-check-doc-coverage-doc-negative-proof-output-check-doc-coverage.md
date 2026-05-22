# Proposal: Worktree Lane Claim Helper Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage

## Selected Slice

`worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage`

## Scope

- Document `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.sh` in `dev-state/worktree-state.md`.
- State when to run the checker, that it remains opt-in, and that `env/tests/test.sh` reads the documentation as structure only.
- List the four required helper summary fields, the final helper PASS line, and the final checker PASS line.
- Add normal-suite assertions that verify the new documentation exists without running the focused checker.
- Leave the real lane ledger unclaimed; active lane count remains `0`.

## Non-goals

- No initial commit.
- No Git branch or live worktree creation while `HEAD` is unborn.
- No real lane claim or subagent reservation.
- No global skill edits.
- Do not implement the follow-up documentation negative-proof helper in this slice.

## Review Notes

- Self-review focus: the normal suite must only inspect `dev-state/worktree-state.md`; it must not execute the opt-in checker or its restore-protected helper.
- Independent subagent review is skipped because this PRD forbids real lane mutation, while the lane protocol requires a real claim before spawning subagent work.
