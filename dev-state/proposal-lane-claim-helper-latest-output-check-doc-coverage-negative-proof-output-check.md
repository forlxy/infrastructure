# Proposal: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof Output Check

## Selected Slice

`lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check`

## Scope

- Add `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check.sh`.
- The checker runs `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof.sh`, captures its output, and verifies the stable summary fields plus final helper PASS line.
- Add `env/tests/test.sh` assertions that inspect the checker source contract without running the opt-in checker.
- Update queue, audit, evidence, and one next PRD for documenting this focused checker.

## Non-goals

- No initial commit.
- No Git branch or live worktree creation while `HEAD` is unborn.
- No real lane claim or subagent reservation.
- No global skill edits.
- Do not run the focused output checker from `env/tests/test.sh`.

## Review Notes

- Self-review focus: the checker must verify all PRD-required output lines and expose raw helper output on failure for debugging.
- Independent subagent review is skipped because this PRD forbids real lane mutation, while the lane protocol requires a real claim before spawning subagent work.
