# Proposal: Worktree Lane Claim Helper Documentation Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage

## Selected Slice

`worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage`

## Scope

- Document `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.sh` in `dev-state/worktree-state.md`.
- State that the focused checker is opt-in, should be run after changing the newest restore-protected documentation negative-proof helper or its normal-suite assertions, and is not run by `env/tests/test.sh`.
- List the helper output contract lines checked by the focused checker and the checker final PASS line.
- Add normal-suite structural assertions that read `dev-state/worktree-state.md` and prove the documentation remains present without running the focused checker.
- Update queue, evidence, completion audit, and a single next PRD for the follow-up documentation negative-proof helper.

## Non-goals

- No initial commit.
- No Git branch or live worktree creation while `HEAD` is unborn.
- No real lane claim or subagent reservation.
- No global skill edits.
- Do not add the next restore-protected negative-proof helper in this slice; the follow-up PRD covers that.

## Review Notes

- Self-review focus: the documentation must use exact output lines, normal-suite assertions must not execute the opt-in checker, and the next handoff must leave exactly one pending PRD.
- Independent subagent review is skipped because this PRD forbids real lane mutation, while the lane protocol requires a real claim before spawning subagent work.
