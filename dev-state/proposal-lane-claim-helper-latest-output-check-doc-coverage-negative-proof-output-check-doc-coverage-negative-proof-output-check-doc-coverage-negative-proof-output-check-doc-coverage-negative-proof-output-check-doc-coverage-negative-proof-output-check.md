# Proposal: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check

## Selected Task

- PRD: `dev-state/prd-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check.md`
- Slice: `lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check`
- Class: standard

## Plan

1. Add an opt-in output checker that runs the newest restore-protected documentation negative-proof helper and captures its output.
2. Validate the helper's stable summary fields for negative exit status, expected failure match, restored match, and post-restore validation.
3. Validate the helper final PASS line and emit a checker PASS line.
4. Extend `env/tests/test.sh` with source-only assertions for the checker; the normal suite must not run the checker.
5. Update queue/evidence and write the next PRD for checker documentation coverage.

## Review Notes

- Independent subagent review is skipped for this slice because the repository still has unborn `HEAD`, and the active lane protocol requires a real lane claim before spawning subagents.
- The checker is opt-in because it runs a helper that temporarily mutates `dev-state/worktree-state.md` before restoring it.
- No Git branch, commit, worktree, or real lane claim is in scope.
