# Proposal: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof

## Selected Slice

`lane-claim-helper-latest-output-check-doc-coverage-negative-proof`

## Scope

- Add `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof.sh`.
- The helper backs up `dev-state/worktree-state.md`, mutates the latest focused output checker documentation exit-status field, runs `env/tests/test.sh`, captures the expected documentation assertion failure, restores the file through an EXIT trap, proves restore with `cmp`, and reruns the normal suite after restore.
- Add `env/tests/test.sh` assertions that inspect the helper source contract without running the opt-in helper.
- Update queue, audit, evidence, and one next PRD for the focused output-contract checker.

## Non-goals

- No initial commit.
- No Git branch or live worktree creation while `HEAD` is unborn.
- No real lane claim or subagent reservation.
- No global skill edits.
- Do not run the focused negative-proof helper from `env/tests/test.sh`.

## Review Notes

- Self-review focus: the helper must restore `dev-state/worktree-state.md` on every exit path and the normal suite must assert source structure only.
- Independent subagent review is skipped because this PRD forbids real lane mutation, while the lane protocol requires a real claim before spawning subagent work.
