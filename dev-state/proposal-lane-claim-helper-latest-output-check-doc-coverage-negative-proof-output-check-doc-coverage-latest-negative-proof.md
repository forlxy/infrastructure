# Proposal: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Latest Negative Proof

## Selected Task

- PRD: `dev-state/prd-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof.md`
- Slice: `lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-latest-negative-proof`
- Class: standard

## Plan

1. Add an opt-in restore-protected helper that mutates the newest documented output-check field in `dev-state/worktree-state.md`.
2. Capture the expected normal-suite failure label for the latest documentation assertion.
3. Restore the document with `cmp` proof, rerun `env/tests/test.sh` after restore, and emit stable summary fields.
4. Extend `env/tests/test.sh` with source-only assertions for the helper; the normal suite must not run the helper.
5. Update queue/evidence and write the next PRD for the helper output-check slice.

## Review Notes

- Independent subagent review is skipped for this slice because the repository still has unborn `HEAD`, and the active lane protocol requires a real lane claim before spawning subagents.
- The helper is opt-in because it temporarily mutates `dev-state/worktree-state.md`.
- No Git branch, commit, worktree, or real lane claim is in scope.
