# Proposal: Worktree Lane Claim Helper Documentation Negative Proof Output Check Documentation Coverage Negative Proof

## Selected Slice

`worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof`

## Scope

- Add `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof.sh`, an opt-in restore-protected helper that temporarily mutates `dev-state/worktree-state.md`.
- Capture the expected normal-suite `[FAIL]` when the output-checker documentation field drifts.
- Restore `dev-state/worktree-state.md` with `cmp` proof and rerun the normal suite after restoration.
- Add normal-suite structural assertions for the focused helper so its mutation target, output fields, restore check, and no-Git-mutation guarantees stay visible.
- Leave the real lane ledger unclaimed; active lane count remains `0`.

## Non-goals

- No initial commit.
- No Git branch or live worktree creation while `HEAD` is unborn.
- No real lane claim or subagent reservation.
- No global skill edits.
- Do not implement the next output-check PRD in this slice.

## Review Notes

- Self-review focus: the helper must restore the real documentation even after failures and must match the intended output-checker documentation assertion, not a broad substring.
- Independent subagent review is skipped because this PRD forbids real lane mutation, while the lane protocol requires a real claim before spawning subagent work.
