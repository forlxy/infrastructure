# PRD: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof

## Goal

Add a restore-protected focused negative-proof helper that proves the normal-suite documentation assertions for `env/tests/test-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check.sh` fail when the new `dev-state/worktree-state.md` documentation drifts, and that the real documentation is restored afterward.

## Context

The latest documentation coverage slice adds structure-only normal-suite assertions for a focused output checker. A negative proof should intentionally mutate a copy of the documented output-contract field in `dev-state/worktree-state.md`, capture the expected normal-suite failure, restore the file, and rerun the normal suite after restoration.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A focused helper exists under `env/tests/` with a short Windows-safe path.
3. The helper backs up `dev-state/worktree-state.md`, installs an EXIT trap, mutates one of the newly documented checker output fields, and restores the file.
4. The helper captures the expected `env/tests/test.sh` failure for the new documentation assertion.
5. The helper emits stable summary fields for negative exit status, expected failure match, restored match, and post-restore validation.
6. The helper proves the real `dev-state/worktree-state.md` matches its backup after restore and reruns the normal suite after restore.
7. `env/tests/test.sh` asserts the helper source structure but does not run it.
8. Verification records helper syntax PASS, normal suite PASS, focused helper PASS, queue negative proof PASS, lane-state consistency PASS, current Git worktree status, expected `HEAD` failure, and exactly one pending row for the following handoff.

## Non-goals

- Do not create the initial commit.
- Do not create live Git worktrees while `HEAD` is unborn.
- Do not claim or reserve a real lane in `dev-state/worktree-state.md`.
- Do not edit global skills.
- Do not require commits unless explicit.

## Suggested Slice

`lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof`: add the restore-protected documentation negative-proof helper and normal-suite source assertions.
