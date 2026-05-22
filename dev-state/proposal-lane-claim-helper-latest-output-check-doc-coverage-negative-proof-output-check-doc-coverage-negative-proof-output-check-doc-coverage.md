# Proposal: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage

## Selected PRD

`dev-state/prd-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage.md`

## Slice

`lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage`

## Scope

- Document `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check.sh` in `dev-state/worktree-state.md`.
- Add normal-suite source/documentation assertions in `env/tests/test.sh`.
- Leave the focused checker opt-in and serial from other `dev-state/worktree-state.md` readers.
- Do not create commits, branches, Git worktrees, or real lane claims while `HEAD` is invalid.

## Acceptance Mapping

Requirement | Proposed change
--- | ---
Document opt-in focused checker | Add a dedicated `worktree-state.md` section naming the checker command.
Normal-suite separation | State that `env/tests/test.sh` reads docs as structure only and does not run the checker.
Serial guidance | Include explicit serial guidance for `dev-state/worktree-state.md` readers.
Output contract | List all four helper summary fields, the helper PASS line, and checker PASS line.
Structural assertions | Add `assert_contains` checks for the new documentation contract in `env/tests/test.sh`.

## Review Notes

Self-review before apply: this is a docs/test synchronization slice. The checker already exists and passed in the previous slice; this PRD should not run it from the normal suite. Independent subagent review remains skipped because current repository lane rules require a real claim before spawning subagents, and real claims/worktrees are out of scope while `HEAD` is invalid.

