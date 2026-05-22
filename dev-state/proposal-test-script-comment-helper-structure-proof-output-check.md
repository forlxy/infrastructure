# Proposal: Test Script Comment Helper Structure Proof Output Check

Goal: add a focused runtime checker for the output contract of `env/tests/test-script-comment-helper-structure-proof.sh`.

Class: standard

References:
- `dev-state/prd-test-script-comment-helper-structure-proof-output-check.md`
- `env/tests/test-script-comment-helper-structure-proof.sh`
- `env/tests/test-script-comment-helper-structure-proof-output-check.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from `dev-state/prd-test-script-comment-helper-structure-proof-output-check.md` as the single pending queue item.
2. A focused Bash checker under `env/tests/` runs the proof helper.
3. The checker requires `definition_exit_status=1` and `definition_expected_failure_match=true`.
4. The checker requires `usage_exit_status=1` and `usage_expected_failure_match=true`.
5. The checker requires `restored_match=true` and the helper PASS line.
6. Evidence records checker output, syntax checks, and a final passing real-queue test.
7. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `env/tests/test-script-comment-helper-structure-proof-output-check.sh`
- `dev-state/proposal-test-script-comment-helper-structure-proof-output-check.md`
- `dev-state/evidence-test-script-comment-helper-structure-proof-output-check.md`
- `dev-state/prd-test-script-comment-helper-structure-proof-doc-coverage.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Add a shell linter dependency.
- Duplicate the full negative-proof implementation inside the checker.
- Change the queue table schema.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Add a small output-check script mirroring the existing queue negative-proof output checker style.
2. Run the helper once and assert the stable status, restore, and PASS lines.
3. Run syntax checks, the new checker, the normal structural suite, the existing focused queue output check, and hook JSON smoke.
4. Create and queue the next PRD handoff.

Verification:
- `bash -n env/tests/test-script-comment-helper-structure-proof-output-check.sh` passes.
- `bash env/tests/test-script-comment-helper-structure-proof-output-check.sh` passes.
- `bash env/tests/test.sh` passes against the real queue.
- Existing queue negative-proof checks and hook JSON smoke still pass.

