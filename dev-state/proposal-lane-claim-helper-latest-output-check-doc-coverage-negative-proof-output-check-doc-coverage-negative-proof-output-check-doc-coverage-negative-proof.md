# Proposal: Lane Claim Helper Latest Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof Output Check Documentation Coverage Negative Proof

## Selected PRD

`dev-state/prd-lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof.md`

## Slice

`lane-claim-helper-latest-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof-output-check-doc-coverage-negative-proof`

## Scope

- Add a restore-protected documentation negative-proof helper under `env/tests/`.
- Mutate only `dev-state/worktree-state.md` temporarily and restore it before exit.
- Add normal-suite source assertions for the helper without running it from `env/tests/test.sh`.
- Leave real Git worktrees, branches, commits, and real lane claims untouched while `HEAD` is invalid.

## Acceptance Mapping

Requirement | Proposed change
--- | ---
Temporary documented-field drift | Replace `lane_claim_helper_latest_output_check_doc_coverage_negative_output_check_doc_coverage_negative_exit_status=1` with a drift marker in a restored copy.
Expected normal-suite failure | Capture `env/tests/test.sh` output and match the newest documentation assertion label.
Restore proof | Compare the restored file with the original backup and rerun the normal suite.
Stable output contract | Emit status, expected-failure, restored, post-restore, and PASS lines.
Normal-suite source assertions | Add path, trap, mutation, output, restore, and non-mutating Git assertions to `env/tests/test.sh`.

## Review Notes

Self-review before apply: this helper intentionally mutates a tracked documentation file during the test, so it must be opt-in, restore-protected, and run serially from other normal-suite readers. Independent subagent review remains skipped because current lane rules require a real claim before spawning subagents, and this PRD forbids real lane mutation.

