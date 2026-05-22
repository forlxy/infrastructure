# Proposal: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof

## Selected Task

- PRD: `dev-state/prd-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof.md`
- Slice: `lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof`
- Class: standard

## Plan

1. Add an opt-in restore-protected Bash helper that mutates the newest documented output-check field in `dev-state/worktree-state.md`.
2. Capture the expected normal-suite failure label, emit stable summary fields, restore the document with `cmp`, and rerun `env/tests/test.sh` after restore.
3. Extend `env/tests/test.sh` with source-only assertions for the helper; the normal suite must not execute the mutating helper.
4. Update queue/evidence and write the next PRD for the output-check slice.

## Review Notes

- Independent subagent review is skipped for this slice because the repository still has unborn `HEAD`, and the active lane protocol requires a real lane claim before spawning subagents.
- The helper is opt-in because it temporarily mutates `dev-state/worktree-state.md`.
- No Git branch, commit, worktree, or real lane claim is in scope.
