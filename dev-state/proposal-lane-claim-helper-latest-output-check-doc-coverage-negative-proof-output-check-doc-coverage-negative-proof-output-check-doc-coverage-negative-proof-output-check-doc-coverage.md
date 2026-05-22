# Proposal: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage

## Selected PRD

`dev-state/prd-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage.md`

## Slice

`lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage`

## Scope

- Document `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check.sh` in `dev-state/worktree-state.md`.
- Add normal-suite documentation assertions in `env/tests/test.sh`.
- Keep the checker opt-in and serial from other `dev-state/worktree-state.md` readers.
- Do not create commits, branches, Git worktrees, or real lane claims while `HEAD` is invalid.

## Acceptance Mapping

Requirement | Proposed change
--- | ---
Document opt-in checker | Add a dedicated `worktree-state.md` section with the checker command.
Normal-suite separation | State that `env/tests/test.sh` reads docs as structure only and does not run the checker.
Serial guidance | Include explicit serial guidance for `dev-state/worktree-state.md` readers.
Output contract | List all four helper summary fields, the helper PASS line, and checker PASS line.
Structural assertions | Add `assert_contains` checks for the new documentation contract in `env/tests/test.sh`.

## Review Notes

Self-review before apply: this is a docs/test synchronization slice. The checker itself remains opt-in because it delegates to a restore-protected helper that mutates `dev-state/worktree-state.md`. Independent subagent review remains skipped because current lane rules require a real claim before spawning subagents, and this PRD forbids real lane mutation.

