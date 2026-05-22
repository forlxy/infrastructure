# PRD: Worktree Lane Claim Helper Documentation Negative Proof Output Check Documentation Coverage

## Goal

Document the new focused output checker for `env/tests/test-worktree-lane-claim-helper-doc-negative-proof.sh` so operators can discover when to run it and the normal suite can guard that documentation.

## Context

The output-check helper is intentionally opt-in and not run by the normal suite. The next slice should document its purpose, expected summary fields, final PASS line, and separation from `env/tests/test.sh`.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. Documentation names `env/tests/test-worktree-lane-claim-helper-doc-negative-proof-output-check.sh` and states that it is opt-in.
3. Documentation lists the required checked output fields: negative exit status, expected failure match, restored match, post-restore validation, and final helper PASS line.
4. `env/tests/test.sh` gains structural assertions for that documentation but still does not run the focused checker.
5. The docs/test updates do not create commits, branches, live Git worktrees, or real lane claims.
6. Verification records syntax PASS, focused output checker PASS, normal suite PASS, queue negative proof PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not claim or reserve a real lane in `dev-state/worktree-state.md`.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`worktree-lane-claim-helper-doc-negative-proof-output-check-doc-coverage`: document the focused output checker and add normal-suite documentation assertions.
